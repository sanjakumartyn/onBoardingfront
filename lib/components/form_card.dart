import 'package:flutter/material.dart';

class AuthCard extends StatelessWidget {
  final Widget child;

  const AuthCard({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double width = constraints.maxWidth > 600 ? 500 : double.infinity;

        return Center(
          child: SingleChildScrollView(
            child: SizedBox(
              width: width,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 28, vertical: 30),
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade200),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 25,
                      spreadRadius: 2,
                      offset: const Offset(0, 10),
                      color: Colors.black.withOpacity(0.05),
                    )
                  ],
                ),
                child: child, // 👈 inject page content here
              ),
            ),
          ),
        );
      },
    );
  }
}