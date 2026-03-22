import 'package:flutter/material.dart';
import 'package:neev_assignment/provider/jsonform_provider.dart';
import 'package:provider/provider.dart';

class InputWidget extends StatelessWidget {
  final Map question;
  final bool isMultiline;

  const InputWidget({
    super.key,
    required this.question,
    this.isMultiline = false,
  });

  @override
  Widget build(BuildContext context) {
    final field = question['component_data'][0];
    final uid = field['uid'];

    return TextField(
          maxLines: isMultiline ? 4 : 1,
          onChanged: (val) {
            context.read<JsonformProvider>().setText(uid, val);
          },
          decoration: InputDecoration(
            hintText: field['hint'] ?? '',
            filled: true,
            fillColor: Colors.green.shade50,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: Colors.green.shade50,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: Colors.green.shade400,
                width: 2,
              ),
            ),
          ),
        );
  }
}