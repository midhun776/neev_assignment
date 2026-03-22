import 'package:flutter/material.dart';

class JsonformProvider extends ChangeNotifier {
  final Map<String, dynamic> _answers = {};

  Map<String, dynamic> get answers => _answers;

  // to print the answers on floating button
  void debugPrintAnswers() {
    final buffer = StringBuffer();

    buffer.writeln("---- Form Answers ----");

    _answers.forEach((key, value) {
      buffer.writeln("$key : $value");
    });

    buffer.writeln("----------------------");

    debugPrint(buffer.toString());
  }

  void setSingle(String uid, String value) {
    _answers[uid] = value;
    notifyListeners();
  }

  void toggleMulti(String uid, String value) {
    _answers[uid] ??= [];
    List list = _answers[uid];

    if (list.contains(value)) {
      list.remove(value);
    } else {
      list.add(value);
    }

    notifyListeners();
  }

  void setText(String uid, String value) {
    _answers[uid] = value;
    notifyListeners();
  }

  void setDropdown(String uid, String value) {
    _answers[uid] = value;
    notifyListeners();
  }

  void setDate(String uid, DateTime value) {
    final formattedDate =
        "${value.day.toString().padLeft(2, '0')}-${value.month.toString().padLeft(2, '0')}-${value.year}";
    _answers[uid] = formattedDate;
    notifyListeners();
  }

  dynamic getValue(String uid) => _answers[uid];
}
