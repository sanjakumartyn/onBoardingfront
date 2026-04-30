import 'package:flutter/material.dart';
import 'individual_signup_screen.dart';
import 'login_screen.dart';
import 'CompanySignupScreen.dart';
import '../components/custom_button.dart';
import '../components/form_card.dart';


class AccountSelectionScreen extends StatefulWidget {
  const AccountSelectionScreen({super.key});

  @override
  State<AccountSelectionScreen> createState() =>
      _AccountSelectionScreenState();
}

class _AccountSelectionScreenState extends State<AccountSelectionScreen> {
  String selectedType = ""; // no default selection
  void _handleContinue() {
    if (selectedType.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select an option")),
      );
      return;
    }

    if (selectedType == "individual") {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const IndividualSignupScreen(),
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const CompanySignupScreen(),
        ),
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF9F8),

      // 🔹 AppBar
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Row(
          children: const [
            Icon(Icons.public, color: Colors.grey),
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
          Icon(Icons.account_circle, color: Colors.grey),
          SizedBox(width: 10),
        ],
      ),

      // 🔹 Body
      body: AuthCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 16),

            // Title
            const Text(
              "Create your account",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            const Text(
              "Select Your Role",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            // Cards
            _buildCard(
              type: "individual",
              icon: Icons.person,
              title: "Individual",
              subtitle: "For independent users",
            ),

            const SizedBox(height: 15),

            _buildCard(
              type: "company",
              icon: Icons.business,
              title: "Company",
              subtitle: "For businesses and organizations",
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: CustomButton(
                text: "Continue",
                  onPressed: _handleContinue,)
            ),

              const SizedBox(height: 10),

            // 🔹 Back to login text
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
    );
  }

  // 🔹 Card Widget
  Widget _buildCard({
    required String type,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    bool isSelected = selectedType == type;

    return MouseRegion(
    cursor: SystemMouseCursors.click,
    child: GestureDetector(
      onTap: () {
        setState(() {
          selectedType = type;
        });
      },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            // Icon box
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFFF8F702)
                    : Colors.grey.shade200,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 30),
            ),

            const SizedBox(width: 15),

            // Text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 5),
                  Text(subtitle,
                      style: const TextStyle(color: Colors.grey)),
                ],
              ),
            ),

            // Check icon
            if (isSelected)
              const Icon(Icons.check_circle, color: Colors.blue),
          ],
        ),
      ),
    )
    );
  }
}