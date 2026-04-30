import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class RegistrationForm extends StatefulWidget {
  final Function(Map<String, dynamic>) onSubmit;

  const RegistrationForm({Key? key, required this.onSubmit}) : super(key: key);

  @override
  State<RegistrationForm> createState() => _RegistrationFormState();
}

class _RegistrationFormState extends State<RegistrationForm> {
  final _formKey = GlobalKey<FormState>();
  String userType = 'individual';

  final TextEditingController nameController = TextEditingController();
  final TextEditingController companyNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController address1Controller = TextEditingController();
  final TextEditingController address2Controller = TextEditingController();
  final TextEditingController gstinController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  String gender = '';
  String countryCode = '+91';

  @override
  void dispose() {
    nameController.dispose();
    companyNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    address1Controller.dispose();
    address2Controller.dispose();
    gstinController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void handleSubmit() {
    if (_formKey.currentState!.validate()) {
      widget.onSubmit({
        'userType': userType,
        'name': userType == 'individual'
            ? nameController.text
            : companyNameController.text,
        'email': emailController.text,
        'gender': userType == 'individual' ? gender : null,
        'phone': phoneController.text,
        'countryCode': countryCode,
        'address1': address1Controller.text,
        'address2': userType == 'individual'
            ? address2Controller.text
            : null,
        'gstin': userType == 'organization'
            ? gstinController.text
            : null,
        'password': passwordController.text,
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(48),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'User Registration',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF0070C0),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Toggle
                    Row(
                      children: [
                        _buildToggleButton(Icons.person, 'Individual', 'individual'),
                        const SizedBox(width: 8),
                        _buildToggleButton(Icons.business, 'Organization', 'organization'),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Name + Email
                    Row(
                      children: [
                        Expanded(
                          child: _buildTextField(
                            controller: userType == 'individual'
                                ? nameController
                                : companyNameController,
                            label: userType == 'individual'
                                ? 'Full Name'
                                : 'Company Name',
                            icon: Icons.person,
                            isRequired: true,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildTextField(
                            controller: emailController,
                            label: 'Email',
                            icon: Icons.email,
                            isRequired: true,
                            keyboardType: TextInputType.emailAddress,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Gender
                    if (userType == 'individual') ...[
                      DropdownButtonFormField<String>(
                        decoration: const InputDecoration(
                          labelText: 'Gender',
                          prefixIcon: Icon(Icons.people),
                          border: OutlineInputBorder(),
                        ),
                        value: gender.isEmpty ? null : gender,
                        items: const [
                          DropdownMenuItem(
                              value: 'male', child: Text('Male')),
                          DropdownMenuItem(
                              value: 'female', child: Text('Female')),
                          DropdownMenuItem(
                              value: 'other', child: Text('Other')),
                        ],
                        onChanged: (value) {
                          setState(() => gender = value ?? '');
                        },
                        validator: (value) =>
                        value == null ? 'Select gender' : null,
                      ),
                      const SizedBox(height: 16),
                    ],

                    // GSTIN
                    if (userType == 'organization') ...[
                      _buildTextField(
                        controller: gstinController,
                        label: 'GSTIN',
                        icon: Icons.confirmation_number,
                        isRequired: false,
                      ),
                      const SizedBox(height: 16),
                    ],

                    // Phone
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            decoration: const InputDecoration(
                              labelText: 'Code',
                              prefixIcon: Icon(Icons.flag),
                              border: OutlineInputBorder(),
                            ),
                            value: countryCode,
                            items: const [
                              DropdownMenuItem(
                                  value: '+91', child: Text('+91 India')),
                              DropdownMenuItem(
                                  value: '+1', child: Text('+1 USA')),
                            ],
                            onChanged: (v) =>
                                setState(() => countryCode = v!),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildTextField(
                            controller: phoneController,
                            label: 'Phone',
                            icon: Icons.phone,
                            isRequired: true,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Address
                    _buildTextField(
                      controller: address1Controller,
                      label: 'Address',
                      icon: Icons.location_on,
                      isRequired: true,
                    ),

                    const SizedBox(height: 16),

                    // Password
                    _buildTextField(
                      controller: passwordController,
                      label: 'Password',
                      icon: Icons.lock,
                      isRequired: true,
                      obscureText: true,
                    ),

                    const SizedBox(height: 24),

                    // Submit
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton.icon(
                        onPressed: handleSubmit,
                        icon: const Icon(Icons.check),
                        label: const Text('Submit Registration'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0070C0),
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildToggleButton(IconData icon, String label, String value) {
    final isActive = userType == value;

    return InkWell(
      onTap: () => setState(() => userType = value),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isActive
              ? const Color(0xFF0070C0)
              : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 18,
              color: isActive ? Colors.white : Colors.black,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: isActive ? Colors.white : Colors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required bool isRequired,
    IconData? icon,
    bool obscureText = false,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: icon != null ? Icon(icon) : null,
        border: const OutlineInputBorder(),
      ),
      validator: (value) {
        if (isRequired && (value == null || value.isEmpty)) {
          return 'Required';
        }
        return null;
      },
    );
  }
}