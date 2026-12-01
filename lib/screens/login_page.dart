import 'package:e_commerce/providers/auth_provider.dart';
import 'package:e_commerce/screens/home_page.dart';
import 'package:e_commerce/screens/signup_page.dart';
import 'package:e_commerce/widgets/custom_field.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatelessWidget {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();
  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final providerObject = context.read<AuthProvider>();
    return Scaffold(
      appBar: AppBar(),
      body: Form(
        key: formKey,
        child: Column(
          children: [
            Text("Login"),
            CustomField(controller: email, label: "Email", icon: Icons.email),
            SizedBox(height: 20),
            CustomField(
              controller: password,
              label: "Password",
              icon: Icons.lock,
              obSecure: true,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                if (formKey.currentState!.validate()) {
                  final success = await providerObject.login(
                    email: email.text,
                    password: password.text,
                  );

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        providerObject.model?.message ?? "try again",
                      ),
                      backgroundColor: success ? Colors.green : Colors.red,
                    ),
                  );
                  if (success) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomePage()),
                    );
                  }
                }
              },
              child: Text("Login"),
            ),
            Row(
              children: [
                Text("Don`t have account "),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignupPage()),
                    );
                  },
                  child: Text("SignUp", style: TextStyle(color: Colors.orange)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
