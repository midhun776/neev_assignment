import 'package:flutter/material.dart';
import 'package:neev_assignment/provider/jsonform_provider.dart';
import 'package:provider/provider.dart';

class DropdownWidget extends StatelessWidget {
  final Map question;

  const DropdownWidget({super.key, required this.question});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<JsonformProvider>();

    final field = question['component_data'][0];
    final uid = field['uid'];
    final value = provider.getValue(uid);

    final items = field['drop_down'];

    return DropdownButtonFormField<String>(
      initialValue: value,
      hint: Text(field['hint'] ?? "Select"),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.green.shade50,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: Colors.green.shade50,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: Colors.green.shade400,
            width: 2,
          ),
        ),
      ),
      items: (items as List).map<DropdownMenuItem<String>>((item) {
        return DropdownMenuItem<String>(
          value: item['uid'].toString(),
          child: Text(item['component_info']),
        );
      }).toList(),
      onChanged: (val) {
        if (val != null) {
          context.read<JsonformProvider>().setDropdown(uid, val);
        }
      },
    );
  }
}