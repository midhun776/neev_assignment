import 'package:flutter/material.dart';
import 'package:neev_assignment/widgets/question_widget.dart';

class SubTabView extends StatelessWidget {
  final Map tab;

  const SubTabView({required this.tab, super.key});

  @override
  Widget build(BuildContext context) {
    final subTabs = tab['generic_data'] as List;

    return DefaultTabController(
      length: subTabs.length,
      child: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
              ),
              padding: const EdgeInsets.all(4),
              child: TabBar(
                isScrollable: true,
                indicator: BoxDecoration(
                  color: const Color.fromARGB(255, 0, 84, 3),
                  borderRadius: BorderRadius.circular(9),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                labelColor: Colors.white,
                unselectedLabelColor: const Color(0xFF94A3B8),
                labelStyle: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.3,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
                tabAlignment: TabAlignment.start,
                tabs: subTabs.map<Widget>((e) {
                  return Tab(
                    height: 36,
                    text: e['generic_data_name'],
                  );
                }).toList(),
              ),
            ),
          ),
          Expanded(
            child: ColoredBox(
              color: const Color(0xFFF8FAFC),
              child: TabBarView(
                children: subTabs.map<Widget>((subTab) {
                  final questions = subTab['generic_data_subData'] as List;

                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                    itemCount: questions.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: QuestionWidget(question: questions[index]),
                      );
                    },
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}