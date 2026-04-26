import 'package:flutter/material.dart';
import 'api_service.dart';
import 'welcome.dart';
import 'LoginScreen.dart';

class CompanySignupScreen extends StatefulWidget {
  const CompanySignupScreen({super.key});

  @override
  State<CompanySignupScreen> createState() => _CompanySignupScreenState();
}

class _CompanySignupScreenState extends State<CompanySignupScreen> {
  bool isChecked = false;
  bool isPasswordVisible = false;
  String? selectedRole;

  // ✅ Controllers added
  final companyController = TextEditingController();
  final usernameController = TextEditingController();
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
            Text("Auto KYC",
                style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          ],
        ),
        actions: const [
          Icon(Icons.help_outline, color: Colors.grey),
          SizedBox(width: 10),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            // 🔶 HERO SECTION (UNCHANGED)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
              color: const Color(0xFFF8F702),
              child: Column(
                children: const [
                  CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.security, size: 35, color: Colors.blue),
                  ),
                  SizedBox(height: 15),
                  Text(
                    "Company Sign Up",
                    style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.black),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Create a corporate account to manage your team's workflows.",
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            // 🔶 FORM CARD
            Transform.translate(
              offset: const Offset(0, -30),
              child: Container(
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 10,
                      color: Colors.black.withOpacity(0.1),
                    )
                  ],
                ),

                child: Column(
                  children: [

                    // Company Name
                    _inputField("Company Name", "Enter legal business name",
                        controller: companyController),

                    const SizedBox(height: 15),

                    Row(
                      children: [
                        Expanded(
                          child: _inputField("User Name", "e.g. jsmith",
                              controller: usernameController),
                        ),
                        const SizedBox(width: 10),

                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: selectedRole,
                            hint: const Text("Select Role"),
                            items: [
                              "Administrator",
                              "Compliance Officer",
                              "Operations Manager",
                              "Executive"
                            ].map((role) {
                              return DropdownMenuItem(
                                value: role,
                                child: Text(role),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() => selectedRole = value);
                            },
                            decoration: _inputDecoration("Role"),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    _inputField("Email", "work@company.com",
                        controller: emailController),

                    const SizedBox(height: 15),

                    _inputField("Phone", "(555) 000-0000",
                        controller: phoneController),

                    const SizedBox(height: 15),

                    // Password
                    TextField(
                      controller: passwordController,
                      obscureText: !isPasswordVisible,
                      decoration: _inputDecoration("Password").copyWith(
                        hintText: "Min. 8 characters",
                        suffixIcon: IconButton(
                          icon: Icon(isPasswordVisible
                              ? Icons.visibility_off
                              : Icons.visibility),
                          onPressed: () {
                            setState(() {
                              isPasswordVisible = !isPasswordVisible;
                            });
                          },
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    // Terms checkbox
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
                        )
                      ],
                    ),

                    const SizedBox(height: 15),

                    // 🔹 BUTTON (API INTEGRATED)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF8F702),
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                        ),
                        onPressed: () async {

                          // 🔴 VALIDATION
                          if (companyController.text.isEmpty ||
                              usernameController.text.isEmpty ||
                              emailController.text.isEmpty ||
                              phoneController.text.isEmpty ||
                              passwordController.text.isEmpty ||
                              selectedRole == null ||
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
                            "role": selectedRole,
                            "email": emailController.text,
                            "phone": phoneController.text,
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
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Create Company Account"),
                            SizedBox(width: 8),
                            Icon(Icons.arrow_forward)
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Footer (UNCHANGED)
            const SizedBox(height: 10),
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

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.verified, color: Colors.blue),
                SizedBox(width: 10),
                Icon(Icons.security, color: Colors.blue),
                SizedBox(width: 10),
                Icon(Icons.policy, color: Colors.blue),
              ],
            ),

            const SizedBox(height: 10),
            const Text(
              "Enterprise-grade 256-bit encryption active",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // 🔹 Input field (UPDATED for controller)
  Widget _inputField(String label, String hint,
      {TextEditingController? controller}) {
    return TextField(
      controller: controller,
      decoration: _inputDecoration(label).copyWith(hintText: hint),
    );
  }

  // 🔹 Decoration (UNCHANGED)
  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}