import 'package:flutter/material.dart';
import '../utils/text_style_theme.dart';

class CustomOutlineButton extends StatelessWidget {
  final VoidCallback onPress;
  final String title;
  const CustomOutlineButton({
    super.key,
    required this.onPress,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPress,
      child: Text(
        title,
        style: TextStyleTheme.textStyle18Medium,
      ),
    );
  }
}