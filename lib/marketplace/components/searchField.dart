import 'package:flutter/material.dart';

class SearchField extends StatefulWidget {
  final String lableText;

  final TextEditingController controller;

  const SearchField(
      {Key? key, required this.lableText, required this.controller})
      : super(key: key);

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
        controller: widget.controller,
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
            prefixIcon: Icon(
              Icons.search,
              color: Colors.black,
            ),
            floatingLabelBehavior: FloatingLabelBehavior.never,
            fillColor: Color(0xffE6E6E6),
            filled: true,
            labelText: widget.lableText,
            labelStyle: TextStyle(fontSize: 13)));
  }
}
