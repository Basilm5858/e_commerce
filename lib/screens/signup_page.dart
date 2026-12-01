import 'package:e_commerce/providers/auth_provider.dart';
import 'package:e_commerce/screens/login_page.dart';
import 'package:e_commerce/widgets/custom_field.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignupPage extends StatelessWidget {
  TextEditingController email = TextEditingController();
  TextEditingController name = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();
  SignupPage({super.key});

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
            CustomField(controller: name, label: "Name", icon: Icons.person),
            CustomField(controller: phone, label: "Phone", icon: Icons.phone),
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
                  final success = await providerObject.register(
                    name: name.text,
                    phone: email.text,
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
                      MaterialPageRoute(builder: (context) => LoginPage()),
                    );
                  }
                }
              },
              child: Text("SignUp"),
            ),
            Row(
              children: [
                Text("Already have account "),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignupPage()),
                    );
                  },
                  child: Text("Login", style: TextStyle(color: Colors.orange)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
