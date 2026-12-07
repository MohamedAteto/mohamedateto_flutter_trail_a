import 'package:flutter/material.dart';
import 'package:mohamedateto_flutter_trail_a/providers/register_provider.dart';
import 'package:mohamedateto_flutter_trail_a/screens/homepage.dart';
import 'package:mohamedateto_flutter_trail_a/screens/signup_page.dart';
import 'package:mohamedateto_flutter_trail_a/widgets/textformfeildItem.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatelessWidget {
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();
  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final providerObject = context.read<RegisterProvider>();
    return Scaffold(
      body: Column(
        mainAxisAlignment: .center,
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(20),
            child: Image.asset(
              "SignUp_Photo.png",
              errorBuilder: (context, error, stackTrace) {
                return Icon(Icons.broken_image);
              },
            ),
          ),

          Text(
            "Notes App",
            style: TextStyle(
              fontSize: 20,
              color: Colors.black,
              fontWeight: .bold,
            ),
          ),

          SizedBox(),

          Form(
            key: _globalKey,
            child: Column(
              mainAxisAlignment: .center,
              children: [
                Textformfeilditem(
                  controller: email,
                  label: "Email",
                  prefixIcon: Icons.email,
                ),
                SizedBox(),

                Textformfeilditem(
                  controller: password,
                  label: "Password",
                  prefixIcon: Icons.lock,
                  sufixIcon: Icons.remove_red_eye,
                  isObscure: true,
                ),
                SizedBox(),
              ],
            ),
          ),

          ElevatedButton.icon(
            onPressed: () async {
              if (!_globalKey.currentState!.validate()) return null;

              final succes = await providerObject.Login(
                email: email.text,
                password: password.text,
              );

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(providerObject.registerModel!.message),
                  backgroundColor: succes ? Colors.green : Colors.red,
                ),
              );

              if (succes) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Homepage()),
                );
              }
            },
            label: Text("Login"),
          ),

          Row(
            mainAxisAlignment: .center,
            children: [
              Text("Don't have an account ?  "),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SignupPage()),
                  );
                },
                child: Text("Sign Up", style: TextStyle(color: Colors.blue)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
