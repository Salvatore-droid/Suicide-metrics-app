import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'auth_service.dart'; // Add this import

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;

  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _staffIdController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  String _selectedUserType = 'University Staff';
  String _selectedDepartment = 'Computer Science';
  String _selectedRole = 'Counselor';

  final List<String> _userTypes = [
    'University Staff',
    'Mental Health Professional',
    'Administrator',
    'Student Counselor',
    'Faculty Member'
  ];

  final List<String> _departments = [
    'Computer Science',
    'Medicine',
    'Engineering',
    'Business',
    'Education',
    'Nursing',
    'Psychology',
    'Social Work',
    'Student Affairs',
    'Security Department'
  ];

  final List<String> _roles = [
    'Counselor',
    'Psychologist',
    'Social Worker',
    'Lecturer',
    'Administrator',
    'Security Officer',
    'Nurse',
    'Doctor',
    'Support Staff'
  ];

  final Map<String, List<String>> _rolePermissions = {
    'Counselor': ['Patient Management', 'Basic Monitoring', 'Reporting'],
    'Psychologist': ['Full Patient Access', 'Advanced Analysis', 'Interventions'],
    'Social Worker': ['Patient Management', 'Community Resources', 'Reporting'],
    'Lecturer': ['Basic Reporting', 'Student Referrals'],
    'Administrator': ['Full System Access', 'User Management', 'Analytics'],
    'Security Officer': ['Emergency Access', 'Basic Reporting'],
    'Nurse': ['Medical Assessment', 'Patient Monitoring', 'Basic Reporting'],
    'Doctor': ['Full Medical Access', 'Prescriptions', 'Treatment Plans'],
    'Support Staff': ['Basic Viewing', 'Limited Reporting'],
  };

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<double>(begin: 50.0, end: 0.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _fullNameController.dispose();
    _emailController.dispose();
    _staffIdController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.all(24),
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Opacity(
                  opacity: _fadeAnimation.value,
                  child: Transform.translate(
                    offset: Offset(0, _slideAnimation.value),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Back Button
                        _buildBackButton(),
                        SizedBox(height: 20),

                        // Header
                        _buildHeader(),
                        SizedBox(height: 30),

                        // Registration Form
                        _buildRegistrationForm(),
                        SizedBox(height: 30),

                        // Register Button
                        _buildRegisterButton(),
                        SizedBox(height: 20),

                        // Login Link
                        _buildLoginLink(),
                        SizedBox(height: 20),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackButton() {
    return IconButton(
      onPressed: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
        );
      },
      icon: Icon(Icons.arrow_back, color: Colors.blue[700]),
      padding: EdgeInsets.zero,
      alignment: Alignment.centerLeft,
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Create Account',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.blue[900],
          ),
        ),
        SizedBox(height: 8),
        Text(
          'Join the Suicide Metrics platform to help protect mental health',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildRegistrationForm() {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          // User Type
          _buildDropdownCard(
            'User Type',
            _selectedUserType,
            _userTypes,
            (value) => setState(() => _selectedUserType = value!),
          ),
          SizedBox(height: 16),

          // Full Name
          _buildTextFormField(
            'Full Name',
            Icons.person_outline,
            _fullNameController,
            TextInputType.name,
            (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your full name';
              }
              if (value.length < 2) {
                return 'Name must be at least 2 characters';
              }
              return null;
            },
          ),
          SizedBox(height: 16),

          // Email
          _buildTextFormField(
            'University Email',
            Icons.email_outlined,
            _emailController,
            TextInputType.emailAddress,
            (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your email';
              }
              if (!value.endsWith('@rongo.ac.ke') && !value.endsWith('@gmail.com')) {
                return 'Please use university email or approved domain';
              }
              return null;
            },
          ),
          SizedBox(height: 16),

          // Staff ID
          _buildTextFormField(
            'Staff/Employee ID',
            Icons.badge_outlined,
            _staffIdController,
            TextInputType.text,
            (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your staff ID';
              }
              if (value.length < 3) {
                return 'Please enter a valid staff ID';
              }
              return null;
            },
          ),
          SizedBox(height: 16),

          // Department
          _buildDropdownCard(
            'Department',
            _selectedDepartment,
            _departments,
            (value) => setState(() => _selectedDepartment = value!),
          ),
          SizedBox(height: 16),

          // Role
          _buildDropdownCard(
            'Role',
            _selectedRole,
            _roles,
            (value) => setState(() => _selectedRole = value!),
          ),
          SizedBox(height: 16),

          // Phone Number
          _buildTextFormField(
            'Phone Number',
            Icons.phone_outlined,
            _phoneController,
            TextInputType.phone,
            (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your phone number';
              }
              if (value.length < 10) {
                return 'Please enter a valid phone number';
              }
              return null;
            },
          ),
          SizedBox(height: 16),

          // Password
          _buildPasswordField(
            'Password',
            _passwordController,
            _obscurePassword,
            () => setState(() => _obscurePassword = !_obscurePassword),
          ),
          SizedBox(height: 16),

          // Confirm Password
          _buildPasswordField(
            'Confirm Password',
            _confirmPasswordController,
            _obscureConfirmPassword,
            () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
            confirmPassword: _passwordController.text,
          ),
          SizedBox(height: 20),

          // Permissions Preview
          _buildPermissionsPreview(),
          SizedBox(height: 20),

          // Terms and Conditions
          _buildTermsAgreement(),
        ],
      ),
    );
  }

  Widget _buildDropdownCard(String label, String value, List<String> items, ValueChanged<String?> onChanged) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: DropdownButtonFormField<String>(
          value: value,
          icon: Icon(Icons.arrow_drop_down, color: Colors.blue[700]),
          elevation: 16,
          decoration: InputDecoration(
            border: InputBorder.none,
            labelText: label,
            labelStyle: TextStyle(color: Colors.blue[900]),
          ),
          items: items.map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildTextFormField(
    String label,
    IconData icon,
    TextEditingController controller,
    TextInputType keyboardType,
    FormFieldValidator<String> validator,
  ) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.blue[900]),
          prefixIcon: Icon(icon, color: Colors.blue[700]),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
        validator: validator,
      ),
    );
  }

  Widget _buildPasswordField(
    String label,
    TextEditingController controller,
    bool obscureText,
    VoidCallback onToggle, {
    String confirmPassword = '',
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.blue[900]),
          prefixIcon: Icon(Icons.lock_outline, color: Colors.blue[700]),
          suffixIcon: IconButton(
            icon: Icon(
              obscureText ? Icons.visibility : Icons.visibility_off,
              color: Colors.grey,
            ),
            onPressed: onToggle,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter your password';
          }
          if (value.length < 8) {
            return 'Password must be at least 8 characters';
          }
          if (!value.contains(RegExp(r'[A-Z]'))) {
            return 'Password must contain at least one uppercase letter';
          }
          if (!value.contains(RegExp(r'[a-z]'))) {
            return 'Password must contain at least one lowercase letter';
          }
          if (!value.contains(RegExp(r'[0-9]'))) {
            return 'Password must contain at least one number';
          }
          if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
            return 'Password must contain at least one special character';
          }
          if (label == 'Confirm Password' && value != _passwordController.text) {
            return 'Passwords do not match';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildPermissionsPreview() {
    final permissions = _rolePermissions[_selectedRole] ?? [];
    
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.security, color: Colors.blue[700], size: 20),
                SizedBox(width: 8),
                Text(
                  'Role Permissions',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[900],
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Text(
              'As $_selectedRole, you will have access to:',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 12,
              ),
            ),
            SizedBox(height: 8),
            Column(
              children: permissions.map((permission) => _buildPermissionItem(permission)).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPermissionItem(String permission) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(Icons.check_circle, size: 16, color: Colors.green),
          SizedBox(width: 8),
          Text(
            permission,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTermsAgreement() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Checkbox(
          value: true,
          onChanged: (value) {},
          activeColor: Colors.blue[700],
        ),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 12,
              ),
              children: [
                TextSpan(text: 'I agree to the '),
                TextSpan(
                  text: 'Terms of Service',
                  style: TextStyle(
                    color: Colors.blue[700],
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextSpan(text: ' and '),
                TextSpan(
                  text: 'Privacy Policy',
                  style: TextStyle(
                    color: Colors.blue[700],
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextSpan(text: '. I understand the confidential nature of this platform and will maintain patient privacy.'),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRegisterButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _isLoading ? null : _handleRegistration,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue[700],
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          padding: EdgeInsets.symmetric(vertical: 16),
          elevation: 3,
        ),
        child: _isLoading
            ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Text(
                'Create Account',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }

  Widget _buildLoginLink() {
    return Center(
      child: GestureDetector(
        onTap: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => LoginScreen()),
          );
        },
        child: RichText(
          text: TextSpan(
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
            ),
            children: [
              TextSpan(text: 'Already have an account? '),
              TextSpan(
                text: 'Sign In',
                style: TextStyle(
                  color: Colors.blue[700],
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleRegistration() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      try {
        final response = await AuthService().register(
          fullName: _fullNameController.text.trim(),
          email: _emailController.text.trim(),
          password: _passwordController.text,
          confirmPassword: _confirmPasswordController.text,
          userType: _selectedUserType,
          staffId: _staffIdController.text.trim(),
          department: _selectedDepartment,
          role: _selectedRole,
          phoneNumber: _phoneController.text.trim(),
        );

        // Registration successful
        _showRegistrationSuccess(response);
      } catch (e) {
        _showErrorDialog(e.toString().replaceFirst("Exception: ", ""));
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showErrorDialog(String error) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.error_outline, color: Colors.red, size: 24),
            SizedBox(width: 8),
            Text('Registration Error'),
          ],
        ),
        content: Text(error),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showRegistrationSuccess(Map<String, dynamic> response) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.verified, color: Colors.green, size: 24),
            SizedBox(width: 8),
            Text('Registration Submitted'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              response['message'] ?? 'Your account registration has been submitted for approval.',
              style: TextStyle(color: Colors.grey[700]),
            ),
            SizedBox(height: 16),
            Text(
              'Next Steps:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.blue[900],
              ),
            ),
            SizedBox(height: 8),
            _buildStepItem('1. Admin approval (24-48 hours)'),
            _buildStepItem('2. Email confirmation'),
            _buildStepItem('3. System access granted'),
            SizedBox(height: 12),
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Reference ID: ${response['user_id'] ?? 'N/A'}',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.blue[800],
                  fontFamily: 'monospace',
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
              );
            },
            child: Text('Return to Login'),
          ),
        ],
      ),
    );
  }

  Widget _buildStepItem(String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(Icons.arrow_forward, size: 12, color: Colors.blue[700]),
          SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }
}