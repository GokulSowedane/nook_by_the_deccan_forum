import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class YoutubeVideoPlayerViewPage extends StatefulWidget {
  final String videoUrl;

  const YoutubeVideoPlayerViewPage({super.key, required this.videoUrl});

  @override
  State<YoutubeVideoPlayerViewPage> createState() =>
      _YoutubeVideoPlayerViewPageState();
}

class _YoutubeVideoPlayerViewPageState
    extends State<YoutubeVideoPlayerViewPage> {
  String? videoId = '';
  bool isValidVideo = false;
  bool isLoading = true;
  bool hasError = false;
  String errorMessage = '';
  YoutubePlayerController? _controller;
  bool _playerError = false;
  bool _webViewCrashed = false;

  @override
  void initState() {
    super.initState();
    _extractVideoId();
  }

  void _extractVideoId() {
    try {
      videoId = YoutubePlayer.convertUrlToId(widget.videoUrl);
      isValidVideo = videoId != null && videoId!.isNotEmpty;

      if (isValidVideo) {
        _controller = YoutubePlayerController(
          initialVideoId: videoId!,
          flags: const YoutubePlayerFlags(
            enableCaption: true,
            hideControls: false,
            controlsVisibleAtStart: true,
            autoPlay: true, // Auto-play when opened
            mute: false,
            isLive: false,
          ),
        );
      }

      // Debug print to help troubleshoot
      print('YouTube URL: ${widget.videoUrl}');
      print('Extracted Video ID: $videoId');
      print('Is Valid Video: $isValidVideo');
    } catch (e) {
      developer.log('Error extracting YouTube video ID: $e');
      setState(() {
        isValidVideo = false;
        hasError = true;
        errorMessage = 'Error extracting video ID: $e';
        isLoading = false;
      });
    } finally {
      if (!hasError) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  void _handlePlayerError() {
    if (mounted) {
      setState(() {
        _playerError = true;
        hasError = true;
        errorMessage = 'Video unavailable or restricted';
      });
    }
  }

  void _handleWebViewCrash() {
    if (mounted) {
      setState(() {
        _webViewCrashed = true;
        hasError = true;
        errorMessage = 'Video player crashed. Please try again.';
      });
    }
  }

  void _retryPlayer() {
    setState(() {
      _playerError = false;
      _webViewCrashed = false;
      hasError = false;
      errorMessage = '';
      isLoading = true;
    });
    _extractVideoId();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'YouTube Video',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Center(
        child:
            isLoading
                ? const CircularProgressIndicator(color: Colors.white)
                : hasError || _playerError || _webViewCrashed
                ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 64,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Error Loading Video',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Text(
                        errorMessage,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _retryPlayer,
                      child: const Text('Retry'),
                    ),
                  ],
                )
                : !isValidVideo || _controller == null
                ? const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 64, color: Colors.white),
                    SizedBox(height: 16),
                    Text(
                      'Invalid YouTube URL',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Please check the URL and try again',
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                  ],
                )
                : Builder(
                  builder: (context) {
                    return _buildYouTubePlayer();
                  },
                ),
      ),
    );
  }

  Widget _buildYouTubePlayer() {
    try {
      return YoutubePlayer(
        controller: _controller!,
        showVideoProgressIndicator: true,
        progressIndicatorColor: Colors.red,
        progressColors: const ProgressBarColors(
          playedColor: Colors.red,
          handleColor: Colors.redAccent,
        ),
        onReady: () {
          developer.log('YouTube player is ready for video: $videoId');
        },
        onEnded: (YoutubeMetaData metaData) {
          developer.log('YouTube video ended: ${metaData.videoId}');
        },
      );
    } catch (e) {
      developer.log('Error creating YouTube player: $e');
      // Handle the specific type mismatch error
      if (e.toString().contains(
        "type 'int' is not a subtype of type 'String'",
      )) {
        _handlePlayerError();
      } else if (e.toString().contains("WebView") ||
          e.toString().contains("Renderer") ||
          e.toString().contains("crash")) {
        _handleWebViewCrash();
      }
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 64, color: Colors.white),
          const SizedBox(height: 16),
          Text(
            e.toString().contains(
                  "type 'int' is not a subtype of type 'String'",
                )
                ? 'Video unavailable or restricted'
                : e.toString().contains("WebView") ||
                    e.toString().contains("Renderer") ||
                    e.toString().contains("crash")
                ? 'Video player crashed'
                : 'Error Loading Video Player',
            style: const TextStyle(color: Colors.white, fontSize: 18),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              e.toString().contains(
                    "type 'int' is not a subtype of type 'String'",
                  )
                  ? 'This video may be private, deleted, or restricted in your region.'
                  : e.toString().contains("WebView") ||
                      e.toString().contains("Renderer") ||
                      e.toString().contains("crash")
                  ? 'The video player encountered an error. Please try again.'
                  : 'Unable to load the video player: ${e.toString()}',
              style: const TextStyle(color: Colors.grey, fontSize: 14),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: _retryPlayer, child: const Text('Retry')),
        ],
      );
    }
  }
}
