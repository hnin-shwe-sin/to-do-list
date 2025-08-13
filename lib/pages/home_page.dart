import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:ninehr/components/new_task_box.dart';
import 'package:ninehr/components/todo_list_tile.dart';
import 'package:ninehr/data/database.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _myBox = Hive.box('myBox');
  ToDoDatabase db = ToDoDatabase();
  TextEditingController controller = TextEditingController();

  @override
  void initState() {
    // _myBox.delete('TODOLIST');
    if (_myBox.get('TODOLIST') == null) {
      db.loadInitialData();
      db.updateData();
    } else {
      db.loadData();
    }
    super.initState();
  }

  void checkTheBox(bool? value, int index) {
    setState(() {
      db.toDoList[index][1] = !db.toDoList[index][1];
    });
    db.updateData();
  }

  void addNewTask() {
    setState(() {
      db.toDoList.add([controller.text, false]);
      controller.clear();
    });
    db.updateData();
    Navigator.of(context).pop();
  }

  void createNewTask() {
    showDialog(
      context: context,
      builder: (context) {
        return NewTaskBox(
          controller: controller,
          onSave: addNewTask,
          onCancel: Navigator.of(context).pop,
        );
      },
    );
  }

  void deleteTheTask(index) {
    setState(() {
      db.toDoList.removeAt(index);
    });
    db.updateData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('To Do List'),
        elevation: 0,
        centerTitle: true,
      ),
      backgroundColor: Colors.grey[200],
      body:
          db.toDoList.isEmpty
              ? const Center(child: Text('No tasks yet'))
              : ListView.builder(
                itemCount: db.toDoList.length,
                itemBuilder: (context, index) {
                  return TodoListTile(
                    tileName: db.toDoList[index][0],
                    taskCompleted: db.toDoList[index][1],
                    onChanged: (value) {
                      checkTheBox(value, index);
                    },
                    deleteTask: (context) => deleteTheTask(index),
                  );
                },
              ),
      floatingActionButton: FloatingActionButton(
        onPressed: createNewTask,
        child: Icon(Icons.edit_note),
      ),
    );
  }
}
