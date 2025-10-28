import 'package:flutter/material.dart';

import '../widgets/task_card.dart';


class NewTasklistScreen2 extends StatefulWidget {
  const NewTasklistScreen2({super.key});

  @override
  State<NewTasklistScreen2> createState() => _NewTasklistScreen2State();
}

class _NewTasklistScreen2State extends State<NewTasklistScreen2> {
  @override
  Widget build(BuildContext context) {

    return ListView.builder(

        itemCount: 10,
        itemBuilder: (context, index) {
          Text('this is about time ');
          return TaskCard(
            taskType: 'taskType.Completed',
          );

        });;
  }
}
