import 'package:flutter/material.dart';
import 'package:provider_flutter_task_app/model/task_model.dart';

class TaskProvider extends ChangeNotifier{

  List<Task> tasks=[];

  TaskProvider({
    List<Task>? tasks,
  }): tasks=tasks ?? [];

  void addTask(String id,String title, String description){
    tasks.add(Task(
      id: id, 
      title: title, 
      description: description
      ));
      notifyListeners();
  }

  void deleteTask(int index){
    tasks.removeAt(index);
    notifyListeners();
  }

  void editTask(int index,String title, String description){
    if(index>=0 && index<tasks.length){
      tasks[index].title=title;
      tasks[index].description=description;
      notifyListeners();
    }  
  }

  void toggleStatus(int index){
    if(index>=0 && index<tasks.length){
      tasks[index].isComplete=tasks[index].isComplete == false ? true : false;
      notifyListeners();
    }
  }

  void showTasks(){
    tasks.length;
    notifyListeners();
  }

}