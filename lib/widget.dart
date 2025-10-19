import 'package:flutter/material.dart';

class MainButton extends StatelessWidget {
  final String text; // nội dung nút
  final VoidCallback onPressed; // hành động khi nhấn
  final Color color; // màu nền (mặc định xanh)
  final Color textColor; // màu chữ (mặc định trắng)
  final double borderRadius; // độ bo góc

  const MainButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.color = Colors.blue,
    this.textColor = Colors.white,
    this.borderRadius = 15,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity, // chiếm toàn bộ chiều ngang
      height: 50,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          padding: const EdgeInsets.symmetric(vertical: 12),
          elevation: 3, // độ nổi nhẹ
        ),
        child: Text(
          text,
          style: TextStyle(
            color: textColor,
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}
