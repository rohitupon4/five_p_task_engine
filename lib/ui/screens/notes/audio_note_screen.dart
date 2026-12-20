import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:record/record.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:path_provider/path_provider.dart';
import '../../../database/app_database.dart';
import '../../../state/task_repository.dart';

class AudioNoteScreen extends ConsumerStatefulWidget {
  final String title;
  const AudioNoteScreen({super.key, required this.title});

  @override
  ConsumerState<AudioNoteScreen> createState() => _AudioNoteScreenState();
}

class _AudioNoteScreenState extends ConsumerState<AudioNoteScreen> {
  late final AudioRecorder _audioRecorder;
  late final AudioPlayer _audioPlayer;
  bool _isRecording = false;
  bool _isPlaying = false;
  String? _recordedFilePath;
  int _recordDuration = 0;
  Timer? _timer;
  String? _currentNoteId;
  bool _isSaving = false;

  double _playbackSpeed = 1.0;
  final List<double> _liveAmplitudes = List.generate(24, (_) => 12.0);

  @override
  void initState() {
    super.initState();
    _audioRecorder = AudioRecorder();
    _audioPlayer = AudioPlayer();
    _audioPlayer.onPlayerStateChanged.listen((state) {
      if (mounted) setState(() => _isPlaying = state == PlayerState.playing);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _audioRecorder.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  Future<void> _startRecording() async {
    try {
      final hasPermission = await _audioRecorder.hasPermission();
      if (!hasPermission) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Microphone permission not granted')),
          );
        }
        return;
      }

      final dir = await getApplicationDocumentsDirectory();
      final path = '${dir.path}${Platform.pathSeparator}audio_${DateTime.now().millisecondsSinceEpoch}.wav';

      await _audioRecorder.start(
        const RecordConfig(encoder: AudioEncoder.wav),
        path: path,
      );

      setState(() {
        _isRecording = true;
        _recordDuration = 0;
        _recordedFilePath = null;
      });

      _timer?.cancel();
      _timer = Timer.periodic(const Duration(milliseconds: 150), (timer) {
        if (!mounted) return;
        setState(() {
          if (timer.tick % 6 == 0) _recordDuration++;
          _liveAmplitudes.removeAt(0);
          _liveAmplitudes.add(10.0 + math.Random().nextDouble() * 45.0);
        });
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error starting recording: $e'), backgroundColor: Colors.redAccent),
        );
      }
    }
  }

  Future<void> _stopRecording() async {
    _timer?.cancel();
    try {
      final path = await _audioRecorder.stop();
      setState(() {
        _isRecording = false;
        _recordedFilePath = path;
      });

      if (path != null && File(path).existsSync()) {
        await _autoSaveAudio(path);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error stopping recording: $e'), backgroundColor: Colors.redAccent),
        );
      }
    }
  }

  Future<void> _autoSaveAudio(String path) async {
    setState(() => _isSaving = true);
    final repo = ref.read(taskRepositoryProvider);
    final metadata = '${_recordDuration}s voice recording';

    try {
      if (_currentNoteId != null) {
        await repo.updateNote(
          id: _currentNoteId!,
          title: widget.title,
          payload: path,
          extraMetadata: metadata,
        );
      } else {
        final note = await repo.addNote(
          title: widget.title,
          type: NoteType.audio,
          payload: path,
          extraMetadata: metadata,
        );
        _currentNoteId = note.id;
      }

      if (mounted) {
        setState(() => _isSaving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Saved "${widget.title}" to Notes'),
            backgroundColor: Colors.teal,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isSaving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to save audio note: $e'), backgroundColor: Colors.redAccent),
        );
      }
    }
  }

  Future<void> _togglePlayback() async {
    if (_recordedFilePath == null) return;
    try {
      if (_isPlaying) {
        await _audioPlayer.pause();
      } else {
        await _audioPlayer.setPlaybackRate(_playbackSpeed);
        final uri = Uri.file(_recordedFilePath!).toString();
        await _audioPlayer.play(UrlSource(uri));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error playing audio: $e')),
        );
      }
    }
  }

  void _cyclePlaybackSpeed() {
    setState(() {
      if (_playbackSpeed == 1.0) {
        _playbackSpeed = 1.5;
      } else if (_playbackSpeed == 1.5) {
        _playbackSpeed = 2.0;
      } else if (_playbackSpeed == 2.0) {
        _playbackSpeed = 0.5;
      } else {
        _playbackSpeed = 1.0;
      }
    });
    _audioPlayer.setPlaybackRate(_playbackSpeed);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final minutes = (_recordDuration ~/ 60).toString().padLeft(2, '0');
    final seconds = (_recordDuration % 60).toString().padLeft(2, '0');

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        Navigator.pop(context, true);
      },
      child: Scaffold(
        backgroundColor: isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC),
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: isDark ? Colors.white : Colors.black87),
            onPressed: () => Navigator.pop(context, true),
          ),
          title: Text(
            widget.title,
            style: TextStyle(
              color: isDark ? Colors.white : Colors.black87,
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: Colors.transparent,
          elevation: 0,
          iconTheme: IconThemeData(color: isDark ? Colors.white : Colors.black87),
          actions: [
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
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$minutes:$seconds',
                style: TextStyle(
                  color: isDark ? Colors.white : Colors.black87,
                  fontSize: 54,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 4,
                ),
              ),
              const SizedBox(height: 24),
              // Waveform decibel bars
              SizedBox(
                height: 60,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: _liveAmplitudes.map((h) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 2.5),
                      width: 4,
                      height: _isRecording ? h : 8,
                      decoration: BoxDecoration(
                        color: _isRecording ? Colors.deepOrangeAccent : Colors.grey.shade400,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                _isRecording
                    ? 'Capturing Voice Stream...'
                    : (_recordedFilePath != null ? 'Recording Ready & Saved' : 'Tap mic to record'),
                style: TextStyle(color: isDark ? Colors.white54 : Colors.grey.shade600),
              ),
              const SizedBox(height: 48),
              GestureDetector(
                onTap: _isRecording ? _stopRecording : _startRecording,
                child: CircleAvatar(
                  radius: 46,
                  backgroundColor: _isRecording ? Colors.redAccent : Colors.deepOrange,
                  child: Icon(_isRecording ? Icons.stop : Icons.mic, size: 40, color: Colors.white),
                ),
              ),
              const SizedBox(height: 36),
              if (_recordedFilePath != null && !_isRecording) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      ),
                      onPressed: _togglePlayback,
                      icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
                      label: Text(_isPlaying ? 'Pause Playback' : 'Play Back Preview'),
                    ),
                    const SizedBox(width: 12),
                    OutlinedButton(
                      onPressed: _cyclePlaybackSpeed,
                      child: Text('${_playbackSpeed}x'),
                    ),
                  ],
                ),
              ]
            ],
          ),
        ),
      ),
    );
  }
}