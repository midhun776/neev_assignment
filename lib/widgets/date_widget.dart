import 'package:flutter/material.dart';
import 'package:neev_assignment/provider/jsonform_provider.dart';
import 'package:provider/provider.dart';

class DateWidget extends StatelessWidget {
  final Map question;

  const DateWidget({super.key, required this.question});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<JsonformProvider>();

    final field = question['component_data'][0];
    final uid = field['uid'];
    final value = provider.getValue(uid);

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(2000),
          lastDate: DateTime(2100),
        );

        if (picked != null) {
          context.read<JsonformProvider>().setDate(uid, picked);
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.green.shade50,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: value == null
                ? Colors.green.shade50
                : Colors.green.shade400,
            width: value == null ? 1 : 2,
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.calendar_month_outlined,
              color: Color.fromARGB(255, 0, 84, 3),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                value ?? field['hint'] ?? "Select date",
                style: TextStyle(
                  fontSize: 16,
                  color: value == null
                      ? Colors.black.withAlpha(150)
                      : Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}