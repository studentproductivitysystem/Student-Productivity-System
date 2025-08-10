// signup_screen.dart
import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/custom_textfield.dart';


class SignUpScreen extends StatefulWidget {
  @override
  _SignUpScreenState createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  bool _isLoading = false;
  bool _agreedToTerms = false;
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Sign Up', style: SPMSTheme.headingMedium),
        backgroundColor: SPMSTheme.primaryColor,
      ),
      backgroundColor: SPMSTheme.primaryBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(SPMSTheme.spacingXL),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Image.asset(
                    'assets/Logo.jpg',
                    height: 24,
                    width: 24,
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(height: SPMSTheme.spacingXL),

                Text("Get Started", style: SPMSTheme.headingMedium),
                SizedBox(height: SPMSTheme.spacingS),
                Text(
                  "Create an account to unlock all features",
                  style: SPMSTheme.bodyMedium.copyWith(
                    color: SPMSTheme.subtleText,
                  ),
                ),
                SizedBox(height: SPMSTheme.spacingXL),

                // Form Fields
                CustomTextField(
                  controller: _nameController,
                  hintText: "Full Name",
                  icon: Icons.person_outlined,
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Name is required';
                    return null;
                  },
                ),
                SizedBox(height: SPMSTheme.spacingL),
                CustomTextField(
                  controller: _emailController,
                  hintText: "Email Address",
                  icon: Icons.email_outlined,
                ),
                SizedBox(height: SPMSTheme.spacingL),
                CustomTextField(
                  controller: _passwordController,
                  hintText: "Password",
                  isPassword: true,
                  icon: Icons.lock_outlined,
                ),
                SizedBox(height: SPMSTheme.spacingL),

                // Terms Checkbox
                Row(
                  children: [
                    Checkbox(
                      value: _agreedToTerms,
                      onChanged: (value) => setState(
                          () => _agreedToTerms = value ?? false),
                      fillColor: MaterialStateProperty.resolveWith<Color>(
                          (states) => SPMSTheme.primaryColor),
                    ),
                    Expanded(
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: "I agree to the ",
                              style: SPMSTheme.bodySmall,
                            ),
                            TextSpan(
                              text: "Terms of Service",
                              style: SPMSTheme.bodySmall.copyWith(
                                color: SPMSTheme.primaryColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            TextSpan(
                              text: " and ",
                              style: SPMSTheme.bodySmall,
                            ),
                            TextSpan(
                              text: "Privacy Policy",
                              style: SPMSTheme.bodySmall.copyWith(
                                color: SPMSTheme.primaryColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: SPMSTheme.spacingXL),

                // Sign Up Button
                ElevatedButton(
                  onPressed: _isLoading ? null : () {
                    if (!_agreedToTerms) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('You must agree to the terms')),
                      );
                      return;
                    }
                    if (_formKey.currentState!.validate()) {
                      setState(() => _isLoading = true);
                      try {
                        // await AuthService.signUp(...);
                        // Navigator.pushReplacement(...);
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Signup failed: ${e.toString()}')),
                        );
                      } finally {
                        setState(() => _isLoading = false);
                      }
                    }
                  },
                  style: SPMSTheme.primaryButtonStyle,
                  child: _isLoading
                      ? CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        )
                      : Text("Create Account", style: SPMSTheme.labelLarge),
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
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}