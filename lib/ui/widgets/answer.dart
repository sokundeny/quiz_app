import 'package:flutter/material.dart';

class AnswerTile extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const AnswerTile({
    super.key,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ElevatedButton(
        onPressed: onTap,
        child: Text(text),
      ),
    );
  }
}
