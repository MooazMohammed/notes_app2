import 'package:flutter/material.dart';
import 'package:notes_app2/constants.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.hint,
    required this.maxlines,
    this.onSaved, this.onChanged,
  });
  final String hint;
  final int maxlines;
  final void Function(String?)? onSaved;
  final void Function(String?)? onChanged;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),

      child: TextFormField(
        onSaved: onSaved,
        onChanged: onChanged,
        validator: (value) {
          if (value?.isEmpty ?? true) {
            return "This field is required";
          } else {
            return null;
          }
        },
        maxLines: maxlines,
        cursorColor: kPrimaryColor,
        decoration: InputDecoration(
          hint: Text(hint, style: const TextStyle(color: kPrimaryColor)),

          enabledBorder: textFieldBorder(),
          focusedBorder: textFieldBorder(color: kPrimaryColor),
        ),
      ),
    );
  }

  OutlineInputBorder textFieldBorder({color}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: color ?? Colors.white),
    );
  }
}
