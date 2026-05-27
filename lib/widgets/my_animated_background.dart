import 'dart:async';

import 'package:flutter/material.dart';

class MyAnimatedBackground extends StatefulWidget {

  final Widget child;

  const MyAnimatedBackground({
    super.key,
    required this.child,
  });

  @override
  State<MyAnimatedBackground> createState() =>
      _MyAnimatedBackgroundState();
}

class _MyAnimatedBackgroundState
    extends State<MyAnimatedBackground> {

  bool changeColor = false;

  @override
  void initState() {
    super.initState();

    Timer.periodic(
      const Duration(seconds: 3),
          (timer) {

        setState(() {
          changeColor = !changeColor;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return AnimatedContainer(

      duration: const Duration(seconds: 3),

      width: double.infinity,
      height: double.infinity,

      decoration: BoxDecoration(

        gradient: LinearGradient(

          begin: Alignment.topLeft,
          end: Alignment.bottomRight,

          colors: changeColor
              ? [
            const Color(0xFFD3EDDF),
            const Color(0xFFEDE0D3),
            const Color(0xFFEBEDD3),
            const Color(0xFFE6D3ED),
          ]
              : [
            const Color(0xFFE6D3ED),
            const Color(0xFFEBEDD3),
            const Color(0xFFEBEDD3),
            const Color(0xFFD3EDDF),
          ],
        ),
      ),

      child: widget.child,
    );
  }
}