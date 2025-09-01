import 'package:flutter/material.dart';


class CustomIcon extends StatelessWidget {
   const CustomIcon({super.key, required this.icon, this.onPressed});
  final Icon icon;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      width: 45,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(child: IconButton(onPressed: onPressed, icon: icon)),
    );
  }
}
