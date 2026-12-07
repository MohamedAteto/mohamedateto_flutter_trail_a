import 'package:flutter/material.dart';
import 'package:mohamedateto_flutter_trail_a/providers/register_provider.dart';
import 'package:mohamedateto_flutter_trail_a/screens/homepage.dart';
import 'package:mohamedateto_flutter_trail_a/screens/login_page.dart';
import 'package:mohamedateto_flutter_trail_a/widgets/textformfeildItem.dart';
import 'package:provider/provider.dart';

class SignupPage extends StatelessWidget {
  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController password = TextEditingController();
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();
  SignupPage({super.key});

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
              "imags/SignUp_Photo.png",
              errorBuilder: (context, error, stackTrace) {
                return Icon(Icons.broken_image);
              },
            ),
          ),

          Text(
            "Create Account",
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
                  controller: name,
                  label: "Name",
                  prefixIcon: Icons.person,
                ),
                SizedBox(),

                Textformfeilditem(
                  controller: email,
                  label: "Email",
                  prefixIcon: Icons.email,
                ),
                SizedBox(),

                Textformfeilditem(
                  controller: phone,
                  label: "Phone",
                  prefixIcon: Icons.phone,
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

              final succes = await providerObject.SignUp(
                name: name.text,
                email: email.text,
                phone: phone.text,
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
                  MaterialPageRoute(builder: (context) => LoginPage()),
                );
              }
            },
            label: Text("Sign Up"),
          ),

          Row(
            mainAxisAlignment: .center,
            children: [
              Text("Alread have an account ?  "),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginPage()),
                  );
                },
                child: Text("Login", style: TextStyle(color: Colors.blue)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
