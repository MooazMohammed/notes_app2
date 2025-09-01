import 'package:flutter/material.dart';

class ColorIem extends StatelessWidget {
  const ColorIem( {super.key, required this.isActive, required this.color});

  final bool isActive;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return isActive
        ?  CircleAvatar(
            backgroundColor: Colors.white,
            radius: 28,
            child: CircleAvatar(
              backgroundColor: color,
              radius: 25,
            ),
          )
        :  CircleAvatar(backgroundColor: color, radius: 24);
  }
}
