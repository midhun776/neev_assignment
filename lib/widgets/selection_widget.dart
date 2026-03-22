import 'package:flutter/material.dart';
import 'package:neev_assignment/provider/jsonform_provider.dart';
import 'package:provider/provider.dart';

class SelectionWidget extends StatelessWidget {
  final Map question;

  const SelectionWidget({super.key, required this.question});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<JsonformProvider>();

    final options = question['component_data'];
    final uid = question['uid'];
    final isMultiple = question['multiple_selection'] == true;

    return Column(
      children: options.map<Widget>((option) {
        if (isMultiple) {
          final selectedList = provider.getValue(uid) ?? [];

          return Container(
            margin: const EdgeInsets.symmetric(vertical: 4),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: selectedList.contains(option['uid'])
                    ? Colors.green.shade400
                    : Colors.green.shade50,
                width: selectedList.contains(option['uid']) ? 2 : 1,
              ),
            ),
            child: CheckboxListTile(
              value: selectedList.contains(option['uid']),
              title: Text(option['name']),
              activeColor: Colors.green.shade600,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              onChanged: (_) {
                context
                    .read<JsonformProvider>()
                    .toggleMulti(uid, option['uid']);
              },
            ),
          );
        } else {
          final selected = provider.getValue(uid);

          return Container(
            margin: const EdgeInsets.symmetric(vertical: 4),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: selected == option['uid']
                    ? Colors.green.shade400
                    : const Color(0xFFE8F5E9),
                width: selected == option['uid'] ? 2 : 1,
              ),
            ),
            child: RadioListTile(
              value: option['uid'],
              groupValue: selected,
              title: Text(option['name']),
              activeColor: Colors.green.shade600,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              onChanged: (val) {
                context
                    .read<JsonformProvider>()
                    .setSingle(uid, val.toString());
              },
            ),
          );
        }
      }).toList(),
    );
  }
}