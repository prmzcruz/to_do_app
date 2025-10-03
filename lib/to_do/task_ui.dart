import 'package:flutter/material.dart';
import 'package:interview_project/to_do/db.dart';
import 'package:interview_project/to_do/utility/Taskcard.dart';

class TaskUi extends StatefulWidget {
  const TaskUi({super.key});

  @override
  State<TaskUi> createState() => _TaskUiState();
}

class _TaskUiState extends State<TaskUi> {
  TextEditingController controller = TextEditingController();
  TextEditingController contentController = TextEditingController();
  List<Map<String, dynamic>> _task = [];

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    final data = await DatabaseHelper.instance.getTasks();
    setState(() {
      _task = data;
    });
  }

  Future<void> _addTask() async {
    if (controller.text.isNotEmpty) {
      await DatabaseHelper.instance
          .inserTask(controller.text, contentController.text);
      controller.clear();
      _loadTasks();
    }
  }

  Future<void> _deleteTask(int id) async {
    await DatabaseHelper.instance.deleteTask(id);
    _loadTasks();
  }

  Future<void> _updateTask(int id, String title, String content) async {
    await DatabaseHelper.instance.updateTask(
      id,
      title,
      content,
    );
    _loadTasks();
  }

  void _showMyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Add Task"),
          content: SizedBox(
            height: 100,
            child: Column(
              children: [
                TextField(
                  controller: controller,
                  decoration: const InputDecoration(
                      border: InputBorder.none, hintText: "Enter Task Name"),
                ),
                TextField(
                  controller: contentController,
                  decoration: const InputDecoration(
                      border: InputBorder.none, hintText: "Enter Task"),
                ),
              ],
            ),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // close dialog
              },
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                _addTask();
                controller.clear();
                contentController.clear();
                Navigator.of(context).pop();
              },
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('To-Do List'),
      ),
      body: Column(
        children: [
          Expanded(
              child: _task.isEmpty
                  ? const Center(
                      child: Text('no data available'),
                    )
                  : GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2),
                      itemCount: _task.length,
                      itemBuilder: (BuildContext context, int index) {
                        final task = _task[index];
                        return Taskcard(
                          title: task['title'],
                          content: task['content'],
                          onTap: () {
                            final tilecontroller =
                                TextEditingController(text: task['title']);
                            final contentcontroller =
                                TextEditingController(text: task['content']);
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: TextField(
                                  controller: tilecontroller,
                                  decoration: const InputDecoration(
                                      border: InputBorder.none),
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                content: SizedBox(
                                  height: 120,
                                  child: Column(
                                    children: [
                                      TextField(
                                        controller: contentcontroller,
                                        decoration: const InputDecoration(
                                            border: InputBorder.none),

                                        // decoration: const InputDecoration(labelText: "Content"),
                                      ),
                                    ],
                                  ),
                                ),
                                actions: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      ElevatedButton(
                                        onPressed: () {
                                          _deleteTask(task['id']);
                                          Navigator.of(context).pop();
                                        },
                                        child: const Icon(Icons.delete),
                                      ),
                                      ElevatedButton(
                                        onPressed: () {
                                          _updateTask(
                                              task['id'],
                                              tilecontroller.text,
                                              contentcontroller.text);
                                          Navigator.of(context).pop();
                                        },
                                        child: const Icon(Icons.edit),
                                      ),
                                      ElevatedButton(
                                        onPressed: () =>
                                            Navigator.of(context).pop(),
                                        child: const Icon(Icons.close),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                    ))
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showMyDialog(context),
        child: Icon(Icons.add),
      ),
    );
  }
}
