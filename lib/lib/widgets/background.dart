import 'package:flutter/material.dart';

class AppBackground extends StatelessWidget {
  final Widget child;

  const AppBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ColorFiltered(
          colorFilter: const ColorFilter.matrix([
            1, 0, 0, 0, 40,
            0, 1, 0, 0, 40,
            0, 0, 1, 0, 40,
            0, 0, 0, 1, 0,
          ]),
          child: Image.asset(
            'assets/images/iit_mandi_bg.jpeg',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
        ),
        child,
      ],
    );
  }
}