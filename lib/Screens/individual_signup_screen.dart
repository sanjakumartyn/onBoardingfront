import 'package:flutter/material.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import '../api_service.dart';
import 'welcome.dart';
import 'login_screen.dart';
import '../components/custom_button.dart';
import '../components/custom_dropdown.dart';
import '../components/form_card.dart';

class IndividualSignupScreen extends StatefulWidget {
  const IndividualSignupScreen({super.key});

  @override
  State<IndividualSignupScreen> createState() =>
      _IndividualSignupScreenState();
}

class _IndividualSignupScreenState extends State<IndividualSignupScreen> {
  bool isChecked = false;
  bool isPasswordVisible = false;
  String? gender;

  String countryCode = '+91';
  String countryISO = 'IN';

  PhoneNumber initialNumber = PhoneNumber(
    isoCode: 'IN',
    dialCode: '+91',
  );

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final roleController = TextEditingController();
  final passwordController = TextEditingController();

  // ✅ NEW ADDRESS FIELD
  final addressController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    roleController.dispose();
    passwordController.dispose();
    addressController.dispose(); // ✅ dispose added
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
            )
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

              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F702),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: const [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person_add, size: 30, color: Colors.blue),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Individual Sign Up",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              _inputField("Full Name", "Enter your name",
                  controller: nameController),

              const SizedBox(height: 15),

              _inputField("Email", "example@gmail.com",
                  controller: emailController),

              const SizedBox(height: 15),

              InternationalPhoneNumberInput(
                onInputChanged: (PhoneNumber number) {
                  countryISO = number.isoCode ?? 'IN';
                  countryCode = number.dialCode ?? '+91';
                },
                selectorConfig: const SelectorConfig(
                  selectorType: PhoneInputSelectorType.BOTTOM_SHEET,
                ),
                ignoreBlank: false,
                autoValidateMode: AutovalidateMode.onUserInteraction,
                initialValue: initialNumber,
                textFieldController: phoneController,
                formatInput: true,
                keyboardType: TextInputType.number,
                inputDecoration: InputDecoration(
                  labelText: "Phone",
                  hintText: "+91 98765 43210",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              _inputField("Role", "Enter your role",
                  controller: roleController),

              const SizedBox(height: 15),

              CustomDropdown(
                label: "Gender",
                value: gender,
                items: const [
                  "Male",
                  "Female",
                  "Prefer not to say",
                ],
                onChanged: (val) {
                  setState(() => gender = val);
                },
              ),

              const SizedBox(height: 15),

              TextField(
                controller: passwordController,
                obscureText: !isPasswordVisible,
                decoration: InputDecoration(
                  labelText: "Password",
                  hintText: "8-15 characters, numbers & symbol",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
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

              const SizedBox(height: 15),

              // ✅ NEW ADDRESS INPUT FIELD
              _inputField(
                "Address",
                "Enter your full address",
                controller: addressController,
              ),

              const SizedBox(height: 20),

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
                child: CustomButton(
                  text: "Create Individual Account",
                  onPressed: _handleSignup,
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
      ),
    );
  }

  bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
        .hasMatch(email);
  }

  bool isValidPassword(String password) {
    return RegExp(
      r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,15}$',
    ).hasMatch(password);
  }

  Future<bool> isValidPhone(String phone) async {
    return phone.length >= 8;
  }

  void _handleSignup() async {
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        phoneController.text.isEmpty ||
        passwordController.text.isEmpty ||
        roleController.text.isEmpty ||
        gender == null ||
        addressController.text.isEmpty || // ✅ added validation
        !isChecked) {
      _show("Please fill all fields");
      return;
    }

    if (!isValidEmail(emailController.text)) {
      _show("Invalid email format");
      return;
    }

    if (!isValidPassword(passwordController.text)) {
      _show("Password must be 8-15 chars with number & symbol");
      return;
    }

    if (!await isValidPhone(phoneController.text)) {
      _show("Invalid phone number");
      return;
    }

    final data = {
      "type": "individual",
      "name": nameController.text,
      "email": emailController.text,
      "phone": "$countryCode${phoneController.text}",
      "role": roleController.text,
      "gender": gender,
      "password": passwordController.text,
      "address": addressController.text, // ✅ added
    };

    bool success = await ApiService.signup(data);

    if (!mounted) return;

    if (success) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const WelcomeScreen()),
      );
    } else {
      _show("Signup failed");
    }
  }

  void _show(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }

  Widget _inputField(String label, String hint,
      {TextEditingController? controller}) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}