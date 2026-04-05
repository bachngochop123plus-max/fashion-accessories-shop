import 'package:flutter/material.dart';

class KeyboardDismissOnTap extends StatelessWidget {
  const KeyboardDismissOnTap({
    super.key,
    required this.child,
    this.dismissOnDrag = false,
  });

  final Widget child;
  final bool dismissOnDrag;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      onPanDown: dismissOnDrag
          ? (_) => FocusManager.instance.primaryFocus?.unfocus()
          : null,
      child: child,
    );
  }
}
