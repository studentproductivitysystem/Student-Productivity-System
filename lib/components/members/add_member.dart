import 'package:flutter/material.dart';
import 'package:spms_app/theme.dart';

class AddMemberForm extends StatelessWidget {
  final TextEditingController emailController;
  final VoidCallback onAddPressed;

  const AddMemberForm({
    super.key,
    required this.emailController,
    required this.onAddPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text("Add Member", style: SPMSTheme.headingSmall),
        const SizedBox(height: SPMSTheme.spacingM),
        TextFormField(
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: SPMSTheme.inputDecoration.copyWith(
            labelText: "Email*",
            prefixIcon: const Icon(Icons.email_outlined),
          ),
          validator: (value) => 
              value?.isEmpty ?? true ? 'Enter a valid email' : null,
        ),
        const SizedBox(height: SPMSTheme.spacingL),
        ElevatedButton(
          onPressed: onAddPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: SPMSTheme.membersAccent,
            minimumSize: const Size(double.infinity, 48),
          ),
          child: const Text("Add", style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}