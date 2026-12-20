import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../database/app_database.dart';

class HalfPinwheelFab extends StatefulWidget {
  final Function(NoteType type) onSelectNoteType;

  const HalfPinwheelFab({super.key, required this.onSelectNoteType});

  @override
  State<HalfPinwheelFab> createState() => _HalfPinwheelFabState();
}

class _HalfPinwheelFabState extends State<HalfPinwheelFab>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isOpen = false;

  final List<_PinItem> _items = const [
    _PinItem(type: NoteType.text, icon: Icons.description_outlined, color: Colors.blue, label: 'Text'),
    _PinItem(type: NoteType.paint, icon: Icons.brush_outlined, color: Colors.purple, label: 'Paint'),
    _PinItem(type: NoteType.audio, icon: Icons.mic_outlined, color: Colors.deepOrange, label: 'Audio'),
    _PinItem(type: NoteType.image, icon: Icons.photo_camera_outlined, color: Colors.teal, label: 'Image'),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 250));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      _isOpen = !_isOpen;
      if (_isOpen) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    const double radius = 95.0;

    return Stack(
      alignment: Alignment.bottomRight,
      clipBehavior: Clip.none,
      children: [
        if (_isOpen)
          GestureDetector(
            onTap: _toggle,
            behavior: HitTestBehavior.translucent,
            child: const SizedBox(width: 260, height: 260),
          ),
        ...List.generate(_items.length, (i) {
          // Arc spread across upper-left quadrant (180° to 270°)
          final double angle = math.pi + (i * (math.pi / 2) / (_items.length - 1));

          return AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final double dist = _controller.value * radius;
              final double x = dist * math.cos(angle);
              final double y = dist * math.sin(angle);

              return Transform.translate(
                offset: Offset(x, y),
                child: Opacity(
                  opacity: _controller.value,
                  child: Transform.scale(
                    scale: _controller.value,
                    child: child,
                  ),
                ),
              );
            },
            child: FloatingActionButton.small(
              heroTag: 'pin_${_items[i].label}',
              backgroundColor: _items[i].color,
              foregroundColor: Colors.white,
              tooltip: _items[i].label,
              onPressed: () {
                _toggle();
                widget.onSelectNoteType(_items[i].type);
              },
              child: Icon(_items[i].icon, size: 20),
            ),
          );
        }),
        FloatingActionButton(
          heroTag: 'main_pinwheel_toggle',
          backgroundColor: Colors.indigo,
          onPressed: _toggle,
          child: AnimatedRotation(
            turns: _isOpen ? 0.375 : 0.0,
            duration: const Duration(milliseconds: 200),
            child: const Icon(Icons.add, color: Colors.white, size: 28),
          ),
        ),
      ],
    );
  }
}

class _PinItem {
  final NoteType type;
  final IconData icon;
  final Color color;
  final String label;

  const _PinItem({required this.type, required this.icon, required this.color, required this.label});
}