import 'package:flutter/material.dart';

class NoteScaffold extends StatelessWidget {
  final TextEditingController titleController;
  final String fallbackTitle;
  final bool isSaving;
  final DateTime? lastSaved;
  final List<Widget> actions;
  final Widget body;
  final Widget? bottomBar;
  final Color? backgroundColor;

  const NoteScaffold({
    super.key,
    required this.titleController,
    required this.fallbackTitle,
    required this.isSaving,
    this.lastSaved,
    this.actions = const [],
    required this.body,
    this.bottomBar,
    this.backgroundColor,
  });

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
        backgroundColor: backgroundColor ?? Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          elevation: 0.5,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: isDark ? Colors.white : Colors.black87),
            onPressed: () => Navigator.pop(context, true),
          ),
          title: TextField(
            controller: titleController,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 17,
              color: isDark ? Colors.white : Colors.black87,
            ),
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: fallbackTitle,
              hintStyle: TextStyle(color: isDark ? Colors.white38 : Colors.grey),
            ),
          ),
          actions: [
            ...actions,
            Center(
              child: Padding(
                padding: const EdgeInsets.only(right: 16, left: 8),
                child: Text(
                  isSaving ? 'Saving...' : (lastSaved != null ? 'Saved' : ''),
                  style: const TextStyle(fontSize: 12, color: Colors.tealAccent),
                ),
              ),
            ),
          ],
        ),
        body: body,
        bottomNavigationBar: bottomBar,
      ),
    );
  }
}