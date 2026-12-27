import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class MyButtonWidget extends StatelessWidget {
  const new({
    super.key,
    required this.text,
    required this.onPressed,
    this.showArrow = true,
  });

  final String text;
  final VoidCallback? onPressed;
  final bool showArrow;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: showArrow
              ? MainAxisAlignment.spaceBetween
              : MainAxisAlignment.center,
          children: [
            Text(text),
            if (showArrow) const Icon(Icons.arrow_forward, size: 22),
          ],
        ),
      ),
    );
  }
}