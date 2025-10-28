import 'package:flutter/material.dart';

enum TaskType {
  tNew,
  Progress,
  Completed,
  Cancelled
}

class TaskCard extends StatelessWidget {
  const TaskCard({
    super.key, required this.taskType,
  });

  final String taskType;

  @override
  Widget build(BuildContext context) {
    return Card(

      elevation: 0,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text('Title will be here', style: Theme.of(context).textTheme.titleMedium),
            Text('Description will be here', style: TextStyle(  color: Colors.black45,),

            ),
            Text('Date'),
            const SizedBox(height: 8,),

            Row(
              children: [
                Chip(label: Text(_getTaskTypeName(), style: TextStyle(color: Colors.white),),
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  backgroundColor: _getTaskChipColor(),

                  shape:  RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)
                  ),),
                Spacer(),
                IconButton(onPressed: (){}, icon: Icon(Icons.delete, color: Colors.green,)),
                IconButton(onPressed: (){}, icon: Icon(Icons.edit, color: Colors.green,)),
              ],
            )

          ],
        ),
      ),
    );
  }
  Color _getTaskChipColor(){
    switch (taskType) {
      case 'taskType.tNew':
        return Colors.green;
      case 'taskType.Progress':
        return Colors.purple;
      case 'taskType.Completed':
        return Colors.blue;
      case 'taskType.Cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _getTaskTypeName(){
    switch (taskType) {
      case 'taskType.tNew':
        return 'New';
      case 'taskType.Progress':
        return 'In Progress';
      case 'taskType.Completed':
        return 'Completed';
      case 'taskType.Cancelled':
        return 'Cancelled';
      default:
        return 'Unknown';
    }
  }



}
