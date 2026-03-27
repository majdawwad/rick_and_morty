import 'package:flutter/material.dart';

/// Animated star [IconButton].
/// On tap it plays a quick scale-bounce animation, then fires [onTap].
///
/// Extracted from [CharacterCard] so both the character list and the
/// favorites page can reuse the exact same interaction and animation.
class FavoriteButton extends StatefulWidget {
  final bool isFavorite;
  final VoidCallback onTap;

  const FavoriteButton({
    super.key,
    required this.isFavorite,
    required this.onTap,
  });

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 180),
    );
    _scaleAnim = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 1.45)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.45, end: 1.0)
            .chain(CurveTween(curve: Curves.easeIn)),
        weight: 50,
      ),
    ]).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _handleTap() async {
    await _controller.forward(from: 0);
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    final activeColor = Theme.of(context).colorScheme.secondary;

    return ScaleTransition(
      scale: _scaleAnim,
      child: IconButton(
        icon: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          transitionBuilder: (child, animation) =>
              ScaleTransition(scale: animation, child: child),
          child: Icon(
            widget.isFavorite ? Icons.star_rounded : Icons.star_outline_rounded,
            key: ValueKey(widget.isFavorite),
            color: widget.isFavorite ? activeColor : Colors.grey,
            size: 26,
          ),
        ),
        onPressed: _handleTap,
        tooltip: widget.isFavorite ? 'Remove from favorites' : 'Add to favorites',
      ),
    );
  }
}
