import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import '../../../database/app_database.dart';
import '../../../state/task_repository.dart';

enum CanvasTool {
  select,
  nodeEdit,
  pen,
  pencil,
  highlighter,
  glow,
  calligraphy, // New expressive calligraphy brush
  charcoal,    // New textured charcoal brush
  curve,
  eraser,
  line,
  arrow,
  doubleArrow,
  rectangle,
  roundedRect,
  circle,
  star,
}

enum StrokeStyle { solid, dashed, dotted }
enum GridMode { none, dots, ruled }

List<Offset> simplifyPath(List<Offset> points, double tolerance) {
  if (points.length < 3) return points;
  int maxIndex = 0;
  double maxDistance = 0.0;
  final first = points.first;
  final last = points.last;
  for (int i = 1; i < points.length - 1; i++) {
    final d = _perpendicularDistance(points[i], first, last);
    if (d > maxDistance) {
      maxDistance = d;
      maxIndex = i;
    }
  }
  if (maxDistance > tolerance) {
    final left = simplifyPath(points.sublist(0, maxIndex + 1), tolerance);
    final right = simplifyPath(points.sublist(maxIndex, points.length), tolerance);
    return [...left.sublist(0, left.length - 1), ...right];
  } else {
    return [first, last];
  }
}

double _perpendicularDistance(Offset p, Offset p1, Offset p2) {
  final area = ((p2.dy - p1.dy) * p.dx - (p2.dx - p1.dx) * p.dy + p2.dx * p1.dy - p2.dy * p1.dx).abs();
  final hyp = math.sqrt(math.pow(p2.dy - p1.dy, 2) + math.pow(p2.dx - p1.dx, 2));
  return hyp == 0 ? (p - p1).distance : area / hyp;
}

class DrawElement {
  final CanvasTool tool;
  List<Offset> points;
  final Color color;
  final double strokeWidth;
  final StrokeStyle strokeStyle;
  final bool filled;
  bool isLocked;
  bool isHidden;

  DrawElement({
    required this.tool,
    required this.points,
    required this.color,
    required this.strokeWidth,
    this.strokeStyle = StrokeStyle.solid,
    this.filled = false,
    this.isLocked = false,
    this.isHidden = false,
  });

  Map<String, dynamic> toJson() => {
        'tool': tool.name,
        'points': points.map((p) => {'x': p.dx, 'y': p.dy}).toList(),
        'color': color.value,
        'strokeWidth': strokeWidth,
        'strokeStyle': strokeStyle.name,
        'filled': filled,
        'isLocked': isLocked,
        'isHidden': isHidden,
      };

  factory DrawElement.fromJson(Map<String, dynamic> json) {
    final toolName = json['tool'] as String? ?? 'pen';
    final tool = CanvasTool.values.firstWhere((t) => t.name == toolName, orElse: () => CanvasTool.pen);
    final rawPoints = json['points'] as List? ?? [];
    final points = rawPoints
        .map((pt) => Offset((pt['x'] as num).toDouble(), (pt['y'] as num).toDouble()))
        .toList();
    final styleName = json['strokeStyle'] as String? ?? 'solid';
    final strokeStyle = StrokeStyle.values.firstWhere((s) => s.name == styleName, orElse: () => StrokeStyle.solid);
    return DrawElement(
      tool: tool,
      points: points,
      color: Color(json['color'] as int? ?? 0xFF000000),
      strokeWidth: (json['strokeWidth'] as num?)?.toDouble() ?? 3.0,
      strokeStyle: strokeStyle,
      filled: json['filled'] as bool? ?? false,
      isLocked: json['isLocked'] as bool? ?? false,
      isHidden: json['isHidden'] as bool? ?? false,
    );
  }

  bool hitTest(Offset pos) {
    if (isHidden || points.isEmpty) return false;
    double minX = double.infinity, maxX = -double.infinity;
    double minY = double.infinity, maxY = -double.infinity;
    for (final p in points) {
      if (p.dx < minX) minX = p.dx;
      if (p.dx > maxX) maxX = p.dx;
      if (p.dy < minY) minY = p.dy;
      if (p.dy > maxY) maxY = p.dy;
    }
    const buffer = 16.0;
    return pos.dx >= minX - buffer &&
        pos.dx <= maxX + buffer &&
        pos.dy >= minY - buffer &&
        pos.dy <= maxY + buffer;
  }

  int? hitTestNode(Offset pos) {
    if (isHidden || isLocked) return null;
    for (int i = 0; i < points.length; i++) {
      if ((points[i] - pos).distanceSquared < 400.0) {
        return i;
      }
    }
    return null;
  }

  void translate(Offset delta) {
    if (isLocked) return;
    for (int i = 0; i < points.length; i++) {
      points[i] = points[i] + delta;
    }
  }

  void moveNode(int index, Offset newPos) {
    if (isLocked || index < 0 || index >= points.length) return;
    points[index] = newPos;
  }
}

class PaintNoteScreen extends ConsumerStatefulWidget {
  final String title;
  final String? initialPayload;
  final String? noteId;

  const PaintNoteScreen({
    super.key,
    required this.title,
    this.initialPayload,
    this.noteId,
  });

  @override
  ConsumerState<PaintNoteScreen> createState() => _PaintNoteScreenState();
}

class _PaintNoteScreenState extends ConsumerState<PaintNoteScreen> {
  final GlobalKey _canvasKey = GlobalKey();
  final TransformationController _transController = TransformationController();
  final List<DrawElement> _elements = [];
  final List<DrawElement> _redoStack = [];
  DrawElement? _activeElement;
  DrawElement? _selectedElement;
  int? _activeNodeIndex;
  Offset? _lastPanPosition;
  late TextEditingController _titleController;
  CanvasTool _selectedTool = CanvasTool.pen;
  StrokeStyle _selectedStyle = StrokeStyle.solid;
  Color _selectedColor = const Color(0xFF1E293B);
  double _strokeWidth = 3.5;
  bool _fillShape = false;
  GridMode _gridMode = GridMode.none;
  bool _panZoomMode = false;
  String? _currentNoteId;
  bool _isSaving = false;

  final List<Color> _palette = const [
    Color(0xFF0F172A),
    Color(0xFF475569),
    Color(0xFFDC2626),
    Color(0xFFEA580C),
    Color(0xFFD97706),
    Color(0xFF16A34A),
    Color(0xFF0D9488),
    Color(0xFF2563EB),
    Color(0xFF4F46E5),
    Color(0xFF9333EA),
    Color(0xFFE11D48),
    Color(0xFF0284C7),
  ];

  @override
  void initState() {
    super.initState();
    _currentNoteId = widget.noteId;
    _titleController = TextEditingController(
      text: widget.title.isNotEmpty ? widget.title : 'Paint Note',
    );
    if (widget.initialPayload != null && widget.initialPayload!.isNotEmpty) {
      try {
        final List raw = jsonDecode(widget.initialPayload!);
        for (final item in raw) {
          _elements.add(DrawElement.fromJson(item as Map<String, dynamic>));
        }
      } catch (_) {}
    }
  }

  Future<void> _autoSaveCanvas() async {
    final title = _titleController.text.trim().isNotEmpty
        ? _titleController.text.trim()
        : (widget.title.isNotEmpty ? widget.title : 'Paint Note');
    final rawJson = jsonEncode(_elements.map((e) => e.toJson()).toList());
    final metadata = '${_elements.length} elements';
    setState(() => _isSaving = true);
    final repo = ref.read(taskRepositoryProvider);
    if (_currentNoteId != null) {
      await repo.updateNote(
        id: _currentNoteId!,
        title: title,
        payload: rawJson,
        extraMetadata: metadata,
      );
    } else {
      final newNote = await repo.addNote(
        title: title,
        type: NoteType.paint,
        payload: rawJson,
        extraMetadata: metadata,
      );
      _currentNoteId = newNote.id;
    }
    if (mounted) setState(() => _isSaving = false);
  }

  Future<void> _exportCanvasAsImage() async {
    try {
      final boundary = _canvasKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (boundary == null) return;
      final ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) return;
      final dir = await getApplicationDocumentsDirectory();
      final filePath = '${dir.path}${Platform.pathSeparator}canvas_${DateTime.now().millisecondsSinceEpoch}.png';
      final file = File(filePath);
      await file.writeAsBytes(byteData.buffer.asUint8List());
      final title = _titleController.text.trim().isNotEmpty
          ? '${_titleController.text.trim()} (HD Export)'
          : 'Canvas HD Export';
      await ref.read(taskRepositoryProvider).addNote(
            title: title,
            type: NoteType.image,
            payload: filePath,
            extraMetadata: 'HD Vector Export',
          );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Exported HD canvas as Image Note'), backgroundColor: Colors.teal),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Export failed: $e'), backgroundColor: Colors.redAccent),
        );
      }
    }
  }

  void _cycleGridMode() {
    setState(() {
      switch (_gridMode) {
        case GridMode.none:
          _gridMode = GridMode.dots;
          break;
        case GridMode.dots:
          _gridMode = GridMode.ruled;
          break;
        case GridMode.ruled:
          _gridMode = GridMode.none;
          break;
      }
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _transController.dispose();
    super.dispose();
  }

  bool _isShapeTool(CanvasTool tool) =>
      tool == CanvasTool.line ||
      tool == CanvasTool.curve ||
      tool == CanvasTool.arrow ||
      tool == CanvasTool.doubleArrow ||
      tool == CanvasTool.rectangle ||
      tool == CanvasTool.roundedRect ||
      tool == CanvasTool.circle ||
      tool == CanvasTool.star;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        Navigator.pop(context, true);
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          elevation: 0.5,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: isDark ? Colors.white : Colors.black87),
            onPressed: () => Navigator.pop(context, true),
          ),
          title: TextField(
            controller: _titleController,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 17,
              color: isDark ? Colors.white : Colors.black87,
            ),
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: widget.title,
              hintStyle: TextStyle(color: isDark ? Colors.white38 : Colors.grey),
            ),
          ),
          actions: [
            IconButton(
              icon: Icon(_panZoomMode ? Icons.pan_tool : Icons.pan_tool_outlined,
                  color: _panZoomMode ? Colors.indigoAccent : null),
              tooltip: _panZoomMode ? 'Drawing Mode' : 'Pan & Zoom Mode',
              onPressed: () => setState(() => _panZoomMode = !_panZoomMode),
            ),
            IconButton(
              icon: Icon(
                _gridMode == GridMode.none
                    ? Icons.grid_off_rounded
                    : (_gridMode == GridMode.dots ? Icons.grain_rounded : Icons.grid_on_rounded),
                size: 20,
                color: _gridMode != GridMode.none ? Colors.indigoAccent : (isDark ? Colors.white70 : Colors.black87),
              ),
              tooltip: 'Grid: ${_gridMode.name.toUpperCase()}',
              onPressed: _cycleGridMode,
            ),
            if (_selectedElement != null) ...[
              IconButton(
                icon: Icon(_selectedElement!.isLocked ? Icons.lock : Icons.lock_open, color: Colors.amber),
                tooltip: _selectedElement!.isLocked ? 'Unlock Layer' : 'Lock Layer',
                onPressed: () => setState(() => _selectedElement!.isLocked = !_selectedElement!.isLocked),
              ),
              IconButton(
                icon: Icon(_selectedElement!.isHidden ? Icons.visibility_off : Icons.visibility),
                tooltip: _selectedElement!.isHidden ? 'Show Layer' : 'Hide Layer',
                onPressed: () => setState(() => _selectedElement!.isHidden = !_selectedElement!.isHidden),
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                tooltip: 'Delete Selected Vector',
                onPressed: () {
                  setState(() {
                    _elements.remove(_selectedElement);
                    _selectedElement = null;
                    _activeNodeIndex = null;
                  });
                  _autoSaveCanvas();
                },
              ),
            ],
            IconButton(
              icon: const Icon(Icons.file_download_outlined, size: 20),
              tooltip: 'Export as Image Note',
              onPressed: _exportCanvasAsImage,
            ),
            IconButton(
              icon: Icon(Icons.undo, size: 20, color: _elements.isNotEmpty ? (isDark ? Colors.white : Colors.black87) : Colors.grey),
              tooltip: 'Undo',
              onPressed: _elements.isNotEmpty
                  ? () {
                      setState(() {
                        _redoStack.add(_elements.removeLast());
                        _selectedElement = null;
                        _activeNodeIndex = null;
                      });
                      _autoSaveCanvas();
                    }
                  : null,
            ),
            IconButton(
              icon: Icon(Icons.redo, size: 20, color: _redoStack.isNotEmpty ? (isDark ? Colors.white : Colors.black87) : Colors.grey),
              tooltip: 'Redo',
              onPressed: _redoStack.isNotEmpty
                  ? () {
                      setState(() {
                        _elements.add(_redoStack.removeLast());
                      });
                      _autoSaveCanvas();
                    }
                  : null,
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Text(
                  _isSaving ? 'Saving...' : 'Saved',
                  style: TextStyle(fontSize: 12, color: isDark ? Colors.white38 : Colors.grey.shade500),
                ),
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: RepaintBoundary(
                key: _canvasKey,
                child: InteractiveViewer(
                  transformationController: _transController,
                  panEnabled: _panZoomMode,
                  scaleEnabled: _panZoomMode,
                  minScale: 0.5,
                  maxScale: 4.0,
                  child: GestureDetector(
                    onPanStart: _panZoomMode
                        ? null
                        : (details) {
                            final localPos = details.localPosition;
                            if (_selectedTool == CanvasTool.nodeEdit) {
                              DrawElement? hitEl;
                              int? hitNodeIdx;
                              for (final el in _elements.reversed) {
                                if (el.isHidden || el.isLocked) continue;
                                final nIdx = el.hitTestNode(localPos);
                                if (nIdx != null) {
                                  hitEl = el;
                                  hitNodeIdx = nIdx;
                                  break;
                                }
                              }
                              if (hitEl == null && _selectedElement != null) {
                                hitNodeIdx = _selectedElement!.hitTestNode(localPos);
                                if (hitNodeIdx != null) hitEl = _selectedElement;
                              }
                              setState(() {
                                if (hitEl != null) _selectedElement = hitEl;
                                _activeNodeIndex = hitNodeIdx;
                              });
                            } else if (_selectedTool == CanvasTool.select) {
                              DrawElement? hit;
                              for (final el in _elements.reversed) {
                                if (el.hitTest(localPos)) {
                                  hit = el;
                                  break;
                                }
                              }
                              setState(() {
                                _selectedElement = hit;
                                _activeNodeIndex = null;
                                _lastPanPosition = localPos;
                              });
                            } else {
                              setState(() {
                                _selectedElement = null;
                                _activeNodeIndex = null;
                                _redoStack.clear();
                                _activeElement = DrawElement(
                                  tool: _selectedTool,
                                  points: [localPos],
                                  color: _selectedColor,
                                  strokeWidth: _strokeWidth,
                                  strokeStyle: _selectedStyle,
                                  filled: _fillShape,
                                );
                              });
                            }
                          },
                    onPanUpdate: _panZoomMode
                        ? null
                        : (details) {
                            final localPos = details.localPosition;
                            if (_selectedTool == CanvasTool.nodeEdit) {
                              if (_selectedElement != null && _activeNodeIndex != null) {
                                setState(() {
                                  _selectedElement!.moveNode(_activeNodeIndex!, localPos);
                                });
                              }
                            } else if (_selectedTool == CanvasTool.select) {
                              if (_selectedElement != null && !_selectedElement!.isLocked && _lastPanPosition != null) {
                                final delta = localPos - _lastPanPosition!;
                                setState(() {
                                  _selectedElement!.translate(delta);
                                  _lastPanPosition = localPos;
                                });
                              }
                            } else {
                              setState(() {
                                if (_activeElement != null) {
                                  if (_isShapeTool(_selectedTool)) {
                                    _activeElement = DrawElement(
                                      tool: _selectedTool,
                                      points: [_activeElement!.points.first, localPos],
                                      color: _selectedColor,
                                      strokeWidth: _strokeWidth,
                                      strokeStyle: _selectedStyle,
                                      filled: _fillShape,
                                    );
                                  } else {
                                    if (_activeElement!.points.isEmpty ||
                                        (localPos - _activeElement!.points.last).distanceSquared > 36.0) {
                                      _activeElement!.points.add(localPos);
                                    }
                                  }
                                }
                              });
                            }
                          },
                    onPanEnd: _panZoomMode
                        ? null
                        : (_) {
                            if (_selectedTool == CanvasTool.nodeEdit) {
                              if (_selectedElement != null) _autoSaveCanvas();
                            } else if (_selectedTool == CanvasTool.select) {
                              _lastPanPosition = null;
                              if (_selectedElement != null) _autoSaveCanvas();
                            } else {
                              if (_activeElement != null) {
                                if (!_isShapeTool(_activeElement!.tool) && _activeElement!.tool != CanvasTool.eraser) {
                                  _activeElement!.points = simplifyPath(_activeElement!.points, 6.0);
                                }
                                setState(() {
                                  _elements.add(_activeElement!);
                                  _activeElement = null;
                                });
                              }
                              _autoSaveCanvas();
                            }
                          },
                    child: Container(
                      color: Colors.white,
                      width: double.infinity,
                      height: double.infinity,
                      child: CustomPaint(
                        isComplex: true,
                        willChange: true,
                        painter: CanvasBoardPainter(
                          elements: _elements,
                          activeElement: _activeElement,
                          selectedElement: _selectedElement,
                          activeNodeIndex: _activeNodeIndex,
                          gridMode: _gridMode,
                        ),
                        size: Size.infinite,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            _buildStudioToolbar(isDark),
          ],
        ),
      ),
    );
  }

  Widget _buildStudioToolbar(bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF161B2E) : Colors.white,
        border: Border(top: BorderSide(color: isDark ? Colors.white12 : Colors.grey.shade200)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, -3))
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _toolButton(CanvasTool.select, Icons.near_me_rounded, 'Select & Move', isDark),
                  _toolButton(CanvasTool.nodeEdit, Icons.account_tree_rounded, 'Node Vertex Edit', isDark),
                  const SizedBox(width: 4),
                  Container(height: 22, width: 1, color: isDark ? Colors.white24 : Colors.grey.shade300),
                  const SizedBox(width: 4),
                  _toolButton(CanvasTool.pen, Icons.edit_rounded, 'Standard Pen', isDark),
                  _toolButton(CanvasTool.pencil, Icons.mode_edit_outline_rounded, 'Pencil', isDark),
                  _toolButton(CanvasTool.calligraphy, Icons.brush_rounded, 'Calligraphy Nib', isDark),
                  _toolButton(CanvasTool.charcoal, Icons.texture_rounded, 'Charcoal Sketch', isDark),
                  _toolButton(CanvasTool.highlighter, Icons.border_color_rounded, 'Marker', isDark),
                  _toolButton(CanvasTool.glow, Icons.auto_awesome_rounded, 'Neon Glow', isDark),
                  _toolButton(CanvasTool.eraser, Icons.auto_fix_normal_rounded, 'Eraser', isDark),
                  const SizedBox(width: 8),
                  Container(height: 22, width: 1, color: isDark ? Colors.white24 : Colors.grey.shade300),
                  const SizedBox(width: 8),
                  _toolButton(CanvasTool.line, Icons.horizontal_rule_rounded, 'Line', isDark),
                  _toolButton(CanvasTool.curve, Icons.gesture_rounded, 'Curved Arc', isDark),
                  _toolButton(CanvasTool.arrow, Icons.arrow_right_alt_rounded, 'Arrow', isDark),
                  _toolButton(CanvasTool.doubleArrow, Icons.sync_alt_rounded, 'Double Arrow', isDark),
                  _toolButton(CanvasTool.rectangle, Icons.crop_square_rounded, 'Rect', isDark),
                  _toolButton(CanvasTool.roundedRect, Icons.crop_portrait_rounded, 'Rounded Rect', isDark),
                  _toolButton(CanvasTool.circle, Icons.circle_outlined, 'Circle/Oval', isDark),
                  _toolButton(CanvasTool.star, Icons.star_border_rounded, 'Star', isDark),
                  if (_isShapeTool(_selectedTool)) ...[
                    const SizedBox(width: 8),
                    FilterChip(
                      label: const Text('Fill Shape', style: TextStyle(fontSize: 11)),
                      selected: _fillShape,
                      onSelected: (val) => setState(() => _fillShape = val),
                    ),
                  ]
                ],
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                SizedBox(
                  width: 130,
                  child: Row(
                    children: [
                      Icon(Icons.line_weight_rounded, size: 15, color: isDark ? Colors.white60 : Colors.grey.shade600),
                      Expanded(
                        child: Slider(
                          value: _strokeWidth,
                          min: 1.0,
                          max: 32.0,
                          onChanged: (val) => setState(() => _strokeWidth = val),
                        ),
                      ),
                    ],
                  ),
                ),
                PopupMenuButton<StrokeStyle>(
                  tooltip: 'Stroke Style',
                  initialValue: _selectedStyle,
                  onSelected: (style) => setState(() => _selectedStyle = style),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      border: Border.all(color: isDark ? Colors.white24 : Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      _selectedStyle.name.toUpperCase(),
                      style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: isDark ? Colors.white70 : Colors.black87),
                    ),
                  ),
                  itemBuilder: (_) => const [
                    PopupMenuItem(value: StrokeStyle.solid, child: Text('Solid')),
                    PopupMenuItem(value: StrokeStyle.dashed, child: Text('Dashed')),
                    PopupMenuItem(value: StrokeStyle.dotted, child: Text('Dotted')),
                  ],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 28,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _palette.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 7),
                      itemBuilder: (context, i) {
                        final c = _palette[i];
                        final isSelected = _selectedColor == c && _selectedTool != CanvasTool.eraser;
                        return GestureDetector(
                          onTap: () => setState(() {
                            _selectedColor = c;
                            if (_selectedTool == CanvasTool.eraser) _selectedTool = CanvasTool.pen;
                          }),
                          child: Container(
                            width: 25,
                            height: 25,
                            decoration: BoxDecoration(
                              color: c,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isSelected ? Colors.indigoAccent : (isDark ? Colors.white24 : Colors.white),
                                width: isSelected ? 2.5 : 1.2,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _toolButton(CanvasTool tool, IconData icon, String label, bool isDark) {
    final isSelected = _selectedTool == tool;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: Tooltip(
        message: label,
        child: InkWell(
          borderRadius: BorderRadius.circular(6),
          onTap: () => setState(() => _selectedTool = tool),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
            decoration: BoxDecoration(
              color: isSelected ? (isDark ? Colors.indigo.withOpacity(0.35) : Colors.indigo.shade50) : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: isSelected ? Colors.indigoAccent : Colors.transparent),
            ),
            child: Icon(icon, size: 18, color: isSelected ? Colors.indigoAccent : (isDark ? Colors.white70 : Colors.grey.shade700)),
          ),
        ),
      ),
    );
  }
}

class CanvasBoardPainter extends CustomPainter {
  final List<DrawElement> elements;
  final DrawElement? activeElement;
  final DrawElement? selectedElement;
  final int? activeNodeIndex;
  final GridMode gridMode;

  const CanvasBoardPainter({
    required this.elements,
    this.activeElement,
    this.selectedElement,
    this.activeNodeIndex,
    this.gridMode = GridMode.none,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (gridMode == GridMode.dots) {
      final dotPaint = Paint()..color = Colors.blueGrey.withOpacity(0.35)..strokeWidth = 2.0;
      const step = 26.0;
      for (double x = 12; x < size.width; x += step) {
        for (double y = 12; y < size.height; y += step) {
          canvas.drawCircle(Offset(x, y), 1.0, dotPaint);
        }
      }
    } else if (gridMode == GridMode.ruled) {
      final linePaint = Paint()..color = Colors.blueGrey.withOpacity(0.18)..strokeWidth = 0.8;
      const step = 28.0;
      for (double x = 0; x < size.width; x += step) {
        canvas.drawLine(Offset(x, 0), Offset(x, size.height), linePaint);
      }
      for (double y = 0; y < size.height; y += step) {
        canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
      }
    }

    canvas.saveLayer(Rect.fromLTWH(0, 0, size.width, size.height), Paint());
    for (final el in elements) {
      if (!el.isHidden) {
        _renderElement(canvas, el);
        if (el == selectedElement) {
          _drawProfessionalBoundingBox(canvas, el);
        }
      }
    }
    if (activeElement != null) {
      _renderElement(canvas, activeElement!);
    }
    canvas.restore();
  }

  void _drawProfessionalBoundingBox(Canvas canvas, DrawElement el) {
    if (el.points.isEmpty) return;
    double minX = double.infinity, maxX = -double.infinity;
    double minY = double.infinity, maxY = -double.infinity;
    for (final p in el.points) {
      if (p.dx < minX) minX = p.dx;
      if (p.dx > maxX) maxX = p.dx;
      if (p.dy < minY) minY = p.dy;
      if (p.dy > maxY) maxY = p.dy;
    }
    final rect = Rect.fromLTRB(minX - 8, minY - 8, maxX + 8, maxY + 8);
    final boxPaint = Paint()
      ..color = el.isLocked ? Colors.amber : Colors.indigoAccent
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;
    canvas.drawRect(rect, boxPaint);

    final nodePaint = Paint()..color = Colors.white..style = PaintingStyle.fill;
    final nodeBorder = Paint()
      ..color = Colors.indigoAccent
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < el.points.length; i++) {
      final pt = el.points[i];
      final isSelectedNode = i == activeNodeIndex;
      canvas.drawCircle(pt, isSelectedNode ? 7.0 : 5.0, isSelectedNode ? (Paint()..color = Colors.tealAccent) : nodePaint);
      canvas.drawCircle(pt, isSelectedNode ? 7.0 : 5.0, nodeBorder);
    }
  }

  void _renderElement(Canvas canvas, DrawElement el) {
    if (el.points.isEmpty) return;
    final paint = Paint()
      ..isAntiAlias = true
      ..filterQuality = FilterQuality.high
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = el.strokeWidth
      ..style = el.filled ? PaintingStyle.fill : PaintingStyle.stroke;

    switch (el.tool) {
      case CanvasTool.pen:
        paint.color = el.color;
        break;
      case CanvasTool.pencil:
        paint.color = el.color.withOpacity(0.60);
        paint.strokeWidth = math.max(1.0, el.strokeWidth * 0.75);
        break;
      case CanvasTool.calligraphy:
        // Calligraphy: Angled flat nib effect using square cap and slight offset simulation
        paint.color = el.color;
        paint.strokeCap = StrokeCap.square;
        paint.strokeWidth = math.max(2.0, el.strokeWidth * 1.5);
        break;
      case CanvasTool.charcoal:
        // Charcoal: Textured dusty stroke with soft noise blur
        paint.color = el.color.withOpacity(0.5);
        paint.maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.0);
        paint.strokeWidth = el.strokeWidth * 1.3;
        break;
      case CanvasTool.highlighter:
        paint.color = el.color.withOpacity(0.35);
        paint.strokeCap = StrokeCap.square;
        paint.strokeWidth = el.strokeWidth * 2.6;
        break;
      case CanvasTool.glow:
        paint.color = el.color.withOpacity(0.55);
        paint.maskFilter = MaskFilter.blur(BlurStyle.solid, el.strokeWidth * 0.9);
        paint.strokeWidth = el.strokeWidth * 1.6;
        break;
      case CanvasTool.eraser:
        paint.blendMode = BlendMode.clear;
        paint.color = Colors.transparent;
        paint.strokeWidth = el.strokeWidth * 2.2;
        break;
      default:
        paint.color = el.color;
        break;
    }

    switch (el.tool) {
      case CanvasTool.select:
      case CanvasTool.nodeEdit:
        break;
      case CanvasTool.pen:
      case CanvasTool.pencil:
      case CanvasTool.calligraphy:
      case CanvasTool.charcoal:
      case CanvasTool.highlighter:
      case CanvasTool.glow:
      case CanvasTool.eraser:
        _drawSmoothFreehand(canvas, el.points, paint, el.strokeStyle);
        break;
      case CanvasTool.curve:
        _drawCurvedArc(canvas, el.points, paint, el.strokeStyle);
        break;
      case CanvasTool.line:
        if (el.points.length >= 2) _drawStyledLine(canvas, el.points.first, el.points.last, paint, el.strokeStyle);
        break;
      case CanvasTool.arrow:
        if (el.points.length >= 2) _drawArrow(canvas, el.points.first, el.points.last, paint, doubleEnded: false);
        break;
      case CanvasTool.doubleArrow:
        if (el.points.length >= 2) _drawArrow(canvas, el.points.first, el.points.last, paint, doubleEnded: true);
        break;
      case CanvasTool.rectangle:
        if (el.points.length >= 2) {
          final rect = Rect.fromPoints(el.points.first, el.points.last);
          if (el.filled) canvas.drawRect(rect, paint); else _drawStyledPath(canvas, Path()..addRect(rect), paint, el.strokeStyle);
        }
        break;
      case CanvasTool.roundedRect:
        if (el.points.length >= 2) {
          final rect = RRect.fromRectAndRadius(Rect.fromPoints(el.points.first, el.points.last), const Radius.circular(14));
          if (el.filled) canvas.drawRRect(rect, paint); else _drawStyledPath(canvas, Path()..addRRect(rect), paint, el.strokeStyle);
        }
        break;
      case CanvasTool.circle:
        if (el.points.length >= 2) {
          final rect = Rect.fromPoints(el.points.first, el.points.last);
          if (el.filled) canvas.drawOval(rect, paint); else _drawStyledPath(canvas, Path()..addOval(rect), paint, el.strokeStyle);
        }
        break;
      case CanvasTool.star:
        if (el.points.length >= 2) _drawStar(canvas, el.points.first, el.points.last, paint, el.filled);
        break;
    }
  }

  void _drawSmoothFreehand(Canvas canvas, List<Offset> points, Paint paint, StrokeStyle style) {
    if (points.isEmpty) return;
    if (points.length < 3) {
      canvas.drawCircle(points.first, paint.strokeWidth / 2, paint);
      if (points.length == 2) canvas.drawLine(points.first, points.last, paint);
      return;
    }
    final path = Path()..moveTo(points[0].dx, points[0].dy);
    for (int i = 1; i < points.length - 1; i++) {
      final p0 = points[i];
      final p1 = points[i + 1];
      final midPoint = Offset((p0.dx + p1.dx) / 2, (p0.dy + p1.dy) / 2);
      path.quadraticBezierTo(p0.dx, p0.dy, midPoint.dx, midPoint.dy);
    }
    path.lineTo(points.last.dx, points.last.dy);
    _drawStyledPath(canvas, path, paint, style);
  }

  void _drawCurvedArc(Canvas canvas, List<Offset> points, Paint paint, StrokeStyle style) {
    if (points.length < 2) return;
    final start = points.first;
    final end = points.last;
    final control = points.length > 2 ? points[points.length ~/ 2] : Offset((start.dx + end.dx) / 2, start.dy);
    final path = Path()..moveTo(start.dx, start.dy)..quadraticBezierTo(control.dx, control.dy, end.dx, end.dy);
    _drawStyledPath(canvas, path, paint, style);
  }

  void _drawStyledLine(Canvas canvas, Offset p1, Offset p2, Paint paint, StrokeStyle style) {
    _drawStyledPath(canvas, Path()..moveTo(p1.dx, p1.dy)..lineTo(p2.dx, p2.dy), paint, style);
  }

  void _drawArrow(Canvas canvas, Offset from, Offset to, Paint paint, {required bool doubleEnded}) {
    canvas.drawLine(from, to, paint);
    const arrowAngle = 28 * math.pi / 180;
    final arrowSize = math.max(14.0, paint.strokeWidth * 3.5);
    final angleTo = math.atan2(to.dy - from.dy, to.dx - from.dx);
    final p1 = Offset(to.dx - arrowSize * math.cos(angleTo - arrowAngle), to.dy - arrowSize * math.sin(angleTo - arrowAngle));
    final p2 = Offset(to.dx - arrowSize * math.cos(angleTo + arrowAngle), to.dy - arrowSize * math.sin(angleTo + arrowAngle));
    canvas.drawPath(Path()..moveTo(to.dx, to.dy)..lineTo(p1.dx, p1.dy)..lineTo(p2.dx, p2.dy)..close(), Paint()..color = paint.color..style = PaintingStyle.fill);
  }

  void _drawStar(Canvas canvas, Offset p1, Offset p2, Paint paint, bool filled) {
    final center = Offset((p1.dx + p2.dx) / 2, (p1.dy + p2.dy) / 2);
    final radius = (p2 - p1).distance / 2;
    final innerRadius = radius * 0.45;
    const points = 5;
    final path = Path();
    var angle = -math.pi / 2;
    final step = math.pi / points;
    for (int i = 0; i < 2 * points; i++) {
      final r = i.isEven ? radius : innerRadius;
      final x = center.dx + r * math.cos(angle);
      final y = center.dy + r * math.sin(angle);
      if (i == 0) path.moveTo(x, y); else path.lineTo(x, y);
      angle += step;
    }
    path.close();
    canvas.drawPath(path, Paint()..color = paint.color..strokeWidth = paint.strokeWidth..style = filled ? PaintingStyle.fill : PaintingStyle.stroke);
  }

  void _drawStyledPath(Canvas canvas, Path path, Paint paint, StrokeStyle style) {
    if (style == StrokeStyle.solid) {
      canvas.drawPath(path, paint);
      return;
    }
    final dashLength = style == StrokeStyle.dashed ? 10.0 : 3.0;
    final spaceLength = style == StrokeStyle.dashed ? 6.0 : 5.0;
    for (final metric in path.computeMetrics()) {
      double distance = 0.0;
      while (distance < metric.length) {
        final len = math.min(dashLength, metric.length - distance);
        canvas.drawPath(metric.extractPath(distance, distance + len), paint);
        distance += dashLength + spaceLength;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CanvasBoardPainter oldDelegate) => true;
}