import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CommonBackButton extends StatelessWidget {
  final Color? color;
  final Color? backgroundColor;
  final Function? onTap;

  const CommonBackButton({
    super.key,
    this.color,
    this.backgroundColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        if (onTap != null) {
          onTap!();
        } else {
          context.pop();
        }
      },
      icon: Icon(Icons.arrow_back),
    );
  }
}
