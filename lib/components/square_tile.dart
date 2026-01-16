import 'package:flutter/material.dart';

class SquareTile extends StatelessWidget {
  final String imageName;
  const SquareTile({super.key, required this.imageName});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      padding: EdgeInsets.all(20),
      child: Image.asset(imageName, height: 32),
    );
  }
}
