import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_flutter_task_app/model/task_model.dart';
import 'package:provider_flutter_task_app/providers/task_provider.dart';

class DialogProvider extends ChangeNotifier{
  String message="";

  TextEditingController titleC=TextEditingController();
  TextEditingController descrC=TextEditingController();

  
  
  DialogProvider({
    this.message="",
  });

  void addMessDialog(BuildContext context,String message){
    showDialog(
      context: context, 
      builder: (context) {
        return AlertDialog(
          title: Center(
            child: Text(
              message,
              style: TextStyle(
                fontWeight: FontWeight.w600
              ),
              ),
          ),
            actions: [
              TextButton(
                onPressed: (){
                  Navigator.pop(context);
                }, 
                child: Text('Close')
                ),
            ],
        );
      },
      );
  }


  void deleteDialog(BuildContext context, String message){
    showDialog(
      context: context, 
      builder: (context) {
        return AlertDialog(
          title: Center(
            child: Text(
              message,
              style: TextStyle(
                fontWeight: FontWeight.w600
              ),
              ),
          ),
            actions: [
              Center(
                child: TextButton(
                  onPressed: (){
                    Navigator.pop(context);
                  }, 
                  child: Text('Close')
                  ),
              ),
            ],
        );
      },
      );
  }


  void editMessDialog(BuildContext context){
    showDialog(
      context: context, 
      builder: (context) {
        return AlertDialog(
          title: Center(
            child: Text(
              message,
              style: TextStyle(
                fontWeight: FontWeight.w600
              ),
              ),
          ),
            actions: [
              TextButton(
                onPressed: (){
                  Navigator.pop(context);
                }, 
                child: Text('Close')
                ),
            ],
        );
      },
      );
  }

  void addDialog(BuildContext context){
    titleC.clear();
    descrC.clear();
    showDialog
    (context: context, 
    builder: (context) {
      return AlertDialog(
        title: Center(child: Text("Add Task")),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleC,
              decoration: InputDecoration(
                label: Text('Title'),
                border: OutlineInputBorder()),
            ),

            SizedBox(height: 20.0,),

            TextField(
              controller: descrC,
              decoration: InputDecoration(
                label: Text('Description'),
                border: OutlineInputBorder()),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: (){
              Navigator.pop(context);
            }, 
            child: Text('Close')
            ),

            TextButton(
            onPressed: (){
              if(titleC.text.isNotEmpty && descrC.text.isNotEmpty){
                String id=DateTime.now().toIso8601String();
                context.read<TaskProvider>().addTask(
                  id, 
                  titleC.text, 
                  descrC.text
                );
                Navigator.pop(context);
              }else{
                Navigator.pop(context);
                addMessDialog(context, 'Fill in all the Fields First');
              }

            }, 
            child: Text('Save')
            ),
        ],
      );
    },
  );
}


void editDialog(BuildContext context, int index, Task task){
  TextEditingController titleEditC=TextEditingController(text: task.title);
  TextEditingController descrEditC=TextEditingController(text: task.description);

    showDialog
    (context: context, 
    builder: (context) {
      return AlertDialog(
        title: Center(child: Text("Edit Task")),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleEditC,
              decoration: InputDecoration(
                label: Text('Title'),
                border: OutlineInputBorder()),
            ),

            SizedBox(
              height: 15.0,
            ),

            TextField(
              controller: descrEditC,
              decoration: InputDecoration(
                label: Text('Description'),
                border: OutlineInputBorder()),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: (){
              Navigator.pop(context);
            }, 
            child: Text('Close')
            ),

            TextButton(
            onPressed: (){
              if(titleEditC.text.isNotEmpty && descrEditC.text.isNotEmpty){
                context.read<TaskProvider>().editTask(
                index, 
                titleEditC.text, 
                descrEditC.text, 
                );
                Navigator.pop(context);
              }
            }, 
            child: Text('Update')
            ),
        ],
      );
    },
  );
 
}

  @override
  void dispose() {
    titleC.dispose();
    descrC.dispose();
    super.dispose();
  }

}