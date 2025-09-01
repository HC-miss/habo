import 'package:flutter/material.dart';

class TextContainer extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final String label;

  const TextContainer({
    super.key,
    required this.controller,
    required this.hint,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        boxShadow: [
          BoxShadow(
            // color: Colors.black.withAlpha(33),
            color: const Color(0x21000000),
            blurRadius: 4,
            offset: Offset.fromDirection(1, 3),
          ),
        ],
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextField(
        controller: controller,
        autofocus:  true,
        maxLines: 1,
        maxLength: 120,
        // 文字垂直对齐
        textAlignVertical: TextAlignVertical.bottom,
        // 输入法首字母大写
        textCapitalization: TextCapitalization.sentences,
        decoration: InputDecoration(
          hintText: hint,
          labelText: label,
          border: InputBorder.none,
          hintStyle: TextStyle(
            color: Colors.grey.withAlpha(150),
          ),
          // 不显示字数统计
          counterText: '',
          contentPadding: const EdgeInsets.all(11),
        ),
      ),
    );
  }
}
