import 'package:flutter/material.dart';

class TutorialModal extends StatefulWidget {
  const TutorialModal({super.key});

  static Future<void> show(BuildContext context) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) => const TutorialModal(),
    );
  }

  @override
  State<TutorialModal> createState() => _TutorialModalState();
}

class _TutorialModalState extends State<TutorialModal> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<_TutorialStep> _steps = const [
    _TutorialStep(
      icon: Icons.hub_outlined,
      iconColor: Colors.indigoAccent,
      badge: 'Step 1: The Core Vision',
      title: 'Notes & Tasks Integration',
      description:
          'Notes & Tasks merges multimodal capture with disciplined 5P task execution.\n\n'
          '• Top Tabs: Seamlessly switch between freeform capture (Notes) and structured action (Tasks).\n'
          '• Cross-Linking: Any text, paint sketch, voice memo, or image note can be linked directly to an active task to serve as prerequisites or reference material.',
    ),
    _TutorialStep(
      icon: Icons.add_circle_outline_rounded,
      iconColor: Colors.deepPurpleAccent,
      badge: 'Step 2: Multimodal Note Capture',
      title: 'The Pinwheel (+) Button',
      description:
          'When on the Notes tab, tapping the bottom (+) pinwheel opens 4 capture modes:\n\n'
          '1. Title Prompt: Every note begins with a pre-filled, serial title.\n'
          '2. Text Notes: Features live word/char counters and a Markdown snippet toolbar.\n'
          '3. Paint Notes: Freehand vector sketching with an engineering dot grid.\n'
          '4. Audio Notes: Direct voice recording with lossless format auto-save.\n'
          '5. Image Notes: Local file import with B&W high-contrast scanner mode.',
    ),
    _TutorialStep(
      icon: Icons.alt_route_rounded,
      iconColor: Colors.tealAccent,
      badge: 'Step 3: Eisenhower Triage Engine',
      title: 'New Task & Priority Quadrants',
      description:
          'Tapping "+ New Task" prompts you for title, description, and Importance/Urgency scores:\n\n'
          '• Concentrate (High Urgency + High Importance): Enters the strict 5P execution engine.\n'
          '• Automate: Routes to the AI Blueprint synthesizer for scripting & webhooks.\n'
          '• Delegate: Routes to teammate handoff & external contractor assignment.\n'
          '• Procrastinate: Incubator for parked or deferred ideas.',
    ),
    _TutorialStep(
      icon: Icons.linear_scale_rounded,
      iconColor: Colors.amberAccent,
      badge: 'Step 4: 5P Task Pipeline',
      title: 'Sequential Execution Gates',
      description:
          'Tasks in "Concentrate" advance through 5 strictly enforced stages:\n\n'
          '1. Prioritize: Confirm quadrant strategy.\n'
          '2. Plan: Schedule execution date/time, set duration, and build subtasks (WBS).\n'
          '3. Prepare: Zero-Friction Gate. All mandatory prerequisite checkboxes must be checked to unlock execution.\n'
          '4. Perform: Focus timer cockpit with real-time subtask tracking and blocker RCA.\n'
          '5. Perfect: Quality control acceptance review. If failed, it triggers a 5 Whys RCA that automatically spawns a remedial task.',
    ),
    _TutorialStep(
      icon: Icons.attachment_rounded,
      iconColor: Colors.blueAccent,
      badge: 'Step 5: Connecting Notes to Tasks',
      title: 'Bi-Directional Context',
      description:
          'How the two halves talk to each other:\n\n'
          '• From Notes: Tap the link icon (🔗) on any note row to attach it to an active task.\n'
          '• Inside Task Details: Tap the paperclip icon in the top-right AppBar to view all attached sketches, audio instructions, and image documents without leaving your work session.',
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surfaceColor = isDark ? const Color(0xFF161B2E) : Colors.white;
    final cardColor = isDark ? const Color(0xFF1E2438) : Colors.grey.shade50;
    final border = isDark ? Colors.white12 : Colors.grey.shade300;

    return Dialog(
      backgroundColor: surfaceColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: border),
      ),
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 580, maxHeight: 600),
        child: Column(
          children: [
            // Top Bar with progress indicators
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 12, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: List.generate(
                      _steps.length,
                      (index) => Container(
                        margin: const EdgeInsets.only(right: 6),
                        width: index == _currentPage ? 22 : 7,
                        height: 7,
                        decoration: BoxDecoration(
                          color: index == _currentPage
                              ? Colors.indigoAccent
                              : (isDark ? Colors.white24 : Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, size: 20),
                    visualDensity: VisualDensity.compact,
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),

            // Page View with Step Content
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _steps.length,
                onPageChanged: (i) => setState(() => _currentPage = i),
                itemBuilder: (context, i) {
                  final step = _steps[i];
                  return Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: step.iconColor.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(step.icon, color: step.iconColor, size: 28),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    step.badge.toUpperCase(),
                                    style: TextStyle(
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.bold,
                                      color: step.iconColor,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    step.title,
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: isDark ? Colors.white : Colors.black87,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: cardColor,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: border),
                            ),
                            child: SingleChildScrollView(
                              child: Text(
                                step.description,
                                style: TextStyle(
                                  fontSize: 13.5,
                                  height: 1.55,
                                  color: isDark ? Colors.white70 : Colors.black87,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Bottom Navigation Controls
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (_currentPage > 0)
                    TextButton(
                      onPressed: () {
                        _pageController.previousPage(
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeInOut,
                        );
                      },
                      child: Text(
                        'Previous',
                        style: TextStyle(color: isDark ? Colors.white70 : Colors.black54),
                      ),
                    )
                  else
                    const SizedBox(width: 80),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigoAccent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: () {
                      if (_currentPage < _steps.length - 1) {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        Navigator.pop(context);
                      }
                    },
                    child: Text(
                      _currentPage == _steps.length - 1 ? 'Got it, let\'s start!' : 'Next',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TutorialStep {
  final IconData icon;
  final Color iconColor;
  final String badge;
  final String title;
  final String description;

  const _TutorialStep({
    required this.icon,
    required this.iconColor,
    required this.badge,
    required this.title,
    required this.description,
  });
}