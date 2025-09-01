import 'package:flutter/material.dart';
import 'package:notes_app2/widgets/custom_search_icon.dart';

class BuildAppBar extends StatelessWidget {
  const BuildAppBar({super.key, required this.icon, required this.leadingText, this.onPressed});
  final Icon icon;
  final String leadingText;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          leadingText,
          style: Theme.of(
            context,
          ).textTheme.headlineMedium!.copyWith(fontWeight: FontWeight.bold),
        ),
        const Spacer(),
        CustomIcon(icon: icon,onPressed: onPressed,),
      ],
    );
  }
}
