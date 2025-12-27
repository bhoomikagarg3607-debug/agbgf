import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'Dashboard_page.dart';
import 'sheets_service.dart';
import 'package:agbgf/lib/widgets/background.dart';
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController enrollmentController = TextEditingController();
  final TextEditingController hostelController = TextEditingController();
  final TextEditingController messController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
  TextEditingController();

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("IIT Mandi Annapurna Seva"),
        backgroundColor: Colors.green,
      ),
      body: AppBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [

                buildField("Student Name", nameController),

                buildField(
                  "Institute Email ID",
                  emailController,
                  keyboard: TextInputType.emailAddress,
                ),

                buildField("Enrollment Number", enrollmentController),

                buildField("Hostel Name", hostelController),

                buildField("Mess Name", messController),

                buildField(
                  "Password",
                  passwordController,
                  isPassword: true,
                ),

                buildField(
                  "Confirm Password",
                  confirmPasswordController,
                  isPassword: true,
                  confirmPassword: true,
                ),

                const SizedBox(height: 15),

                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.yellow.shade200,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    "Note: Your Institute Email ID will be your Username.",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(height: 25),

                isLoading
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 40,
                    ),
                  ),
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      setState(() => isLoading = true);

                      await SheetsService.registerStudent(
                        name: nameController.text.trim(),
                        email: emailController.text.trim(),
                        enrollment:
                        enrollmentController.text.trim(),
                        hostel: hostelController.text.trim(),
                        mess: messController.text.trim(),
                      );

                      setState(() => isLoading = false);

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DashboardPage(
                            name: nameController.text,
                            hostel: hostelController.text,
                            mess: messController.text,
                          ),
                        ),
                      );
                    }
                  },
                  child: const Text(
                    "Register",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildField(
      String label,
      TextEditingController controller, {
        bool isPassword = false,
        bool confirmPassword = false,
        TextInputType keyboard = TextInputType.text,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        controller: controller,
        obscureText: isPassword,
        keyboardType: keyboard,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          filled: true,
          fillColor: Colors.white,
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "$label is required";
          }
          if (confirmPassword &&
              value != passwordController.text) {
            return "Passwords do not match";
          }
          return null;
        },
      ),
    );
  }
}