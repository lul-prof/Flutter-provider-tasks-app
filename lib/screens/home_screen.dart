import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_flutter_task_app/providers/dialog_provider.dart';
import 'package:provider_flutter_task_app/providers/task_provider.dart';
import 'package:provider_flutter_task_app/widgets/task_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tasks App'),
        titleTextStyle: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 33.0,
          letterSpacing: 5.0,
        ),
        centerTitle: true,
      ),
      body: Consumer<TaskProvider>(
        builder: (context, taskProvider, child) {
          final tasks = taskProvider.tasks;
          if (tasks.isNotEmpty) {
            return TaskWidget();
          } else {
            return SizedBox.expand(
              child: Card(
                color: Colors.grey[400],
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.file_upload, size: 50.0),
                    Text(
                      'No tasks yet',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 27.0,
                        letterSpacing: 4.0,
                      ),
                    ),

                    Text(
                      'Press + to add Task',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 27.0,
                        letterSpacing: 4.0,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        child: Icon(Icons.add, color: Colors.white),
        onPressed: () {
          context.read<DialogProvider>().addDialog(context);
        },
      ),
    );
  }
}
