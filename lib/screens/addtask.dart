import 'package:flutter/material.dart';
import 'package:mohamedateto_flutter_trail_a/providers/notes_provider.dart';
import 'package:provider/provider.dart';

class Addtask extends StatelessWidget {
  final TextEditingController title = TextEditingController();
  final TextEditingController description = TextEditingController();
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();
  Addtask({super.key});

  @override
  Widget build(BuildContext context) {
    final providerObject = context.read<NotesProvider>();
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        mainAxisAlignment: .center,
        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Text("Add New Note"),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Icon(Icons.reset_tv_rounded),
              ),
            ],
          ),
          Form(
            key: _globalKey,
            child: Column(
              mainAxisAlignment: .center,
              children: [
                TextFormField(
                  controller: title,
                  decoration: InputDecoration(
                    hintText: "New Task ...",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                    ),
                  ),
                ),

                TextFormField(
                  controller: description,
                  decoration: InputDecoration(
                    hintText: "Description ...",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                    ),
                  ),
                ),
              ],
            ),
          ),

          IconButton(
            onPressed: () {
              if (!_globalKey.currentState!.validate()) return null;

              if (title != null || description != null) {
                providerObject.addNote(
                  title: title.text,
                  description: description.text,
                );
              }

              Navigator.pop(context);
            },
            icon: Text("Add"),
          ),
        ],
      ),
    );
  }
}
