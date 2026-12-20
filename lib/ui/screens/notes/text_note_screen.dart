import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../database/app_database.dart';
import '../../../state/database_provider.dart';
import '../../../state/task_repository.dart';
import '../../widgets/note_scaffold.dart';

class TextNoteScreen extends ConsumerStatefulWidget {
  final String title;
  final String? initialText;
  final String? noteId;

  const TextNoteScreen({
    super.key,
    required this.title,
    this.initialText,
    this.noteId,
  });

  @override
  ConsumerState<TextNoteScreen> createState() => _TextNoteScreenState();
}

class _TextNoteScreenState extends ConsumerState<TextNoteScreen> {
  late TextEditingController _titleController;
  late TextEditingController _bodyController;
  String? _currentNoteId;
  Timer? _debounceTimer;
  bool _isSaving = false;
  DateTime? _lastSaved;
  bool _previewMode = false;
  int _wordCount = 0;
  int _charCount = 0;

  @override
  void initState() {
    super.initState();
    _currentNoteId = widget.noteId;
    _titleController = TextEditingController(
      text: widget.title.isNotEmpty ? widget.title : 'Text Note',
    );
    _bodyController = TextEditingController(text: widget.initialText ?? '');
    _updateCounts();
    _titleController.addListener(_onTextChanged);
    _bodyController.addListener(_onTextChanged);
  }

  void _updateCounts() {
    final text = _bodyController.text.trim();
    setState(() {
      _charCount = text.length;
      _wordCount = text.isEmpty ? 0 : text.split(RegExp(r'\s+')).length;
    });
  }

  void _onTextChanged() {
    _updateCounts();
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 700), _executeAutoSave);
  }

  Future<void> _executeAutoSave() async {
    final title = _titleController.text.trim().isNotEmpty
        ? _titleController.text.trim()
        : (widget.title.isNotEmpty ? widget.title : 'Text Note');
    final payload = _bodyController.text.trim();
    if (title.isEmpty && payload.isEmpty) return;

    setState(() => _isSaving = true);
    final repo = ref.read(taskRepositoryProvider);
    if (_currentNoteId != null) {
      await repo.updateNote(
        id: _currentNoteId!,
        title: title,
        payload: payload,
      );
    } else {
      final newNote = await repo.addNote(
        title: title,
        type: NoteType.text,
        payload: payload,
      );
      _currentNoteId = newNote.id;
    }
    if (mounted) {
      setState(() {
        _isSaving = false;
        _lastSaved = DateTime.now();
      });
    }
  }

  void _insertSnippet(String snippet) {
    final text = _bodyController.text;
    final selection = _bodyController.selection;
    final start = selection.start >= 0 ? selection.start : text.length;
    final end = selection.end >= 0 ? selection.end : text.length;
    final newText = text.replaceRange(start, end, snippet);

    _bodyController.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: start + snippet.length),
    );
  }

  void _insertMarkdownTable() {
    const tableTemplate =
        '\n| Spec / Item | Status | Notes |\n|---|---|---|\n| Architecture | Ready | v5 Drift Engine |\n| UI Layout | In Progress | Custom Painter |\n\n';
    _insertSnippet(tableTemplate);
  }

  void _extractToTaskSubtasks() {
    final text = _bodyController.text;
    final selection = _bodyController.selection;
    final targetText = (selection.isValid && !selection.isCollapsed)
        ? text.substring(selection.start, selection.end)
        : text;

    final lines = targetText
        .split('\n')
        .map((l) => l.replaceAll(RegExp(r'^(\s*[-*•]|\s*-\s*\[[ x]\])\s*'), '').trim())
        .where((l) => l.isNotEmpty)
        .toList();

    if (lines.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No text lines or bullet points found to extract.')),
      );
      return;
    }

    final tasksAsync = ref.read(tasksStreamProvider);
    tasksAsync.whenData((tasks) {
      final concentrateTasks = tasks
          .where((t) => t.task.currentStage == StageEnum.plan)
          .toList();
      if (concentrateTasks.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No active tasks in Stage 2 (Plan) to append subtasks to.')),
        );
        return;
      }

      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text('Append ${lines.length} Subtasks to Task'),
          content: SizedBox(
            width: double.maxFinite,
            height: 240,
            child: ListView.builder(
              itemCount: concentrateTasks.length,
              itemBuilder: (ctx, i) {
                final t = concentrateTasks[i];
                return ListTile(
                  title: Text(t.task.title),
                  subtitle: Text('${t.subtasks.length} existing subtasks'),
                  onTap: () async {
                    final existing = t.subtasks
                        .map((s) => (
                              id: s.id,
                              title: s.title,
                              durationValue: s.durationValue,
                              durationUnit: s.durationUnit,
                            ))
                        .toList();

                    for (final l in lines) {
                      existing.add((
                        id: const Uuid().v4(),
                        title: l,
                        durationValue: 15,
                        durationUnit: DurationUnit.minutes,
                      ));
                    }

                    await ref.read(taskRepositoryProvider).updatePlan(
                          t.task.id,
                          t.task.durationValue,
                          t.task.durationUnit,
                          existing,
                          scheduledAt: t.task.scheduledAt,
                        );

                    if (ctx.mounted) {
                      Navigator.pop(ctx);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Added ${lines.length} subtasks to "${t.task.title}"'),
                          backgroundColor: Colors.teal,
                        ),
                      );
                    }
                  },
                );
              },
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ],
        ),
      );
    });
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final readingTime = (_wordCount / 200).ceil();

    return NoteScaffold(
      titleController: _titleController,
      fallbackTitle: widget.title,
      isSaving: _isSaving,
      lastSaved: _lastSaved,
      actions: [
        Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              '$_wordCount words · ${readingTime}m read',
              style: TextStyle(
                fontSize: 11,
                color: isDark ? Colors.white38 : Colors.grey.shade600,
              ),
            ),
          ),
        ),
        IconButton(
          icon: Icon(_previewMode ? Icons.edit_note : Icons.chrome_reader_mode_outlined, size: 20),
          tooltip: _previewMode ? 'Switch to Edit' : 'Render Formatted View',
          onPressed: () => setState(() => _previewMode = !_previewMode),
        ),
        IconButton(
          icon: const Icon(Icons.playlist_add_check_rounded, size: 20, color: Colors.indigoAccent),
          tooltip: 'Extract Lines to Plan Subtasks (WBS)',
          onPressed: _extractToTaskSubtasks,
        ),
      ],
      body: Column(
        children: [
          if (!_previewMode)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF161B2E) : Colors.grey.shade100,
                border: Border(bottom: BorderSide(color: isDark ? Colors.white10 : Colors.grey.shade300)),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _toolChip('Checklist', '- [ ] ', Icons.check_box_outlined, isDark),
                    _toolChip('H1', '# ', Icons.title, isDark),
                    _toolChip('H2', '## ', Icons.format_size, isDark),
                    _toolChip('Bullet', '• ', Icons.format_list_bulleted, isDark),
                    _toolChip('Code', '`code`', Icons.code, isDark),
                    _toolChip('Table', '', Icons.table_chart_outlined, isDark, onTap: _insertMarkdownTable),
                    _toolChip('Divider', '\n---\n', Icons.horizontal_rule, isDark),
                  ],
                ),
              ),
            ),
          Expanded(
            child: _previewMode
                ? SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: SelectableText(
                      _bodyController.text,
                      style: TextStyle(
                        fontSize: 15.5,
                        height: 1.7,
                        color: isDark ? Colors.white70 : Colors.black87,
                        fontFamily: 'monospace',
                      ),
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: TextField(
                      controller: _bodyController,
                      maxLines: null,
                      expands: true,
                      keyboardType: TextInputType.multiline,
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.6,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Start writing or paste notes...',
                        hintStyle: TextStyle(color: isDark ? Colors.white38 : Colors.grey),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _toolChip(String label, String snippet, IconData icon, bool isDark, {VoidCallback? onTap}) {
    return Padding(
      padding: const EdgeInsets.only(right: 6),
      child: ActionChip(
        avatar: Icon(icon, size: 14, color: isDark ? Colors.white70 : Colors.black87),
        label: Text(label, style: const TextStyle(fontSize: 11)),
        backgroundColor: isDark ? Colors.white.withOpacity(0.06) : Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 4),
        onPressed: onTap ?? () => _insertSnippet(snippet),
      ),
    );
  }
}