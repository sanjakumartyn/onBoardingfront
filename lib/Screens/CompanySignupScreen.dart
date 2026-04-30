import 'package:flutter/material.dart';
import 'package:my_pro_1/components/form_card.dart';
import '../api_service.dart';
import 'welcome.dart';
import 'login_screen.dart';
import '../components/custom_dropdown.dart';

class CompanySignupScreen extends StatefulWidget {
  const CompanySignupScreen({super.key});

  @override
  State<CompanySignupScreen> createState() => _CompanySignupScreenState();
}

class _CompanySignupScreenState extends State<CompanySignupScreen> {
  bool isChecked = false;
  bool isPasswordVisible = false;


  final companyController = TextEditingController();
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final roleController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    companyController.dispose();
    usernameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    roleController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF9F8),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: const [
            Icon(Icons.account_box_rounded, color: Colors.grey),
            SizedBox(width: 6),
            Text(
              "Enterprise User Onboarding",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: const [
          Icon(Icons.help_outline, color: Colors.grey),
          SizedBox(width: 10),
        ],
      ),

      body: AuthCard(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 🔶 HERO
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 25),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F702),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: const [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.business, size: 30, color: Colors.blue),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Company Sign Up",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

            // Company Name
            _inputField(
              "Company Name",
              "Enter legal business name",
              controller: companyController,
            ),

            const SizedBox(height: 15),

            _inputField(
             "Full Name",
             "Enter your name",
             controller: usernameController,
           ),
              const SizedBox(height: 15),
              _inputField("Role", "Enter your role",
                  controller: roleController),

            const SizedBox(height: 15),

            _inputField(
              "Email",
              "work@company.com",
              controller: emailController,
            ),

            const SizedBox(height: 15),

            _inputField(
              "Phone",
              "9876543210",
              controller: phoneController,
            ),

            const SizedBox(height: 15),

            TextField(
              controller: passwordController,
              obscureText: !isPasswordVisible,
              decoration: _inputDecoration("Password").copyWith(
                hintText: "Min. 8 characters",
                suffixIcon: IconButton(
                  icon: Icon(
                    isPasswordVisible
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      isPasswordVisible = !isPasswordVisible;
                    });
                  },
                ),
              ),
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                Checkbox(
                  value: isChecked,
                  onChanged: (val) {
                    setState(() => isChecked = val!);
                  },
                ),
                Expanded(
                  child: Text(
                    "I agree to Terms of Service and Privacy Policy",
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF8F702),
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                onPressed: _handleSignup,
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Create Company Account"),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Footer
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
                ),
              ],
            ),
          ],
        ),
      ),
    )
    );
  }

  // 🔹 Signup Logic
  void _handleSignup() async {
    if (companyController.text.isEmpty ||
        usernameController.text.isEmpty ||
        emailController.text.isEmpty ||
        phoneController.text.isEmpty ||
        passwordController.text.isEmpty ||
        roleController.text.isEmpty||
        !isChecked) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill all fields and accept terms"),
        ),
      );
      return;
    }

    final data = {
      "type": "company",
      "companyName": companyController.text,
      "username": usernameController.text,
      "role": roleController.text,
      "email": emailController.text,
      "phone": phoneController.text,
      "password": passwordController.text,
    };

    bool success = await ApiService.signup(data);

    if (success) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const WelcomeScreen(),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Signup failed")),
      );
    }
  }

  // 🔹 Input field
  Widget _inputField(String label, String hint,
      {TextEditingController? controller}) {
    return TextField(
      controller: controller,
      decoration: _inputDecoration(label).copyWith(hintText: hint),
    );
  }

  // 🔹 Decoration
  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}