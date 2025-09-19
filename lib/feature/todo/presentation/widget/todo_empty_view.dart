import 'package:flutter/material.dart';

class TodoEmptyView extends StatelessWidget {
  final String message;

  const TodoEmptyView(this.message, {super.key});

  @override
  Widget build(BuildContext context) =>
      Center(child: Text(message, style: const TextStyle(fontSize: 16)));
}
