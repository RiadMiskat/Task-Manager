import 'package:flutter/material.dart';

import '../widgets/task_card.dart';

class CancllledTaskListScreen extends StatefulWidget {
  const CancllledTaskListScreen({super.key});

  @override
  State<CancllledTaskListScreen> createState() => _CancllledTaskListScreenState();
}

class _CancllledTaskListScreenState extends State<CancllledTaskListScreen> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(

        itemCount: 10,
        itemBuilder: (context, index) {
          Text('this is about time ');
          return TaskCard(
            taskType: 'taskType.Cancelled',
          );

        });;;
  }
}
