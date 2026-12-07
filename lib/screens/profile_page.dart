import 'package:flutter/material.dart';
import 'package:mohamedateto_flutter_trail_a/providers/profile_provider.dart';
import 'package:mohamedateto_flutter_trail_a/widgets/textformfeildItem.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilePage extends StatelessWidget {
  final pref = SharedPreferences.getInstance();

  final TextEditingController emailController = TextEditingController(
    text: email?.trim(),
  );
  final TextEditingController phoneController = TextEditingController(
    text: phone?.trim(),
  );
  ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final providerObject = context.read<ProfileProvider>();
    final profile = providerObject.getProfile();
    final TextEditingController nameController = TextEditingController(
      text: profile.toString(),
    );
    return Scaffold(
      appBar: AppBar(title: Text("Profile"), centerTitle: true),
      body: Column(
        mainAxisAlignment: .center,
        children: [
          Icon(Icons.person_2_outlined, size: 40),
          Textformfeilditem(
            controller: nameController,
            label: "Name",
            prefixIcon: Icons.person,
          ),
          SizedBox(height: 10),

          Textformfeilditem(
            controller: emailController,
            label: "Email",
            prefixIcon: Icons.email,
          ),
          SizedBox(height: 10),

          Textformfeilditem(
            controller: phoneController,
            label: "Phone",
            prefixIcon: Icons.phone,
          ),
          SizedBox(height: 10),

          // ElevatedButton.icon(
          //   onPressed: () async {
          //     if (!_globalKey.currentState!.validate()) return null;

          //     final succes = await providerObject.SignUp(
          //       name: name.text,
          //       email: email.text,
          //       phone: phone.text,
          //       password: password.text,
          //     );

          //     ScaffoldMessenger.of(context).showSnackBar(
          //       SnackBar(
          //         content: Text(providerObject.registerModel!.message),
          //         backgroundColor: succes ? Colors.green : Colors.red,
          //       ),
          //     );

          //     if (succes) {
          //       Navigator.push(
          //         context,
          //         MaterialPageRoute(builder: (context) => Homepage()),
          //       );
          //     }
          //   },
          //   label: Text("Sign Up"),
          // ),
        ],
      ),
    );
  }
}
