import 'package:flutter/material.dart';
import 'package:spms_app/theme.dart';
import 'package:spms_app/components/projects/task_card.dart';
import 'package:intl/intl.dart';

class AddTaskDialog extends StatefulWidget {
  final List<String> projectMembers;
  final Function(Map<String, dynamic>) onSubmit;

  const AddTaskDialog({
    super.key,
    required this.projectMembers,
    required this.onSubmit,
  });

  @override
  State<AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  DateTime? _dueDate;
  final Map<String, bool> _selectedMembers = {};

  @override
  void initState() {
    super.initState();
    // Initialize all members as unselected
    for (var member in widget.projectMembers) {
      _selectedMembers[member] = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: SPMSTheme.surfaceColor,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: SPMSTheme.dividerColor,
          width: 1,
        ),
      ),
      insetPadding: const EdgeInsets.all(SPMSTheme.spacingXL),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 500,
          maxHeight: MediaQuery.of(context).size.height * 0.8,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(SPMSTheme.spacingXL),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  "Add New Task",
                  style: SPMSTheme.headingMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: SPMSTheme.spacingXL),

                // Task Name
                TextFormField(
                  controller: _nameController,
                  decoration: SPMSTheme.inputDecoration.copyWith(
                    labelText: "Task Name*",
                    prefixIcon: const Icon(Icons.task_outlined),
                  ),
                  validator: (value) =>
                      value?.isEmpty ?? true ? 'Required' : null,
                ),
                const SizedBox(height: SPMSTheme.spacingXL),

                // Due Date Picker
                InkWell(
                  onTap: () async {
                    final date = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2100),
                    );
                    if (date != null) {
                      setState(() {
                        _dueDate = date;
                      });
                    }
                  },
                  child: InputDecorator(
                    decoration: SPMSTheme.inputDecoration.copyWith(
                      labelText: "Due Date*",
                      prefixIcon: const Icon(Icons.calendar_today_outlined),
                    ),
                    child: Text(
                      _dueDate != null
                          ? DateFormat('MMM d, y').format(_dueDate!)
                          : "Select date",
                      style: SPMSTheme.bodyMedium,
                    ),
                  ),
                ),
                const SizedBox(height: SPMSTheme.spacingXL),

                // Member Selection
                Text(
                  "Assign to:",
                  style: SPMSTheme.labelMedium,
                ),
                const SizedBox(height: SPMSTheme.spacingS),
                ...widget.projectMembers.map((member) => CheckboxListTile(
                  title: Text(member),
                  value: _selectedMembers[member] ?? false,
                  onChanged: (value) {
                    setState(() {
                      _selectedMembers[member] = value ?? false;
                    });
                  },
                  controlAffinity: ListTileControlAffinity.leading,
                  contentPadding: EdgeInsets.zero,
                )),
                const SizedBox(height: SPMSTheme.spacingXL),

                // Submit Button
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate() && _dueDate != null) {
                      final selectedMembers = _selectedMembers.entries
                          .where((entry) => entry.value)
                          .map((entry) => entry.key)
                          .toList();

                      widget.onSubmit({
                        'name': _nameController.text,
                        'dueDate': _dueDate!.toIso8601String(),
                        'assignedTo': selectedMembers,
                      });
                      Navigator.pop(context);
                    } else if (_dueDate == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Please select a due date')),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: SPMSTheme.projectsAccent,
                    padding: const EdgeInsets.symmetric(
                        vertical: SPMSTheme.spacingL),
                  ),
                  child: Text(
                    "Create Task",
                    style: SPMSTheme.labelLarge.copyWith(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}