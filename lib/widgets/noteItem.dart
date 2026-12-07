import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:mohamedateto_flutter_trail_a/models/notes_model.dart';
import 'package:mohamedateto_flutter_trail_a/providers/notes_provider.dart';
import 'package:provider/provider.dart';

class Noteitem extends StatelessWidget {
  final NotesModel model;

  Noteitem({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    final providerObject = context.read<NotesProvider>();
    return Expanded(
      child: Material(
        elevation: 20,
        borderRadius: BorderRadius.circular(20),
        child: Column(
          mainAxisAlignment: .start,
          mainAxisSize: .min,
          children: [
            Text(
              model.title,
              style: TextStyle(
                fontSize: 10,
                color: Colors.black,
                fontWeight: .bold,
              ),
              maxLines: 2,
            ),

            Row(
              mainAxisAlignment: .spaceBetween,
              mainAxisSize: .min,
              children: [
                Text(
                  model.description,
                  style: TextStyle(color: Colors.grey, fontWeight: .normal),
                  maxLines: 2,
                ),

                IconButton(
                  onPressed: () {
                    providerObject.deleteNote(id: model.id);
                  },
                  icon: Icon(Icons.delete, color: Colors.red),
                ),
              ],
            ),

            Text.rich(
              TextSpan(
                children: [
                  WidgetSpan(child: Icon(Icons.date_range_outlined)),

                  TextSpan(
                    text: model.date,
                    style: TextStyle(fontWeight: .bold),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Card(
//       child: Column(
//         mainAxisAlignment: .center,
//         children: [
//           Text(
//             model.title,
//             style: TextStyle(
//               fontSize: 10,
//               color: Colors.black,
//               fontWeight: .bold,
//             ),
//             maxLines: 2,
//           ),

//           Row(
//             mainAxisSize: .min,
//             children: [
//               Text(
//                 model.description,
//                 style: TextStyle(color: Colors.grey, fontWeight: .normal),
//                 maxLines: 2,
//               ),

//               IconButton(
//                 onPressed: () {
//                   providerObject.deleteNote(id: model.id);
//                 },
//                 icon: Icon(Icons.delete, color: Colors.red),
//               ),
//             ],
//           ),

//           Text.rich(
//             TextSpan(
//               children: [
//                 WidgetSpan(child: Icon(Icons.date_range_outlined)),

//                 TextSpan(
//                   text: model.date,
//                   style: TextStyle(fontWeight: .bold),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
