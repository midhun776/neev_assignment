import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:neev_assignment/provider/jsonform_provider.dart';
import 'package:neev_assignment/views/sub_tab_view.dart';
import 'package:provider/provider.dart';

class JsonFormPage extends StatefulWidget {
  const JsonFormPage({super.key});

  @override
  State<JsonFormPage> createState() => _JsonFormPageState();
}

class _JsonFormPageState extends State<JsonFormPage> {
  List tabs = [];

  @override
  void initState() {
    super.initState();
    loadJson();
  }

  void loadJson() async {
    final data = jsonDecode(await rootBundle.loadString('assets/sample.json'));
    setState(() {
      tabs = data['sample_json'];
    });
  }

  @override
  Widget build(BuildContext context) {
    if (tabs.isEmpty) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: Center(
            child: const Text(
              "JSON Form Builder",
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: Color.fromARGB(255, 0, 84, 3),
              ),
            ),
          ),
          bottom: TabBar(
            isScrollable: true,
            tabs: tabs.map<Widget>((tab) {
              return Tab(text: tab['name']);
            }).toList(),
          ),
        ),
        body: TabBarView(
          children: tabs.map<Widget>((tab) {
            return SubTabView(tab: tab);
          }).toList(),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            context.read<JsonformProvider>().debugPrintAnswers();
          },
          child: const Icon(Icons.local_printshop_rounded, color: Color.fromARGB(255, 0, 84, 3),),
        ),
      ),
    );
  }
}
