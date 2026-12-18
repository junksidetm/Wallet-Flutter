import 'package:flutter/material.dart';

/// Material 3 Expressive connected list container following the June / FOSS
/// segmented architecture: 28dp outer boundary corners, 8dp inner connected
/// corners, 2dp hairline item separation, and spring-like corner morphing on touch.
class ExpressiveConnectedList extends StatelessWidget {
  final List<Widget> children;
  final EdgeInsetsGeometry? margin;
  final Color? itemColor;
  final double outerRadius;
  final double innerRadius;
  final double gap;

  const ExpressiveConnectedList({
    super.key,
    required this.children,
    this.margin,
    this.itemColor,
    this.outerRadius = 28.0,
    this.innerRadius = 8.0,
    this.gap = 2.0,
  });

  @override
  Widget build(BuildContext context) {
    if (children.isEmpty) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final surfaceColor = itemColor ??
        (isDark
            ? colorScheme.surfaceContainer
            : colorScheme.surfaceContainerLow);

    final count = children.length;
    return Padding(
      padding: margin ?? EdgeInsets.zero,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(count, (index) {
          final isFirst = index == 0;
          final isLast = index == count - 1;
          return Padding(
            padding: EdgeInsets.only(bottom: isLast ? 0 : gap),
            child: _ExpressiveConnectedItem(
              surfaceColor: surfaceColor,
              naturalRadius: BorderRadius.only(
                topLeft: Radius.circular(isFirst ? outerRadius : innerRadius),
                topRight: Radius.circular(isFirst ? outerRadius : innerRadius),
                bottomLeft: Radius.circular(isLast ? outerRadius : innerRadius),
                bottomRight:
                    Radius.circular(isLast ? outerRadius : innerRadius),
              ),
              pressedRadius: BorderRadius.circular(outerRadius),
              child: children[index],
            ),
          );
        }),
      ),
    );
  }
}

class _ExpressiveConnectedItem extends StatefulWidget {
  final Color surfaceColor;
  final BorderRadius naturalRadius;
  final BorderRadius pressedRadius;
  final Widget child;

  const _ExpressiveConnectedItem({
    required this.surfaceColor,
    required this.naturalRadius,
    required this.pressedRadius,
    required this.child,
  });

  @override
  State<_ExpressiveConnectedItem> createState() =>
      _ExpressiveConnectedItemState();
}

class _ExpressiveConnectedItemState extends State<_ExpressiveConnectedItem> {
  bool _isPressed = false;

  void _setPressed(bool value) {
    if (_isPressed != value && mounted) {
      setState(() => _isPressed = value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final activeRadius =
        _isPressed ? widget.pressedRadius : widget.naturalRadius;
    return Listener(
      onPointerDown: (_) => _setPressed(true),
      onPointerUp: (_) => _setPressed(false),
      onPointerCancel: (_) => _setPressed(false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutBack,
        decoration: BoxDecoration(
          color: widget.surfaceColor,
          borderRadius: activeRadius,
        ),
        clipBehavior: Clip.antiAlias,
        child: Material(
          color: Colors.transparent,
          borderRadius: activeRadius,
          clipBehavior: Clip.antiAlias,
          child: widget.child,
        ),
      ),
    );
  }
}
