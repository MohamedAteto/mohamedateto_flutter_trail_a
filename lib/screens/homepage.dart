import 'package:flutter/material.dart';
import 'package:mohamedateto_flutter_trail_a/providers/notes_provider.dart';
import 'package:mohamedateto_flutter_trail_a/screens/addtask.dart';
import 'package:mohamedateto_flutter_trail_a/widgets/noteItem.dart';
import 'package:provider/provider.dart';

class Homepage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.tealAccent,
      body: Column(
        mainAxisAlignment: .center,
        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Row(
                mainAxisAlignment: .start,
                children: [
                  Icon(Icons.notes_rounded, size: 20),
                  Text(
                    "Notes",
                    style: TextStyle(fontSize: 20, fontWeight: .bold),
                  ),
                ],
              ),
              SizedBox(width: 10),
              IconButton(onPressed: () {}, icon: Icon(Icons.person)),
            ],
          ),

          Expanded(
            child: Card(
              elevation: 20,
              color: Colors.white,
              child: Consumer<NotesProvider>(
                builder: (context, value, child) {
                  final data = value.notes?.notes;
                  if (data == null) {
                    value.getNotes();
                    return Center(child: CircularProgressIndicator());
                  }
                  if (data.isEmpty) {
                    return Text("No yet");
                  } else {
                    return Expanded(
                      child: ListView.builder(
                        itemCount: data.length,
                        itemBuilder: (context, index) {
                          return Noteitem(model: data[index]);
                        },
                      ),
                    );
                  }
                },
              ),
            ),
          ),

          FloatingActionButton.small(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Addtask()),
              );
            },
            backgroundColor: Colors.teal,
            child: Icon(Icons.add, color: Colors.white),
          ),
        ],
      ),
    );
  }
}

// onPressed: () {
//               showBottomSheet(
//                 context: context,
//                 builder: (context) => Addtask(),
//               );
//             },
