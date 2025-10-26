import 'package:flutter/material.dart';

class TextfieldWidget extends StatelessWidget {
  final String title;
  final String desc;
  final Icon icon;
  final TextEditingController controller;

  const TextfieldWidget({
    super.key,
    required this.title,
    required this.desc,
    required this.icon,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color.fromARGB(255, 222, 220, 220),
        floatingLabelAlignment: FloatingLabelAlignment.start,
        labelText: title,
        labelStyle: Theme.of(
          context,
        ).textTheme.bodyMedium!.copyWith(color: Colors.black),
        hintText: desc,
        hintStyle: Theme.of(context).textTheme.bodyMedium,
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
        prefixIcon: icon,
      ),
    );
  }
}
