import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../database/app_database.dart';
import '../../state/database_provider.dart';
import '../../state/theme_provider.dart';
import '../modals/new_task_bottom_sheet.dart';
import '../modals/tutorial_modal.dart';
import '../screens/notes/audio_note_screen.dart';
import '../screens/notes/image_note_screen.dart';
import '../screens/notes/paint_note_screen.dart';
import '../screens/notes/text_note_screen.dart';
import '../tabs/notes_tab.dart';
import '../widgets/half_pinwheel_fab.dart';
import 'tasks_screen.dart';

class HomeDashboard extends ConsumerStatefulWidget {
  const HomeDashboard({super.key});

  @override
  ConsumerState<HomeDashboard> createState() => _HomeDashboardState();
}

class _HomeDashboardState extends ConsumerState<HomeDashboard>
    with SingleTickerProviderStateMixin {
  late final TabController _primaryTabController;

  @override
  void initState() {
    super.initState();
    _primaryTabController = TabController(length: 2, vsync: this);
    _primaryTabController.addListener(() {
      if (mounted) setState(() {});
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkFirstTimeTutorial();
    });
  }

  Future<void> _checkFirstTimeTutorial() async {
    final prefs = await SharedPreferences.getInstance();
    final hasSeen = prefs.getBool('has_seen_tutorial_v1') ?? false;
    if (!hasSeen && mounted) {
      await prefs.setBool('has_seen_tutorial_v1', true);
      TutorialModal.show(context);
    }
  }

  @override
  void dispose() {
    _primaryTabController.dispose();
    super.dispose();
  }

  Future<String?> _promptNoteTitle(BuildContext context, NoteType type) async {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final typeCap = type.name[0].toUpperCase() + type.name.substring(1);
    final notesAsync = ref.read(notesStreamProvider);
    String defaultTitle;
    if (notesAsync.hasValue) {
      final existingCount = notesAsync.value!.where((n) => n.type == type).length;
      defaultTitle = '$typeCap Note #${existingCount + 1}';
    } else {
      final timestampToken = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      defaultTitle = '$typeCap Note $timestampToken';
    }
    final controller = TextEditingController(text: defaultTitle);
    return showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF161B2E) : Colors.white,
        title: Text(
          'New $typeCap Note',
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Enter a title or filename for this note:',
              style: TextStyle(
                fontSize: 13,
                color: isDark ? Colors.white70 : Colors.black54,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              autofocus: true,
              style: TextStyle(color: isDark ? Colors.white : Colors.black87),
              decoration: InputDecoration(
                hintText: 'e.g., Quick thought, Spec sketch, Voice memo',
                hintStyle: TextStyle(color: isDark ? Colors.white38 : Colors.grey),
                isDense: true,
                border: const OutlineInputBorder(),
              ),
              onSubmitted: (val) {
                final trimmed = val.trim();
                Navigator.pop(ctx, trimmed.isEmpty ? defaultTitle : trimmed);
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, null),
            child: Text(
              'Cancel',
              style: TextStyle(color: isDark ? Colors.white60 : Colors.grey.shade700),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              final trimmed = controller.text.trim();
              Navigator.pop(ctx, trimmed.isEmpty ? defaultTitle : trimmed);
            },
            child: const Text('Create Note'),
          ),
        ],
      ),
    );
  }

  void _handleSelectNoteType(NoteType type) async {
    final title = await _promptNoteTitle(context, type);
    if (title == null || title.trim().isEmpty || !mounted) return;
    final noteTitle = title.trim();
    switch (type) {
      case NoteType.text:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => TextNoteScreen(title: noteTitle)),
        );
        break;
      case NoteType.paint:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => PaintNoteScreen(title: noteTitle)),
        );
        break;
      case NoteType.audio:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => AudioNoteScreen(title: noteTitle)),
        );
        break;
      case NoteType.image:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ImageNoteScreen(title: noteTitle)),
        );
        break;
    }
  }

  void _openNewTaskModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const NewTaskBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final isDark = themeMode == ThemeMode.dark;
    final isNotesActive = _primaryTabController.index == 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Notes & Tasks',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        elevation: 0.5,
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline_rounded, size: 21),
            tooltip: 'App Guide & 5P Walkthrough',
            onPressed: () => TutorialModal.show(context),
          ),
          IconButton(
            icon: Icon(
              isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
              size: 20,
            ),
            tooltip: isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode',
            onPressed: () => ref.read(themeModeProvider.notifier).toggleTheme(),
          ),
          const SizedBox(width: 8),
        ],
        bottom: TabBar(
          controller: _primaryTabController,
          labelStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
          indicatorColor: Colors.indigoAccent,
          indicatorWeight: 3,
          tabs: const [
            Tab(
              icon: Icon(Icons.note_alt_outlined, size: 18),
              text: 'Notes',
            ),
            Tab(
              icon: Icon(Icons.check_circle_outline, size: 18),
              text: 'Tasks',
            ),
          ],
        ),
      ),
      body: GestureDetector(
        // Global edge/horizontal swipe detector for primary tabs
        behavior: HitTestBehavior.translucent,
        onHorizontalDragEnd: (details) {
          final velocity = details.primaryVelocity ?? 0;
          // If we are on Tasks view and swipe right strongly, jump back to Notes
          if (_primaryTabController.index == 1 && velocity > 300) {
            _primaryTabController.animateTo(0);
          }
          // If we are on Notes view and swipe left strongly, jump to Tasks
          else if (_primaryTabController.index == 0 && velocity < -300) {
            _primaryTabController.animateTo(1);
          }
        },
        child: TabBarView(
          controller: _primaryTabController,
          children: [
            const NotesTab(),
            TasksScreen(
              onSwipeBackToNotes: () => _primaryTabController.animateTo(0),
            ),
          ],
        ),
      ),
      floatingActionButton: isNotesActive
          ? HalfPinwheelFab(
              onSelectNoteType: _handleSelectNoteType,
            )
          : FloatingActionButton.extended(
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.add_task, size: 20),
              label: const Text('New Task', style: TextStyle(fontWeight: FontWeight.w600)),
              onPressed: _openNewTaskModal,
            ),
    );
  }
}