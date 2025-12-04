import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../models/component_model.dart';

class VideoWidget extends StatefulWidget {
  final VideoModel model;

  const VideoWidget({super.key, required this.model});

  @override
  State<VideoWidget> createState() => _VideoWidgetState();
}

class _VideoWidgetState extends State<VideoWidget> {
  late VideoPlayerController _controller;
  bool _isReady = false;
  bool _hasError = false;
  bool _showControls = true;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.model.url));
    try {
      await _controller.initialize();
      _controller.setLooping(widget.model.loop);
      if (widget.model.autoPlay) _controller.play();
      if (mounted) setState(() => _isReady = true);
    } catch (_) {
      if (mounted) setState(() => _hasError = true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    setState(() {
      _controller.value.isPlaying ? _controller.pause() : _controller.play();
    });
  }

  @override
  Widget build(BuildContext context) {
    final height = widget.model.height ?? 200;
    if (_hasError) return _buildError(height);
    if (!_isReady) return _buildLoading(height);

    return GestureDetector(
      onTap: () => setState(() => _showControls = !_showControls),
      child: Container(
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            alignment: Alignment.center,
            children: [
              _buildPlayer(height),
              _buildControlsOverlay(),
              _buildProgressBar(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlayer(double height) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: FittedBox(
        fit: BoxFit.cover,
        child: SizedBox(
          width: _controller.value.size.width,
          height: _controller.value.size.height,
          child: VideoPlayer(_controller),
        ),
      ),
    );
  }

  Widget _buildControlsOverlay() {
    return AnimatedOpacity(
      opacity: _showControls ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 300),
      child: Container(
        decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.3)),
        child: Center(
          child: IconButton(
            onPressed: _togglePlayPause,
            icon: Icon(
              _controller.value.isPlaying
                  ? Icons.pause_circle_filled
                  : Icons.play_circle_filled,
              size: 64,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProgressBar() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: VideoProgressIndicator(
        _controller,
        allowScrubbing: true,
        colors: VideoProgressColors(
          playedColor: Colors.deepPurple,
          bufferedColor: Colors.deepPurple.withValues(alpha: 0.3),
          backgroundColor: Colors.white.withValues(alpha: 0.3),
        ),
      ),
    );
  }

  Widget _buildLoading(double height) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(color: Colors.deepPurple, strokeWidth: 2),
          SizedBox(height: 12),
          Text(
            'Loading video...',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildError(double height) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.grey.shade800, Colors.grey.shade900],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.videocam_off_outlined, size: 48, color: Colors.white54),
          SizedBox(height: 12),
          Text('Video Unavailable', style: TextStyle(color: Colors.white70, fontSize: 14)),
          SizedBox(height: 4),
          Text('Tap to retry', style: TextStyle(color: Colors.white38, fontSize: 12)),
        ],
      ),
    );
  }
}
