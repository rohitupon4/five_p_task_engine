import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:audioplayers/audioplayers.dart';
import '../../database/app_database.dart';
import '../../state/database_provider.dart';
import '../../state/task_repository.dart';
import '../common/empty_state.dart';
import '../screens/notes/image_note_screen.dart';
import '../screens/notes/paint_note_screen.dart';
import '../screens/notes/text_note_screen.dart';

class NotesTab extends ConsumerStatefulWidget {
  const NotesTab({super.key});

  @override
  ConsumerState<NotesTab> createState() => _NotesTabState();
}

class _NotesTabState extends ConsumerState<NotesTab> {
  void _openFullScreenViewer(BuildContext context, NotesTableData note) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FullscreenNoteViewer(note: note),
      ),
    );
  }

  Future<void> _confirmAndPromoteNote(BuildContext context, NotesTableData note) async {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF161B2E) : Colors.white,
        title: const Text('Convert Note to Task?'),
        content: Text('This will convert "${note.title}" directly into a high-priority task in Concentrate.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Convert'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      final desc = note.type == NoteType.text ? note.payload : (note.extraMetadata ?? 'Promoted from note capture');
      await ref.read(taskRepositoryProvider).addTask(
            title: note.title,
            description: desc,
            importance: 2,
            urgency: 2,
          );
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Converted note directly to task: "${note.title}"'),
            backgroundColor: Colors.teal,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    }
  }

  void _showAttachmentOptionsDialog(BuildContext context, NotesTableData note) {
    final tasksAsync = ref.read(tasksStreamProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    tasksAsync.whenData((tasks) {
      if (tasks.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No active tasks found to attach this note to.')),
        );
        return;
      }
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: isDark ? const Color(0xFF161B2E) : Colors.white,
          title: Text(
            'Select Task to Attach "${note.title}"',
            style: TextStyle(color: isDark ? Colors.white : Colors.black87, fontSize: 16),
          ),
          content: SizedBox(
            width: double.maxFinite,
            height: 300,
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (ctx, i) {
                final t = tasks[i];
                return ListTile(
                  title: Text(t.task.title, style: TextStyle(color: isDark ? Colors.white : Colors.black87, fontSize: 13.5)),
                  subtitle: Text(t.task.priorityCategory.name.toUpperCase(), style: TextStyle(color: isDark ? Colors.white54 : Colors.grey)),
                  trailing: const Icon(Icons.chevron_right, size: 18),
                  onTap: () async {
                    Navigator.pop(ctx);
                    if (note.type == NoteType.text) {
                      _showModeSelectorDialog(context, note, t.task.id, t.task.title);
                    } else {
                      await ref.read(taskRepositoryProvider).linkNoteToTask(note.id, t.task.id);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Attached "${note.title}" to "${t.task.title}"')),
                        );
                      }
                    }
                  },
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text('Cancel', style: TextStyle(color: isDark ? Colors.white70 : Colors.grey)),
            ),
          ],
        ),
      );
    });
  }

  void _showModeSelectorDialog(BuildContext context, NotesTableData note, String taskId, String taskTitle) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF161B2E) : Colors.white,
        title: Text('Attach to "$taskTitle"', style: TextStyle(color: isDark ? Colors.white : Colors.black87, fontSize: 15)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              dense: true,
              leading: const Icon(Icons.link, color: Colors.indigoAccent),
              title: const Text('Attach as a note'),
              onTap: () async {
                Navigator.pop(ctx);
                await ref.read(taskRepositoryProvider).linkNoteToTask(note.id, taskId);
                if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Attached to "$taskTitle"')));
              },
            ),
            ListTile(
              dense: true,
              leading: const Icon(Icons.playlist_add, color: Colors.teal),
              title: const Text('Convert to a subtask'),
              onTap: () async {
                Navigator.pop(ctx);
                await ref.read(taskRepositoryProvider).attachNoteAsSubtask(
                      noteTitle: note.title,
                      notePayload: note.payload,
                      taskId: taskId,
                    );
                if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Attached as subtask to "$taskTitle"')));
              },
            ),
            ListTile(
              dense: true,
              leading: const Icon(Icons.check_box_outlined, color: Colors.orangeAccent),
              title: const Text('Convert to a prerequisite'),
              onTap: () async {
                Navigator.pop(ctx);
                await ref.read(taskRepositoryProvider).attachNoteAsPrerequisite(
                      noteTitle: note.title,
                      taskId: taskId,
                      isMandatory: false,
                    );
                if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Attached as prerequisite to "$taskTitle"')));
              },
            ),
            ListTile(
              dense: true,
              leading: const Icon(Icons.gpp_good_outlined, color: Colors.redAccent),
              title: const Text('Convert to a mandatory prerequisite'),
              onTap: () async {
                Navigator.pop(ctx);
                await ref.read(taskRepositoryProvider).attachNoteAsPrerequisite(
                      noteTitle: note.title,
                      taskId: taskId,
                      isMandatory: true,
                    );
                if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Attached as mandatory prerequisite to "$taskTitle"')));
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showNoteContextMenu(BuildContext context, NotesTableData note, {Offset? globalPosition}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    if (globalPosition != null) {
      // Desktop / Web right-click menu
      showMenu(
        context: context,
        position: RelativeRect.fromRect(
          Rect.fromPoints(globalPosition, globalPosition),
          Offset.zero & MediaQuery.of(context).size,
        ),
        items: [
          if (note.type == NoteType.text)
            const PopupMenuItem(value: 'convert', child: Text('Convert Note to Task')),
          const PopupMenuItem(value: 'attach', child: Text('Attach Note to Task')),
          const PopupMenuItem(value: 'delete', child: Text('Delete Note', style: TextStyle(color: Colors.redAccent))),
        ],
      ).then((value) {
        if (value == 'convert') _confirmAndPromoteNote(context, note);
        if (value == 'attach') _showAttachmentOptionsDialog(context, note);
        if (value == 'delete') _confirmDeleteNote(context, note);
      });
    } else {
      // Mobile long-press bottom sheet
      showModalBottomSheet(
        context: context,
        backgroundColor: isDark ? const Color(0xFF161B2E) : Colors.white,
        builder: (ctx) => SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(note.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
              const Divider(height: 1),
              if (note.type == NoteType.text)
                ListTile(
                  leading: const Icon(Icons.send_rounded, color: Colors.tealAccent),
                  title: const Text('Convert Note Directly to Task'),
                  onTap: () {
                    Navigator.pop(ctx);
                    _confirmAndPromoteNote(context, note);
                  },
                ),
              ListTile(
                leading: const Icon(Icons.link, color: Colors.indigoAccent),
                title: const Text('Attach Note to Task'),
                onTap: () {
                  Navigator.pop(ctx);
                  _showAttachmentOptionsDialog(context, note);
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete_outline, color: Colors.redAccent),
                title: const Text('Delete Note', style: TextStyle(color: Colors.redAccent)),
                onTap: () {
                  Navigator.pop(ctx);
                  _confirmDeleteNote(context, note);
                },
              ),
            ],
          ),
        ),
      );
    }
  }

  String _formatTimestamp(DateTime dt) {
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    final month = months[dt.month - 1];
    final day = dt.day.toString().padLeft(2, '0');
    final hourRaw = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final hour = hourRaw.toString().padLeft(2, '0');
    final minute = dt.minute.toString().padLeft(2, '0');
    final period = dt.hour >= 12 ? 'PM' : 'AM';
    return '$month $day, $hour:$minute $period';
  }

  String _getContentPreview(NotesTableData note) {
    switch (note.type) {
      case NoteType.text:
        return note.payload.replaceAll(RegExp(r'\s+'), ' ').trim();
      case NoteType.paint:
        return note.extraMetadata ?? 'Freehand sketch vector';
      case NoteType.audio:
        return note.extraMetadata ?? 'Voice memo audio';
      case NoteType.image:
        return note.extraMetadata?.isNotEmpty == true
            ? note.extraMetadata!
            : 'Image attachment (${note.payload.split(Platform.pathSeparator).last})';
    }
  }

  void _confirmDeleteNote(BuildContext context, NotesTableData note) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF161B2E) : Colors.white,
        title: Text('Delete Note', style: TextStyle(color: isDark ? Colors.white : Colors.black87)),
        content: Text('Are you sure you want to delete "${note.title}"? This cannot be undone.', style: TextStyle(color: isDark ? Colors.white70 : Colors.black87)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Cancel', style: TextStyle(color: isDark ? Colors.white60 : Colors.grey))),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: Colors.redAccent),
            onPressed: () async {
              Navigator.pop(ctx);
              await ref.read(taskRepositoryProvider).deleteNote(note.id);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Deleted "${note.title}"')));
              }
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final notesAsync = ref.watch(notesStreamProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox.expand(
      child: notesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator(strokeWidth: 2)),
        error: (e, _) => Center(child: Text('Error: $e', style: TextStyle(color: isDark ? Colors.white70 : Colors.black87))),
        data: (notes) {
          if (notes.isEmpty) {
            return const EmptyState(
              icon: Icons.edit_note,
              title: 'No Notes Found',
              subtitle: 'Use the + pinwheel below to capture thoughts, sketches, audio, or images.',
            );
          }
          final sortedNotes = List<NotesTableData>.from(notes);
          sortedNotes.sort((a, b) => b.createdAt.compareTo(a.createdAt));
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1100),
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                itemCount: sortedNotes.length,
                separatorBuilder: (_, __) => Divider(
                  height: 1,
                  thickness: 0.5,
                  color: isDark ? Colors.white10 : Colors.grey.shade200,
                ),
                itemBuilder: (context, i) {
                  final note = sortedNotes[i];
                  final timeFormatted = _formatTimestamp(note.createdAt);
                  final preview = _getContentPreview(note);
                  return GestureDetector(
                    onLongPress: () => _showNoteContextMenu(context, note),
                    onSecondaryTapUp: (details) => _showNoteContextMenu(context, note, globalPosition: details.globalPosition),
                    child: InkWell(
                      onTap: () => _openFullScreenViewer(context, note),
                      borderRadius: BorderRadius.circular(8),
                      hoverColor: isDark ? Colors.white.withOpacity(0.04) : Colors.grey.shade50,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                _buildTypeBadge(note.type, isDark),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    note.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: isDark ? Colors.white : Colors.black87,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Padding(
                              padding: const EdgeInsets.only(left: 64), // Aligned nicely with title
                              child: Row(
                                children: [
                                  Text(
                                    timeFormatted,
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      color: isDark ? Colors.grey.shade500 : Colors.grey.shade500,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      preview,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTypeBadge(NoteType type, bool isDark) {
    Color bg;
    Color fg;
    switch (type) {
      case NoteType.text:
        bg = isDark ? Colors.blue.withOpacity(0.18) : Colors.blue.shade50;
        fg = isDark ? Colors.blueAccent.shade100 : Colors.blue.shade700;
        break;
      case NoteType.paint:
        bg = isDark ? Colors.purple.withOpacity(0.18) : Colors.purple.shade50;
        fg = isDark ? Colors.purpleAccent.shade100 : Colors.purple.shade700;
        break;
      case NoteType.audio:
        bg = isDark ? Colors.deepOrange.withOpacity(0.18) : Colors.deepOrange.shade50;
        fg = isDark ? Colors.deepOrangeAccent.shade100 : Colors.deepOrange.shade700;
        break;
      case NoteType.image:
        bg = isDark ? Colors.teal.withOpacity(0.18) : Colors.teal.shade50;
        fg = isDark ? Colors.tealAccent.shade200 : Colors.teal.shade700;
        break;
    }
    return Container(
      width: 52,
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(vertical: 3),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(4)),
      child: Text(
        type.name.toUpperCase(),
        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: fg, letterSpacing: 0.5),
      ),
    );
  }
}

class FullscreenNoteViewer extends ConsumerStatefulWidget {
  final NotesTableData note;
  const FullscreenNoteViewer({super.key, required this.note});

  @override
  ConsumerState<FullscreenNoteViewer> createState() => _FullscreenNoteViewerState();
}

class _FullscreenNoteViewerState extends ConsumerState<FullscreenNoteViewer> {
  AudioPlayer? _player;
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    if (widget.note.type == NoteType.audio) {
      _player = AudioPlayer();
      _player!.onPlayerStateChanged.listen((state) {
        if (mounted) setState(() => _isPlaying = state == PlayerState.playing);
      });
    }
  }

  @override
  void dispose() {
    _player?.dispose();
    super.dispose();
  }

  Widget _buildBody(NotesTableData note, bool isDark) {
    switch (note.type) {
      case NoteType.text:
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: SelectableText(
            note.payload,
            style: TextStyle(fontSize: 16, height: 1.7, color: isDark ? Colors.white : Colors.black87),
          ),
        );
      case NoteType.paint:
        try {
          final List raw = jsonDecode(note.payload);
          final elements = raw.map((item) => DrawElement.fromJson(item as Map<String, dynamic>)).toList();
          return Container(
            color: Colors.white,
            width: double.infinity,
            height: double.infinity,
            child: CustomPaint(
              isComplex: true,
              painter: _DisplaySketchPainter(elements: elements),
              size: Size.infinite,
            ),
          );
        } catch (_) {
          return Center(child: Text('Unable to parse sketch vectors.', style: TextStyle(color: isDark ? Colors.white70 : Colors.black87)));
        }
      case NoteType.audio:
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(note.extraMetadata ?? 'Voice Recording', style: TextStyle(color: isDark ? Colors.white60 : Colors.grey.shade600, fontSize: 14)),
              const SizedBox(height: 28),
              CircleAvatar(
                radius: 42,
                backgroundColor: isDark ? Colors.deepOrange.withOpacity(0.2) : Colors.deepOrange.shade100,
                child: IconButton(
                  iconSize: 42,
                  color: Colors.deepOrange,
                  icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
                  onPressed: () async {
                    if (_isPlaying) {
                      await _player?.pause();
                    } else {
                      final uri = Uri.file(note.payload).toString();
                      await _player?.play(UrlSource(uri));
                    }
                  },
                ),
              ),
            ],
          ),
        );
      case NoteType.image:
        final file = File(note.payload);
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: file.existsSync()
                    ? Image.file(file, cacheWidth: 1080, fit: BoxFit.contain, width: double.infinity)
                    : Container(height: 220, color: isDark ? Colors.white10 : Colors.grey.shade100, child: const Center(child: Text('Image file cannot be located on disk.'))),
              ),
              if (note.extraMetadata != null && note.extraMetadata!.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(note.extraMetadata!, style: TextStyle(fontSize: 14, color: isDark ? Colors.white70 : Colors.grey.shade800)),
              ]
            ],
          ),
        );
    }
  }

  void _openEditorAndPopBackToList(NotesTableData note) async {
    Widget editor;
    if (note.type == NoteType.text) {
      editor = TextNoteScreen(title: note.title, initialText: note.payload, noteId: note.id);
    } else if (note.type == NoteType.paint) {
      editor = PaintNoteScreen(title: note.title, initialPayload: note.payload, noteId: note.id);
    } else if (note.type == NoteType.image) {
      editor = ImageNoteScreen(title: note.title, initialImagePath: note.payload, initialCaption: note.extraMetadata, noteId: note.id);
    } else {
      return;
    }
    final popped = await Navigator.push<bool>(context, MaterialPageRoute(builder: (_) => editor));
    if (popped == true && mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final note = widget.note;
    final canEdit = note.type == NoteType.text || note.type == NoteType.paint || note.type == NoteType.image;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(note.title, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 17, color: isDark ? Colors.white : Colors.black87)),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0.5,
        actions: [
          if (canEdit)
            IconButton(
              icon: Icon(Icons.edit_outlined, size: 20, color: isDark ? Colors.white70 : Colors.black87),
              tooltip: 'Edit Note',
              onPressed: () => _openEditorAndPopBackToList(note),
            ),
        ],
      ),
      body: SafeArea(child: _buildBody(note, isDark)),
    );
  }
}

class _DisplaySketchPainter extends CustomPainter {
  final List<DrawElement> elements;
  const _DisplaySketchPainter({required this.elements});

  @override
  void paint(Canvas canvas, Size size) {
    CanvasBoardPainter(elements: elements).paint(canvas, size);
  }

  @override
  bool shouldRepaint(covariant _DisplaySketchPainter oldDelegate) => false;
}