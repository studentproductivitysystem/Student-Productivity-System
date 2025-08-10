// login_screen.dart
import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/custom_textfield.dart';
import 'signup_screen.dart';
import 'dashboard_screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  final _formKey = GlobalKey<FormState>();

  void _login() {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      Future.delayed(Duration(seconds: 1), () {
        setState(() => _isLoading = false);
        // Check if email and password are "go"
        if (_emailController.text == "go@gmail.com" && _passwordController.text == "go") {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => DashboardScreen()),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Invalid email or password"),
              backgroundColor: Colors.red,
            ),
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SPMSTheme.primaryBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(SPMSTheme.spacingXL),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Section
                Center(
                  child: Column(
                    children: [
                      Image.asset(
                        'assets/Logo.jpg',
                        height: 48,
                        width: 48,
                        fit: BoxFit.contain,
                      ),
                      SizedBox(height: SPMSTheme.spacingM),
                      Text(
                        "Student Productivity System",
                        style: SPMSTheme.headingLarge,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: SPMSTheme.spacingXL),

                // Content
                Text("Welcome Back", style: SPMSTheme.headingMedium),
                SizedBox(height: SPMSTheme.spacingS),
                Text(
                  "Sign in to continue your academic journey",
                  style: SPMSTheme.bodyMedium.copyWith(
                    color: SPMSTheme.subtleText,
                  ),
                ),
                SizedBox(height: SPMSTheme.spacingXL),

                // Form Fields
                CustomTextField(
                  controller: _emailController,
                  hintText: "Email Address",
                  icon: Icons.email_outlined,
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Email is required';
                    if (!value.contains('@')) return 'Enter a valid email';
                    return null;
                  },
                ),
                SizedBox(height: SPMSTheme.spacingL),
                CustomTextField(
                  controller: _passwordController,
                  hintText: "Password",
                  isPassword: true,
                  icon: Icons.lock_outlined,
                ),
                SizedBox(height: SPMSTheme.spacingM),

                // Actions
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      "Forgot Password?",
                      style: SPMSTheme.labelMedium.copyWith(
                        color: SPMSTheme.primaryColor,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: SPMSTheme.spacingL),

                // Login Button
                ElevatedButton(
                  onPressed: _isLoading ? null : _login,
                  style: SPMSTheme.primaryButtonStyle,
                  child: _isLoading
                      ? CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        )
                      : Text("Sign In", style: SPMSTheme.labelLarge),
                ),
                SizedBox(height: SPMSTheme.spacingXL),

                // Divider
                Row(
                  children: [
                    Expanded(child: Divider(color: SPMSTheme.dividerColor)),
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: SPMSTheme.spacingM),
                      child: Text("OR", style: SPMSTheme.bodySmall),
                    ),
                    Expanded(child: Divider(color: SPMSTheme.dividerColor)),
                  ],
                ),
                SizedBox(height: SPMSTheme.spacingXL),

                // Sign Up Button
                OutlinedButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => SignUpScreen()),
                  ),
                  style: SPMSTheme.outlinedButtonStyle,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.person_add_alt_1,
                          size: 20, color: SPMSTheme.primaryColor),
                      SizedBox(width: SPMSTheme.spacingS),
                      Text(
                        "Create New Account",
                        style: SPMSTheme.labelLarge.copyWith(
                          color: SPMSTheme.primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}