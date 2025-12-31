import 'package:flutter/material.dart';

class ShimmerNetworkImage extends StatefulWidget {
  final String? imageUrl;
  final double height;
  final double width;
  final BoxFit fit;

  const ShimmerNetworkImage({
    super.key,
    required this.imageUrl,
    this.height = 200,
    this.width = double.infinity,
    this.fit = BoxFit.cover,
  });

  @override
  State<ShimmerNetworkImage> createState() => _ShimmerNetworkImageState();
}

class _ShimmerNetworkImageState extends State<ShimmerNetworkImage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _hasError = false;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildShimmer() {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.grey.shade300,
                Colors.grey.shade100,
                Colors.grey.shade300
              ],
              stops: const [0.1, 0.5, 0.9],
              begin: Alignment(-1 - 0.5 + _controller.value * 2, 0),
              end: const Alignment(1.0, 0),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_hasError) {
      return Container(
        width: widget.width,
        height: widget.height,
        color: Colors.grey.shade200,
        child: const Center(
          child: Icon(Icons.broken_image, size: 50, color: Colors.grey),
        ),
      );
    }

    return SizedBox(
      height: widget.height,
      width: widget.width,
      child: Stack(
        children: [
          _buildShimmer(),
          Image.network(
            widget.imageUrl ?? '',
            width: widget.width,
            height: widget.height,
            fit: widget.fit,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) {
                // Image loaded
                _isLoading = false;
                return child;
              }
              return const SizedBox(); // keep shimmer visible
            },
            errorBuilder: (context, error, stackTrace) {
              _hasError = true;
              return const SizedBox(); // show error container next build
            },
          ),
        ],
      ),
    );
  }
}
