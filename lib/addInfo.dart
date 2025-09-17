// ignore: file_names
import 'package:flutter/material.dart';

class AddInfo extends StatelessWidget {
  var titleController = TextEditingController();
  var descController = TextEditingController();

  Function onSubmit;
  AddInfo(this.onSubmit);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff258f8c),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 10),
                Container(
                  margin: EdgeInsets.all(20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(
                        'Add your new task',
                        style: TextStyle(fontSize: 30, color: Colors.white),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 12),
                Container(
                  margin: EdgeInsets.all(10),
                  child: Column(
                    children: [
                      TextField(
                        controller: titleController,
                        decoration: InputDecoration(
                          labelText: "Add Title",
                          labelStyle: TextStyle(color: Colors.white),
                          border: UnderlineInputBorder(),
                        ),
                      ),
                      SizedBox(height: 10),
                      TextField(
                        controller: descController,
                        decoration: InputDecoration(
                          labelText: "Add Details",
                          labelStyle: TextStyle(color: Colors.white),
                          border: UnderlineInputBorder(),
                        ),
                      ),
                      SizedBox(height: 15),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                          onSubmit(
                            titleController.value.text,
                            descController.value.text,
                          );
                        },
                        child: Text('Add Task'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
