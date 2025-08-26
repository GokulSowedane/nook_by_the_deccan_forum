import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

class AudioRecordPage extends StatefulWidget {
  const AudioRecordPage({super.key});

  @override
  State<AudioRecordPage> createState() => _AudioRecordPageState();
}

class _AudioRecordPageState extends State<AudioRecordPage> {
  final AudioRecorder _recorder = AudioRecorder();
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isRecording = false;
  bool _isRecorded = false;
  String? _recordedFilePath;
  Duration _recordDuration = Duration.zero;
  Duration _playbackPosition = Duration.zero;
  Duration _playbackDuration = Duration.zero;
  bool _isPlaying = false;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    _recorder.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  Future<void> _startRecording() async {
    final hasPermission = await _recorder.hasPermission();
    if (!hasPermission) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Microphone permission denied.')),
      );
      return;
    }
    final dir = await getTemporaryDirectory();
    final filePath =
        '${dir.path}/audio_${DateTime.now().millisecondsSinceEpoch}.m4a';
    await _recorder.start(
      RecordConfig(
        encoder: AudioEncoder.aacLc,
        bitRate: 128000,
        sampleRate: 44100,
      ),
      path: filePath,
    );
    setState(() {
      _isRecording = true;
      _isRecorded = false;
      _recordedFilePath = filePath;
      _recordDuration = Duration.zero;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _recordDuration = Duration(seconds: timer.tick);
      });
      // Auto-stop recording after 1 minute (60 seconds)
      if (timer.tick >= 60) {
        _stopRecording();
      }
    });
  }

  Future<void> _stopRecording() async {
    final path = await _recorder.stop();
    _timer?.cancel();
    setState(() {
      _isRecording = false;
      _isRecorded = true;
      _recordedFilePath = path;
    });
    if (path != null) {
      await _audioPlayer.setFilePath(path);
      setState(() {
        _playbackDuration = _audioPlayer.duration ?? Duration.zero;
      });
      _audioPlayer.positionStream.listen((pos) {
        setState(() {
          _playbackPosition = pos;
        });
      });
      _audioPlayer.playerStateStream.listen((state) {
        setState(() {
          _isPlaying = state.playing;
        });
      });
    }
  }

  Future<void> _play() async {
    if (_recordedFilePath != null) {
      await _audioPlayer.play();
    }
  }

  Future<void> _pause() async {
    await _audioPlayer.pause();
  }

  Future<void> _deleteRecording() async {
    if (_recordedFilePath != null) {
      final file = File(_recordedFilePath!);
      if (await file.exists()) {
        await file.delete();
      }
    }
    setState(() {
      _isRecorded = false;
      _recordedFilePath = null;
      _playbackPosition = Duration.zero;
      _playbackDuration = Duration.zero;
    });
  }

  String _formatDuration(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(d.inMinutes.remainder(60));
    final seconds = twoDigits(d.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Record audio'), elevation: 0),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (_isRecording) ...[
                const Icon(Icons.mic, size: 64, color: Colors.redAccent),
                const SizedBox(height: 16),
                Text(
                  'Recording... ${_formatDuration(_recordDuration)}',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: Colors.redAccent,
                  ),
                ),
                const SizedBox(height: 32),
                ElevatedButton.icon(
                  icon: const Icon(Icons.stop),
                  label: const Text('Stop'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(180, 48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  onPressed: _stopRecording,
                ),
              ] else if (_isRecorded && _recordedFilePath != null) ...[
                const Icon(
                  Icons.play_circle_fill,
                  size: 64,
                  color: Colors.green,
                ),
                const SizedBox(height: 16),
                Text(
                  'Your Recording',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: Colors.green,
                  ),
                ),
                const SizedBox(height: 8),
                Slider(
                  value:
                      _playbackPosition.inMilliseconds
                          .clamp(0, _playbackDuration.inMilliseconds)
                          .toDouble(),
                  min: 0,
                  max:
                      _playbackDuration.inMilliseconds.toDouble() > 0
                          ? _playbackDuration.inMilliseconds.toDouble()
                          : 1,
                  onChanged: (value) async {
                    await _audioPlayer.seek(
                      Duration(milliseconds: value.toInt()),
                    );
                  },
                  activeColor: theme.colorScheme.primary,
                  inactiveColor: theme.colorScheme.primary.withOpacity(0.2),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(_formatDuration(_playbackPosition)),
                    Text(_formatDuration(_playbackDuration)),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: Icon(
                        _isPlaying ? Icons.pause : Icons.play_arrow,
                        size: 36,
                      ),
                      color: theme.colorScheme.primary,
                      onPressed: _isPlaying ? _pause : _play,
                    ),
                    const SizedBox(width: 32),
                    IconButton(
                      icon: const Icon(Icons.delete, size: 32),
                      color: Colors.redAccent,
                      onPressed: _deleteRecording,
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  icon: const Icon(Icons.replay),
                  label: const Text('Retake'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.secondary,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(180, 48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  onPressed: () async {
                    await _deleteRecording();
                    _startRecording();
                  },
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  icon: const Icon(Icons.check_circle),
                  label: const Text('Save'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(180, 48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  onPressed: () {
                    // TODO: Save/upload the recording and pop
                    Navigator.of(context).pop(_recordedFilePath);
                  },
                ),
              ] else ...[
                const Icon(Icons.mic_none, size: 64, color: Colors.blueGrey),
                const SizedBox(height: 16),
                Text(
                  'Tap to start recording',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: Colors.blueGrey,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'You can record about yourself in 1 minute',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.blueGrey,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                ElevatedButton.icon(
                  icon: const Icon(Icons.mic),
                  label: const Text('Start Recording'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorConstant.nookBlue,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(180, 48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  onPressed: _startRecording,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
