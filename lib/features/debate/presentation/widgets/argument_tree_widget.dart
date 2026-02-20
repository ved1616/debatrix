import 'package:flutter/material.dart';
import '../../data/models/argument_model.dart';
import 'argument_tile.dart';

class ArgumentTreeWidget extends StatelessWidget {
  final List<ArgumentModel> arguments;
  final String? parentId;
  final double indent;

  const ArgumentTreeWidget({
    super.key,
    required this.arguments,
    this.parentId,
    this.indent = 0,
  });

  @override
  Widget build(BuildContext context) {
    final children = arguments
        .where((arg) => arg.parentId == parentId)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children.map((arg) {
        return Padding(
          padding: EdgeInsets.only(left: indent),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ArgumentTile(
                argument: arg,
                onReply: () {
                  // You can open reply dialog here
                },
              ),
              ArgumentTreeWidget(
                arguments: arguments,
                parentId: arg.id,
                indent: indent + 20,
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}