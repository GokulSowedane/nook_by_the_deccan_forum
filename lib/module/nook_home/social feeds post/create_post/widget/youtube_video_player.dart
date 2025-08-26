import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/social%20feeds%20post/create_post/widget/youtube_video_player_view_page.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class YouTubeVideoPlayer extends StatefulWidget {
  final String videoUrl;

  const YouTubeVideoPlayer({super.key, required this.videoUrl});

  @override
  State<YouTubeVideoPlayer> createState() => _YouTubeVideoPlayerState();
}

class _YouTubeVideoPlayerState extends State<YouTubeVideoPlayer> {
  String? videoId = '';
  bool isValidVideo = false;
  bool isLoading = true;
  bool hasError = false;
  String errorMessage = '';
  bool _playerError = false;
  bool _webViewCrashed = false;
  YoutubePlayerController? _controller;
  bool _shouldCreatePlayer = false;

  @override
  void initState() {
    super.initState();
    _extractVideoId();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void _extractVideoId() {
    try {
      videoId = YoutubePlayer.convertUrlToId(widget.videoUrl);
      isValidVideo = videoId != null && videoId!.isNotEmpty;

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
      _shouldCreatePlayer = false;
    });
    _extractVideoId();
  }

  void _onTapToPlay() {
    setState(() {
      _shouldCreatePlayer = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Container(
        height: 200,
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    if (!isValidVideo ||
        videoId == null ||
        videoId!.isEmpty ||
        hasError ||
        _playerError ||
        _webViewCrashed) {
      // Show placeholder when video is invalid or has error
      return Container(
        height: 200,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                hasError ? Icons.error_outline : Icons.video_library,
                size: 40,
                color: Colors.grey,
              ),
              const SizedBox(height: 8),
              Text(
                hasError ? 'Error Loading Video' : 'Invalid YouTube URL',
                style: const TextStyle(color: Colors.grey),
              ),
              if (hasError && errorMessage.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    errorMessage,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              if (_webViewCrashed || _playerError)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: TextButton(
                    onPressed: _retryPlayer,
                    child: const Text(
                      'Retry',
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    }

    // If player should not be created yet, show a placeholder with tap to play
    if (!_shouldCreatePlayer) {
      return InkWell(
        onTap: _onTapToPlay,
        child: Container(
          height: 200,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.play_circle_outline,
                  size: 50,
                  color: Colors.grey,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Tap to play video',
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
                const SizedBox(height: 4),
                Text(
                  'YouTube Video',
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (context) =>
                    YoutubeVideoPlayerViewPage(videoUrl: widget.videoUrl),
          ),
        );
      },
      child: Container(
        height: 200,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
        child: Builder(
          builder: (context) {
            return _buildYouTubePlayer();
          },
        ),
      ),
    );
  }

  Widget _buildYouTubePlayer() {
    // Use a try-catch wrapper to handle errors at the widget level
    try {
      // Create controller only when needed and shouldCreatePlayer is true
      if (_controller == null && _shouldCreatePlayer) {
        _controller = YoutubePlayerController(
          initialVideoId: videoId!,
          flags: const YoutubePlayerFlags(
            enableCaption: false,
            hideThumbnail: false,
            showLiveFullscreenButton: false,
            hideControls: true,
            controlsVisibleAtStart: false,
            autoPlay: false,
            mute: true,
            isLive: false,
          ),
        );
      }

      if (_controller == null) {
        return Container(
          height: 200,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Center(child: CircularProgressIndicator()),
        );
      }

      return YoutubePlayer(
        controller: _controller!,
        showVideoProgressIndicator: false,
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
      return _buildErrorWidget(e);
    }
  }

  Widget _buildErrorWidget(dynamic error) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 40, color: Colors.grey),
            const SizedBox(height: 8),
            const Text(
              'Error Loading Video',
              style: TextStyle(color: Colors.grey),
            ),
            if (error.toString().contains(
              "type 'int' is not a subtype of type 'String'",
            ))
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Video unavailable or restricted',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ),
            if (error.toString().contains("WebView") ||
                error.toString().contains("Renderer") ||
                error.toString().contains("crash"))
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Player crashed. Tap to retry.',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: _retryPlayer,
              child: const Text('Retry', style: TextStyle(color: Colors.blue)),
            ),
          ],
        ),
      ),
    );
  }
}
