import 'package:flutter/material.dart';

class InButton extends StatelessWidget {
  final Icon? icon;
  final Widget? text;

  const InButton({super.key, this.icon, this.text});

  @override
  Widget build(BuildContext context) {
    return Center(child: text ?? icon);
  }
}
