
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../utils/app_colors.dart';
import '../widgets/gradient_button.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  // --- Controllers for all form fields ---
  final _fullNameController = TextEditingController();
  final _genderController = TextEditingController();
  final _dobController = TextEditingController();
  final _phoneController = TextEditingController();
  final _alternateNumberController = TextEditingController();
  final _emailController = TextEditingController();
  final _aadharController = TextEditingController();
  final _addressController = TextEditingController();
  final _occupationController = TextEditingController();
  final _tenantStartController = TextEditingController();
  final _tenantEndController = TextEditingController();
  final _blockController = TextEditingController();
  final _flatNumberController = TextEditingController();
  final _floorController = TextEditingController();
  final _parkingSlotsController = TextEditingController();
  final _vehiclesController = TextEditingController();
  final _ownershipStatusController = TextEditingController();
  final _emergencyNameController = TextEditingController();
  final _emergencyNumberController = TextEditingController();
  final _emergencyRelationController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController(); // Added controller

  // --- State for dropdowns, etc. ---
  String? _ownershipType = 'Owner'; // Default value

  @override
  void dispose() {
    // Dispose all controllers to free up resources
    _fullNameController.dispose();
    _genderController.dispose();
    _dobController.dispose();
    _phoneController.dispose();
    _alternateNumberController.dispose();
    _emailController.dispose();
    _aadharController.dispose();
    _addressController.dispose();
    _occupationController.dispose();
    _tenantStartController.dispose();
    _tenantEndController.dispose();
    _blockController.dispose();
    _flatNumberController.dispose();
    _floorController.dispose();
    _parkingSlotsController.dispose();
    _vehiclesController.dispose();
    _ownershipStatusController.dispose();
    _emergencyNameController.dispose();
    _emergencyNumberController.dispose();
    _emergencyRelationController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose(); // Disposed controller
    super.dispose();
  }
  
  // --- Date Picker for DOB and Tenant Dates ---
  Future<void> _selectDate(BuildContext context, TextEditingController controller) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1920),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        controller.text = "${picked.toLocal()}".split(' ')[0]; // Format as YYYY-MM-DD
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Member Registration'),
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.primary),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildSectionHeader('Personal Information'),
              _buildTextField(_fullNameController, 'Full Name *', Icons.person),
              _buildTextField(_genderController, 'Gender', Icons.wc),
              _buildDateField(_dobController, 'Date of Birth', Icons.cake),
              _buildTextField(_phoneController, 'Phone Number *', Icons.phone, keyboardType: TextInputType.phone),
              _buildTextField(_alternateNumberController, 'Alternate Phone', Icons.phone_android),
              _buildTextField(_emailController, 'Email Address *', Icons.email, keyboardType: TextInputType.emailAddress),
              _buildTextField(_aadharController, 'Aadhar Number', Icons.credit_card),
              _buildTextField(_occupationController, 'Occupation', Icons.work),

              const SizedBox(height: 20),
              _buildSectionHeader('Address Information'),
              _buildTextField(_addressController, 'Full Address', Icons.location_city),
              _buildTextField(_blockController, 'Block/Tower *', Icons.apartment),
              _buildTextField(_flatNumberController, 'Flat / House Number *', Icons.home),
              _buildTextField(_floorController, 'Floor', Icons.layers),
              
              const SizedBox(height: 20),
              _buildSectionHeader('Ownership Details'),
              _buildOwnershipDropdown(),
              if (_ownershipType == 'Tenant') ...[
                const SizedBox(height: 16),
                _buildDateField(_tenantStartController, 'Tenant Start Date', Icons.date_range),
                const SizedBox(height: 16),
                _buildDateField(_tenantEndController, 'Tenant End Date', Icons.date_range),
              ],
              _buildTextField(_ownershipStatusController, 'Ownership Status (e.g., Active)', Icons.verified),


              const SizedBox(height: 20),
              _buildSectionHeader('Vehicle & Parking'),
              _buildTextField(_parkingSlotsController, 'Parking Slots (comma-separated)', Icons.local_parking),
              _buildTextField(_vehiclesController, 'Vehicle Numbers (comma-separated)', Icons.directions_car),

              const SizedBox(height: 20),
              _buildSectionHeader('Emergency Contact'),
              _buildTextField(_emergencyNameController, 'Emergency Contact Name', Icons.emergency),
              _buildTextField(_emergencyNumberController, 'Emergency Contact Number', Icons.phone, keyboardType: TextInputType.phone),
              _buildTextField(_emergencyRelationController, 'Relation to Contact', Icons.people),
              
              const SizedBox(height: 20),
              _buildSectionHeader('Security'),
              _buildTextField(_passwordController, 'Password *', Icons.lock, obscureText: true),
              _buildConfirmPasswordField(), // Added confirm password field

              const SizedBox(height: 40),
              _buildRegisterButton(),
            ],
          ),
        ),
      ),
    );
  }

  // --- Builder Widgets for UI components ---

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, IconData icon, {bool obscureText = false, TextInputType? keyboardType}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: AppColors.primary),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        validator: (value) {
          if (label.endsWith('*') && (value == null || value.isEmpty)) {
            return 'Please enter ${label.replaceAll(' *', '')}';
          }
          if (label.contains('Email') && value != null && value.isNotEmpty && !value.contains('@')) {
            return 'Please enter a valid email';
          }
          return null;
        },
      ),
    );
  }

  // New widget for the confirm password field with specific validation
  Widget _buildConfirmPasswordField() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextFormField(
        controller: _confirmPasswordController,
        obscureText: true,
        decoration: InputDecoration(
          labelText: 'Confirm Password *',
          prefixIcon: const Icon(Icons.lock, color: AppColors.primary),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please confirm your password';
          }
          if (value != _passwordController.text) {
            return 'Passwords do not match';
          }
          return null;
        },
      ),
    );
  }
  
  Widget _buildDateField(TextEditingController controller, String label, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextFormField(
        controller: controller,
        readOnly: true,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: AppColors.primary),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onTap: () => _selectDate(context, controller),
      ),
    );
  }


  Widget _buildOwnershipDropdown() {
    return DropdownButtonFormField<String>(
      value: _ownershipType,
      decoration: InputDecoration(
        labelText: 'Ownership Type *',
        prefixIcon: const Icon(Icons.verified_user_outlined, color: AppColors.primary),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      items: ['Owner', 'Tenant']
          .map((label) => DropdownMenuItem(
        value: label,
        child: Text(label),
      ))
          .toList(),
      onChanged: (value) {
        setState(() {
          _ownershipType = value;
        });
      },
    );
  }

  Widget _buildRegisterButton() {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        return GradientButton(
          text: 'Register',
          isLoading: authProvider.isLoading,
          onPressed: () async {
            if (_formKey.currentState!.validate()) {
              // Construct the data payload exactly as the API expects
              final registrationData = {
                "fullName": _fullNameController.text,
                "gender": _genderController.text,
                "dob": _dobController.text,
                "phone": _phoneController.text,
                "alternateNumber": _alternateNumberController.text,
                "email": _emailController.text,
                "aadhar": _aadharController.text,
                "address": _addressController.text,
                "occupation": _occupationController.text,
                "ownershipType": _ownershipType,
                "tenantStartDate": _tenantStartController.text,
                "tenantEndDate": _tenantEndController.text,
                "block": _blockController.text,
                "flatNumber": _flatNumberController.text,
                "floor": _floorController.text,
                "parkingSlots": _parkingSlotsController.text.split(',').map((e) => e.trim()).toList(),
                "vehicles": _vehiclesController.text.split(',').map((e) => e.trim()).toList(),
                "ownershipStatus": _ownershipStatusController.text,
                "familyMembers": [], // TODO: Implement UI to add family members
                "emergencyContact": {
                  "name": _emergencyNameController.text,
                  "number": _emergencyNumberController.text,
                  "relation": _emergencyRelationController.text
                },
                "password": _passwordController.text,
                "confirmPassword": _confirmPasswordController.text,

                "role": "resident",
              };

              final success = await authProvider.register(registrationData);

              if (success && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Registration Successful! Please wait for verification.'), backgroundColor: Colors.green),
                );
                Future.delayed(const Duration(seconds: 2), () => Navigator.of(context).pop());
              } else if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content: Text(authProvider.errorMessage ?? 'Registration Failed. Please try again.'),
                      backgroundColor: AppColors.error
                  ),
                );
              }
            }
          },
        );
      },
    );
  }
}
