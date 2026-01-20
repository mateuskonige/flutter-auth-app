import 'package:flutter/material.dart';

class SquareTile extends StatelessWidget {
  final String imageName;
  final Function()? onTap;

  const SquareTile({super.key, required this.imageName, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        padding: EdgeInsets.all(20),
        child: Image.asset(imageName, height: 32),
      ),
    );
  }
}
