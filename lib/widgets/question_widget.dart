import 'package:flutter/material.dart';
import 'package:neev_assignment/widgets/date_widget.dart';
import 'package:neev_assignment/widgets/dropdown_widget.dart';
import 'package:neev_assignment/widgets/input_widget.dart';
import 'package:neev_assignment/widgets/selection_widget.dart';

class QuestionWidget extends StatelessWidget {
  final Map question;

  const QuestionWidget({required this.question});

  @override
  Widget build(BuildContext context) {
    final type = question['component_data'][0]['type'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          question['component_name'],
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 8),

        _buildField(type),

        const SizedBox(height: 5),
      ],
    );
  }

  Widget _buildField(String type) {
    switch (type) {
      case 'selection':
        return SelectionWidget(question: question);
      case 'input_single_line':
        return InputWidget(question: question);
      case 'input_multiline':
        return InputWidget(question: question, isMultiline: true);
      case 'date_picker':
        return DateWidget(question: question);
      case 'drop_down':
        return DropdownWidget(question: question);
      default:
        return const Text("Unsupported");
    }
  }
}