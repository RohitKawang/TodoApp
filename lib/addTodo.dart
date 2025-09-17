import 'package:flutter/material.dart';
import 'addInfo.dart';

class AddTodo extends StatefulWidget {
  @override
  State<AddTodo> createState() => _AddTodoState();
}

class _AddTodoState extends State<AddTodo> {
  // One list of maps instead of two separate lists
  List<Map<String, String>> tasks = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff258f8c),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Center(
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.all(20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'ADD YOUR TASKS: ',
                        style: TextStyle(
                          fontSize: 22,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                              offset: Offset(1, 1),
                              blurRadius: 3,
                              color: Colors.black54,
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) {
                                return AddInfo(addItem);
                              },
                            ),
                          );
                        },
                        icon: Icon(Icons.add),
                      ),
                    ],
                  ),
                ),

                // List of todo cards
                for (int i = 0; i < tasks.length; i++) ...{
                  TodoCard(
                    title: tasks[i]["title"]!,
                    desc: tasks[i]["desc"]!,
                    onDelete: () => deleteItem(i),
                  ),
                },
              ],
            ),
          ),
        ),
      ),
    );
  }

  addItem(String title, String desc) {
    setState(() {
      tasks.add({"title": title, "desc": desc});
    });
  }

  deleteItem(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }
}

class TodoCard extends StatelessWidget {
  final String title;
  final String desc;
  final VoidCallback onDelete;

  TodoCard({required this.title, required this.desc, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Color(0xFFB2F3DF),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontSize: 20)),
              Text(desc),
            ],
          ),
          IconButton(
            onPressed: onDelete,
            icon: Icon(Icons.delete, color: Colors.red),
          ),
        ],
      ),
    );
  }
}
