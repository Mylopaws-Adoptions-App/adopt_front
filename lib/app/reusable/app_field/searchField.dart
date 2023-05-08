import 'package:flutter/material.dart';

import '../../app_theme/colors.dart';

class SearchField extends StatefulWidget {
  final String lableText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final void Function(String)? onChanged;
  final TextEditingController controller;

  const SearchField(
      {Key? key, required this.lableText, required this.controller, this.onChanged, this.prefixIcon, this.suffixIcon})
      : super(key: key);

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
        controller: widget.controller,
        onChanged: widget.onChanged,
        cursorColor: AppColors.purple,
        decoration: InputDecoration(
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.transparent),
              borderRadius: const BorderRadius.all(
                const Radius.circular(15.0),
              ),
            ),
            border: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.transparent),
              borderRadius: const BorderRadius.all(
                const Radius.circular(15.0),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.transparent),
              borderRadius: const BorderRadius.all(
                const Radius.circular(15.0),
              ),
            ),
            prefixIcon: widget.prefixIcon ?? null,
            suffixIcon: widget.suffixIcon,
            floatingLabelBehavior: FloatingLabelBehavior.never,
            fillColor: Color(0xffE6E6E6),
            filled: true,
            labelText: widget.lableText,
            labelStyle: TextStyle(fontSize: 13)));
  }
}
