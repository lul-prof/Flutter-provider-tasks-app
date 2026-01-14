import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_flutter_task_app/providers/dialog_provider.dart';
import 'package:provider_flutter_task_app/providers/task_provider.dart';

class TaskWidget extends StatelessWidget {
  const TaskWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskProvider>(
      builder: (context, taskProvider, child) {
      return LayoutBuilder(builder: (context, constraints) {

        return ListView.builder(
          padding: EdgeInsets.all(8.0),
          clipBehavior: Clip.antiAlias,
          itemCount: taskProvider.tasks.length,
          itemBuilder: (context, index) {
          final task=taskProvider.tasks[index];
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListTile(
              tileColor: Colors.grey[500],
              contentPadding: EdgeInsets.all(5.0),
              
              horizontalTitleGap: 5.0,
              enableFeedback: true,
              onTap: () {
                
              },
              title: Text(task.title,
              style: TextStyle(
                decoration: task.isComplete ? TextDecoration.lineThrough : TextDecoration.none
              ),
              ),
              subtitle: Text(task.description),
              leading: Checkbox(
                value: task.isComplete, 
                onChanged: (value) {
                  context.read<TaskProvider>().toggleStatus(index);
                },
                ),
              trailing: FittedBox(
                child: Column(
                  children: [
                    Text(task.id),
                    SingleChildScrollView(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: (){
                              context.read<DialogProvider>().editDialog(context, index, task);
                            },
                            icon: Icon( Icons.edit,
                          color: Colors.white,
                          )),
                          SizedBox(width: 10.0,),
                          IconButton(
                            onPressed: (){
                              context.read<TaskProvider>().deleteTask(index);
                              context.read<DialogProvider>().deleteDialog(context, 'Deleted Successfully');
                            },
                            icon:  Icon(Icons.delete,
                          color: Colors.red,
                          ))
                        ],
                      ),
                    ),
                  ],
                ),
              ),  
            ),
          );
        },);
      },);
      },
    );
  }
  
}