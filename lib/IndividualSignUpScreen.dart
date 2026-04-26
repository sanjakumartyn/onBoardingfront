import 'package:flutter/material.dart';
import 'api_service.dart';
import 'welcome.dart';
import 'LoginScreen.dart';

class IndividualSignupScreen extends StatefulWidget {
  const IndividualSignupScreen({super.key});

  @override
  State<IndividualSignupScreen> createState() =>
      _IndividualSignupScreenState();
}

class _IndividualSignupScreenState extends State<IndividualSignupScreen> {
  bool isPasswordVisible = false;
  String? role;
  String? gender;

  // ✅ Controllers added
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: const [
            Icon(Icons.shield, color: Colors.blue),
            SizedBox(width: 6),
            Text(
              "Auto KYC",
              style: TextStyle(color: Colors.black),
            )
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 10),
            child: Icon(Icons.help_outline, color: Colors.grey),
          )
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            // 🔶 Hero Section (UNCHANGED)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40),
              color: const Color(0xFFF8F702),
              child: Column(
                children: const [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person_add,
                        size: 40, color: Colors.blue),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Individual Sign Up",
                    style: TextStyle(
                        fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Create your secure account",
                    style: TextStyle(color: Colors.black54),
                  )
                ],
              ),
            ),

            // 🔳 Form Card
            Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                      color: Colors.grey.shade300,
                      blurRadius: 10,
                      spreadRadius: 2)
                ],
              ),

              child: Column(
                children: [

                  // Full Name
                  _inputField("Full Name", "Enter your name",
                      controller: nameController),

                  const SizedBox(height: 15),

                  // Email
                  _inputField("Email", "example@gmail.com",
                      controller: emailController),

                  const SizedBox(height: 15),

                  // Phone
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text("+91"),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _inputField("Phone", "9876543210",
                            controller: phoneController),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  // Role Dropdown
                  _dropdownField(
                    label: "Professional Role",
                    value: role,
                    items: ["Contractor", "Employee"],
                    onChanged: (val) {
                      setState(() => role = val);
                    },
                  ),

                  const SizedBox(height: 15),

                  // Gender Dropdown
                  _dropdownField(
                    label: "Gender",
                    value: gender,
                    items: [
                      "Male",
                      "Female",
                      "Non-binary",
                      "Prefer not to say"
                    ],
                    onChanged: (val) {
                      setState(() => gender = val);
                    },
                  ),

                  const SizedBox(height: 15),

                  // Password
                  TextField(
                    controller: passwordController,
                    obscureText: !isPasswordVisible,
                    decoration: InputDecoration(
                      labelText: "Password",
                      hintText: "Minimum 8 characters",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(isPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off),
                        onPressed: () {
                          setState(() {
                            isPasswordVisible = !isPasswordVisible;
                          });
                        },
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // 🔹 BUTTON (API ADDED HERE)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF8F702),
                        foregroundColor: Colors.black,
                        padding:
                        const EdgeInsets.symmetric(vertical: 16),
                      ),
                      onPressed: () async {

                        // 🔴 VALIDATION
                        if (nameController.text.isEmpty ||
                            emailController.text.isEmpty ||
                            phoneController.text.isEmpty ||
                            passwordController.text.isEmpty ||
                            role == null ||
                            gender == null) {

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Please fill all fields"),
                            ),
                          );
                          return;
                        }

                        final data = {
                          "type": "individual",
                          "name": nameController.text,
                          "email": emailController.text,
                          "phone": phoneController.text,
                          "role": role,
                          "gender": gender,
                          "password": passwordController.text,
                        };

                        bool success = await ApiService.signup(data);

                        if (success) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => const WelcomeScreen()),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Signup failed")),
                          );
                        }
                      },
                      child: const Text(
                        "Create Individual Account",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Already have an account? "),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const LoginScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          "Log in",
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Input Field (UPDATED with controller support)
  Widget _inputField(String label, String hint,
      {TextEditingController? controller}) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  // 🔹 Dropdown Field (UNCHANGED)
  Widget _dropdownField({
    required String label,
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      hint: Text(label),
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      items: items
          .map((e) => DropdownMenuItem(
        value: e,
        child: Text(e),
      ))
          .toList(),
      onChanged: onChanged,
    );
  }
}