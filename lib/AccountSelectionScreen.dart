import 'package:flutter/material.dart';
import 'IndividualSignUpScreen.dart';
import 'LoginScreen.dart';
import 'CompanySignupScreen.dart';




class AccountSelectionScreen extends StatefulWidget {
  const AccountSelectionScreen({super.key});

  @override
  State<AccountSelectionScreen> createState() =>
      _AccountSelectionScreenState();
}



class _AccountSelectionScreenState extends State<AccountSelectionScreen> {
  String selectedType = ""; // no default selection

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
            Navigator.pop(context); // ✅ correct back
          },
        ),
        title: Row(
          children: const [
            Icon(Icons.shield, color: Colors.blue),
            SizedBox(width: 6),
            Text(
              "Auto KYC",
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
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 10),

            // Title
            const Text(
              "Create your account",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            const Text(
              "Select how you'll be using TrustEngine",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            // Step indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _stepBar(true),
                _stepBar(false),
                _stepBar(false),
              ],
            ),

            const SizedBox(height: 20),

            // Cards
            _buildCard(
              type: "individual",
              icon: Icons.person,
              title: "Individual",
              subtitle: "For independent contractors and partners",
            ),

            const SizedBox(height: 15),

            _buildCard(
              type: "company",
              icon: Icons.business,
              title: "Company",
              subtitle: "For registered businesses and organizations",
            ),

            const Spacer(),

            // 🔹 Continue Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF8F702),
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () {
                  if (selectedType.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please select an account type"),
                      ),
                    );
                    return;
                  }

                  // Navigate based on selection
                  if (selectedType == "company") {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const CompanySignupScreen(),
                      ),
                    );
                  }
                  else if(selectedType=="individual"){
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const IndividualSignupScreen(),
                      ),
                    );
                  }
                  else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Individual flow not implemented yet"),
                      ),
                    );
                  }
                },
                child: const Text(
                  "Continue",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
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

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // 🔹 Step Bar
  Widget _stepBar(bool active) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: 40,
      height: 6,
      decoration: BoxDecoration(
        color: active ? const Color(0xFFF8F702) : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(10),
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

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedType = type;
        });
      },
      child: Container(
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
    );
  }
}