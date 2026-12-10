import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:remindocs_app/constants/app_colors.dart';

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
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryBlue,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: showArrow
              ? MainAxisAlignment.spaceBetween
              : MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            if (showArrow) const Icon(Icons.arrow_forward, size: 22),
          ],
        ),
      ),
    );
  }
}