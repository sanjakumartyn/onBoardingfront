import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDFae5),

      // 🔷 AppBar
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: const Color(0xFFF8F702),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Icon(Icons.account_box_rounded, color: Colors.black, size: 20),
            ),
            const SizedBox(width: 8),
            const Text(
              "Auto KYC",
              style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1),
            )
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 10),
            child: Icon(Icons.person, color: Colors.grey),
          )
        ],
      ),

      // 🔷 Body
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 🔶 Badge
            Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.verified, color: Colors.white, size: 16),
                  SizedBox(width: 5),
                  Text("Account Active",
                      style: TextStyle(color: Colors.white))
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 🔶 Title
            const Text(
              "Welcome to Auto KYC Security, Alex!",
              style: TextStyle(
                  fontSize: 26, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            const Text(
              "Your enterprise-grade security environment is ready. Complete identity verification to unlock all features.",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 25),

            // 🔶 Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF8F702),
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () {},
                    child: const Text("GET STARTED"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.blue,
                      side: const BorderSide(color: Colors.blue),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () {},
                    child: const Text("DASHBOARD"),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // 🔶 Stats Cards
            Row(
              children: [
                _statCard(Icons.key, "Access Keys", "2 Pending"),
                const SizedBox(width: 10),
                _statCard(Icons.shield, "Security", "Tier 1"),
                const SizedBox(width: 10),
                _statCard(Icons.storage, "Vault", "Encrypted"),
              ],
            ),

            const SizedBox(height: 30),

            // 🔶 Main Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                      color: Colors.grey.shade300,
                      blurRadius: 10)
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // Header
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: const [
                      Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Text("SECURE NODE",
                              style:
                              TextStyle(color: Colors.grey)),
                          Text("Identity Pulse",
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold)),
                        ],
                      ),
                      CircleAvatar(
                        backgroundColor: Color(0xFFF8F702),
                        child: Icon(Icons.fingerprint,
                            color: Colors.black),
                      )
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Progress Bar
                  LinearProgressIndicator(
                    value: 0.65,
                    backgroundColor: Colors.grey.shade300,
                    color: Colors.blue,
                  ),

                  const SizedBox(height: 10),

                  const Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Verification Progress"),
                      Text("65%",
                          style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold))
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Upload Section
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 80,
                          color: Colors.grey.shade200,
                          child: const Center(
                              child: Text("Server Node")),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          height: 80,
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: Colors.yellow),
                          ),
                          child: const Center(
                            child: Column(
                              mainAxisAlignment:
                              MainAxisAlignment.center,
                              children: [
                                Icon(Icons.add_a_photo,
                                    color: Colors.orange),
                                Text("Upload ID")
                              ],
                            ),
                          ),
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),

      // 🔻 Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.dashboard), label: "Dashboard"),
          BottomNavigationBarItem(
              icon: Icon(Icons.verified_user), label: "Identity"),
          BottomNavigationBarItem(
              icon: Icon(Icons.lock), label: "Vault"),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings), label: "Settings"),
        ],
      ),
    );
  }

  // 🔹 Card Widget
  Widget _statCard(IconData icon, String title, String subtitle) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.blue),
            const SizedBox(height: 5),
            Text(title,
                style:
                const TextStyle(fontWeight: FontWeight.bold)),
            Text(subtitle,
                style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}