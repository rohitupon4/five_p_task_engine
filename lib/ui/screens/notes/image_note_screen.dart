import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_selector/file_selector.dart';
import 'package:image_picker/image_picker.dart';
import '../../../database/app_database.dart';
import '../../../state/task_repository.dart';

class ImageNoteScreen extends ConsumerStatefulWidget {
  final String title;
  final String? initialImagePath;
  final String? initialCaption;
  final String? noteId;

  const ImageNoteScreen({
    super.key,
    required this.title,
    this.initialImagePath,
    this.initialCaption,
    this.noteId,
  });

  @override
  ConsumerState<ImageNoteScreen> createState() => _ImageNoteScreenState();
}

class _ImageNoteScreenState extends ConsumerState<ImageNoteScreen> {
  final _captionController = TextEditingController();
  late TextEditingController _titleController;
  String? _selectedImagePath;
  String? _currentNoteId;
  bool _isSaving = false;
  Timer? _debounceTimer;

  int _rotationQuarterTurns = 0;
  bool _flipHorizontal = false;
  bool _highContrastDocMode = false;
  bool _overlayDrawMode = false;

  final List<List<Offset>> _drawnLines = [];
  List<Offset>? _currentLine;

  @override
  void initState() {
    super.initState();
    _currentNoteId = widget.noteId;
    _selectedImagePath = widget.initialImagePath;
    _captionController.text = widget.initialCaption ?? '';
    _titleController = TextEditingController(
      text: widget.title.isNotEmpty ? widget.title : 'Image Note',
    );
    _captionController.addListener(_onCaptionChanged);
    _titleController.addListener(_onCaptionChanged);
  }

  void _onCaptionChanged() {
    if (_selectedImagePath == null) return;
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 700), () {
      _autoSaveImageNote();
    });
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _captionController.dispose();
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _pickImageDesktopOrMobile(bool fromCamera) async {
    try {
      String? imagePath;

      if (!kIsWeb && (Platform.isWindows || Platform.isLinux || Platform.isMacOS)) {
        const typeGroup = XTypeGroup(
          label: 'images',
          extensions: <String>['jpg', 'jpeg', 'png', 'webp', 'bmp'],
        );
        final file = await openFile(acceptedTypeGroups: <XTypeGroup>[typeGroup]);
        if (file != null) imagePath = file.path;
      } else {
        final picker = ImagePicker();
        final xFile = await picker.pickImage(
          source: fromCamera ? ImageSource.camera : ImageSource.gallery,
        );
        if (xFile != null) imagePath = xFile.path;
      }

      if (imagePath != null && imagePath.isNotEmpty) {
        setState(() {
          _selectedImagePath = imagePath;
          _rotationQuarterTurns = 0;
          _flipHorizontal = false;
          _drawnLines.clear();
        });
        await _autoSaveImageNote();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error selecting image: $e'), backgroundColor: Colors.redAccent),
        );
      }
    }
  }

  Future<void> _autoSaveImageNote() async {
    if (_selectedImagePath == null) return;
    setState(() => _isSaving = true);

    final repo = ref.read(taskRepositoryProvider);
    final title = _titleController.text.trim().isNotEmpty
        ? _titleController.text.trim()
        : (widget.title.isNotEmpty ? widget.title : 'Image Note');
    final caption = _captionController.text.trim();

    try {
      if (_currentNoteId != null) {
        await repo.updateNote(
          id: _currentNoteId!,
          title: title,
          payload: _selectedImagePath!,
          extraMetadata: caption,
        );
      } else {
        final note = await repo.addNote(
          title: title,
          type: NoteType.image,
          payload: _selectedImagePath!,
          extraMetadata: caption,
        );
        _currentNoteId = note.id;
      }

      if (mounted) setState(() => _isSaving = false);
    } catch (e) {
      if (mounted) {
        setState(() => _isSaving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to save image note: $e'), backgroundColor: Colors.redAccent),
        );
      }
    }
  }

  Widget _buildFilteredImage() {
    // Memory capped texture to avoid desktop RAM bloat
    Widget img = Image.file(
      File(_selectedImagePath!),
      cacheWidth: 1440,
      fit: BoxFit.contain,
    );

    if (_highContrastDocMode) {
      img = ColorFiltered(
        colorFilter: const ColorFilter.matrix(<double>[
          1.5, 1.5, 1.5, 0, -160,
          1.5, 1.5, 1.5, 0, -160,
          1.5, 1.5, 1.5, 0, -160,
          0,   0,   0,   1, 0,
        ]),
        child: img,
      );
    }

    return RotatedBox(
      quarterTurns: _rotationQuarterTurns,
      child: Transform(
        alignment: Alignment.center,
        transform: Matrix4.rotationY(_flipHorizontal ? 3.14159 : 0),
        child: img,
      ),
    );
  }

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
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: isDark ? Colors.white : Colors.black87),
            onPressed: () => Navigator.pop(context, true),
          ),
          title: TextField(
            controller: _titleController,
            style: TextStyle(
              color: isDark ? Colors.white : Colors.black87,
              fontWeight: FontWeight.bold,
              fontSize: 17,
            ),
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: widget.title,
              hintStyle: TextStyle(color: isDark ? Colors.white38 : Colors.grey),
            ),
          ),
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          elevation: 0.5,
          iconTheme: IconThemeData(color: isDark ? Colors.white : Colors.black87),
          actions: [
            if (_selectedImagePath != null) ...[
              IconButton(
                icon: Icon(
                  Icons.draw_outlined,
                  color: _overlayDrawMode ? Colors.redAccent : null,
                ),
                tooltip: _overlayDrawMode ? 'Disable Annotation Pen' : 'Annotate on Image',
                onPressed: () => setState(() => _overlayDrawMode = !_overlayDrawMode),
              ),
              IconButton(
                icon: Icon(
                  _highContrastDocMode ? Icons.document_scanner : Icons.document_scanner_outlined,
                  color: _highContrastDocMode ? Colors.tealAccent : null,
                ),
                tooltip: 'High-Contrast Whiteboard/Doc Mode',
                onPressed: () => setState(() => _highContrastDocMode = !_highContrastDocMode),
              ),
              IconButton(
                icon: const Icon(Icons.rotate_left_rounded),
                tooltip: 'Rotate Left (Anticlockwise 90°)',
                onPressed: () {
                  setState(() => _rotationQuarterTurns = (_rotationQuarterTurns + 3) % 4);
                },
              ),
              IconButton(
                icon: const Icon(Icons.rotate_right_rounded),
                tooltip: 'Rotate Right (Clockwise 90°)',
                onPressed: () {
                  setState(() => _rotationQuarterTurns = (_rotationQuarterTurns + 1) % 4);
                },
              ),
              IconButton(
                icon: const Icon(Icons.flip_rounded),
                tooltip: 'Flip Horizontal',
                onPressed: () => setState(() => _flipHorizontal = !_flipHorizontal),
              ),
            ],
            Center(
              child: Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Text(
                  _isSaving ? 'Saving...' : (_currentNoteId != null ? 'Saved' : ''),
                  style: const TextStyle(fontSize: 12, color: Colors.tealAccent),
                ),
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: _selectedImagePath == null
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.image_outlined,
                            size: 64,
                            color: isDark ? Colors.white24 : Colors.grey.shade400,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'No Image Loaded',
                            style: TextStyle(color: isDark ? Colors.white54 : Colors.grey.shade600),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.indigo,
                                  foregroundColor: Colors.white,
                                ),
                                onPressed: () => _pickImageDesktopOrMobile(false),
                                icon: const Icon(Icons.photo_library),
                                label: const Text('Browse Files'),
                              ),
                              if (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) ...[
                                const SizedBox(width: 12),
                                ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.teal,
                                    foregroundColor: Colors.white,
                                  ),
                                  onPressed: () => _pickImageDesktopOrMobile(true),
                                  icon: const Icon(Icons.camera_alt),
                                  label: const Text('Camera'),
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                    )
                  : Stack(
                      children: [
                        Positioned.fill(
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            alignment: Alignment.center,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: _buildFilteredImage(),
                            ),
                          ),
                        ),
                        if (_overlayDrawMode)
                          Positioned.fill(
                            child: GestureDetector(
                              onPanStart: (details) {
                                setState(() {
                                  _currentLine = [details.localPosition];
                                });
                              },
                              onPanUpdate: (details) {
                                setState(() {
                                  _currentLine?.add(details.localPosition);
                                });
                              },
                              onPanEnd: (_) {
                                setState(() {
                                  if (_currentLine != null) {
                                    _drawnLines.add(_currentLine!);
                                    _currentLine = null;
                                  }
                                });
                              },
                              child: CustomPaint(
                                painter: _SimpleOverlayPainter(lines: _drawnLines, currentLine: _currentLine),
                                size: Size.infinite,
                              ),
                            ),
                          ),
                      ],
                    ),
            ),
            Container(
              color: isDark ? const Color(0xFF161B2E) : Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  TextField(
                    controller: _captionController,
                    style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                    decoration: InputDecoration(
                      labelText: 'Annotation / Caption',
                      labelStyle: TextStyle(color: isDark ? Colors.white70 : Colors.black54),
                      hintStyle: TextStyle(color: isDark ? Colors.white38 : Colors.grey),
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  if (_selectedImagePath != null) ...[
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton.icon(
                          style: TextButton.styleFrom(
                            foregroundColor: isDark ? Colors.tealAccent : Colors.teal,
                          ),
                          onPressed: () => _pickImageDesktopOrMobile(false),
                          icon: const Icon(Icons.refresh, size: 16),
                          label: const Text('Replace Image'),
                        ),
                        if (_drawnLines.isNotEmpty)
                          TextButton.icon(
                            style: TextButton.styleFrom(foregroundColor: Colors.redAccent),
                            onPressed: () => setState(() => _drawnLines.clear()),
                            icon: const Icon(Icons.clear, size: 16),
                            label: const Text('Clear Ink'),
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SimpleOverlayPainter extends CustomPainter {
  final List<List<Offset>> lines;
  final List<Offset>? currentLine;

  const _SimpleOverlayPainter({required this.lines, this.currentLine});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.redAccent
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    for (final line in lines) {
      if (line.length > 1) {
        final path = Path()..moveTo(line.first.dx, line.first.dy);
        for (int i = 1; i < line.length; i++) {
          path.lineTo(line[i].dx, line[i].dy);
        }
        canvas.drawPath(path, paint);
      }
    }

    if (currentLine != null && currentLine!.length > 1) {
      final path = Path()..moveTo(currentLine!.first.dx, currentLine!.first.dy);
      for (int i = 1; i < currentLine!.length; i++) {
        path.lineTo(currentLine![i].dx, currentLine![i].dy);
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _SimpleOverlayPainter oldDelegate) => true;
}