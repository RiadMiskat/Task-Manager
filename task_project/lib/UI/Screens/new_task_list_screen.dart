import 'package:flutter/material.dart';
import 'package:task_project/UI/Screens/add_new_task_screen.dart';

import '../widgets/task_card.dart';
import '../widgets/task_count_summary_card.dart';

class NewTaskListScreen extends StatefulWidget {
  const NewTaskListScreen({super.key});

  @override
  State<NewTaskListScreen> createState() => _NewTaskListScreenState();
}

class _NewTaskListScreenState extends State<NewTaskListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [

            SizedBox(
              height: 100,
              child: Flexible(
                fit: FlexFit.tight,
                child: ListView.separated(
                  itemCount: 4,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return TaskCountSummaryCard(
                      title: 'Total Tasks',
                      count: 42,
                    );
                  },
                  separatorBuilder: (context, index) =>
                  const SizedBox(
                    width: 4,),),
              ),
            ),
            Expanded(child: ListView.builder(
                primary: false,
                shrinkWrap: true,
                itemCount: 10,
                itemBuilder: (context, index) {
                  return TaskCard(
                    taskType: 'taskType.tNew',
                  );
                }))

          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed:  _onTapAddNewTaskButton, child: Icon(Icons.add),),
    );
  }

  void _onTapAddNewTaskButton() {

       Navigator.pushNamed(context, AddNewTaskScreen.name);

  }
}

