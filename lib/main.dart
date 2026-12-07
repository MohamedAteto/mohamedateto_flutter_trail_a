import 'package:flutter/material.dart';
import 'package:mohamedateto_flutter_trail_a/providers/notes_provider.dart';
import 'package:mohamedateto_flutter_trail_a/providers/register_provider.dart';
import 'package:mohamedateto_flutter_trail_a/screens/signup_page.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Update on github and pull the changes in the Vs code
  // Add Changes in Ateto's branch
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => RegisterProvider()),
        ChangeNotifierProvider(create: (context) => NotesProvider()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: SignupPage(),
      ),
    );
  }
}
