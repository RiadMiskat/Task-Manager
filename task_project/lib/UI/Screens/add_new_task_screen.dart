import 'package:flutter/material.dart';
import 'package:task_project/UI/widgets/tm_app_bar.dart';

class AddNewTaskScreen extends StatefulWidget {
  const AddNewTaskScreen({super.key});
  static const String name = '/addNewTaskScreen';

  @override
  State<AddNewTaskScreen> createState() => _AddNewTaskScreenState();
}

class _AddNewTaskScreenState extends State<AddNewTaskScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: TMAppBar(

      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formkey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              const SizedBox(height: 40),
              Text('Add New Task ', style: Theme
                  .of(context)
                  .textTheme
                  .headlineLarge,),
              const SizedBox(height: 16),
              TextFormField(
                controller: _titleController,
                validator: (String? value) {
                  if (value
                      ?.trim()
                      .isEmpty ?? true) {
                    return 'Enter your title';
                  }
                  return null;
                },
                decoration: InputDecoration(
                    hintText: 'Task Title'
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _descriptionController,

                validator: (String? value) {
                  if (value
                      ?.trim()
                      .isEmpty ?? true) {
                    return 'Enter your description';
                  }
                  return null;
                },
                decoration: InputDecoration(
                    hintText: 'Description'
                ),
              ),
              const SizedBox(height: 8),
              ElevatedButton(onPressed: _onTapSubmitButton,
                  child: Icon(
                    Icons.arrow_circle_right_outlined, color: Colors.white,))
            ],
          ),
        ),
      ),
    );
  }

  void _onTapSubmitButton() {
    if (_formkey.currentState!.validate()) {
      //todo add new task
    }
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
}
