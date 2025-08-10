import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spms_app/theme.dart';

// Providers
final selectedMembersProvider = StateProvider<Set<String>>((ref) => {});
final selectedSubjectProvider = StateProvider<String?>((ref) => null);

class AddProjectScreen extends ConsumerStatefulWidget {
  final List<String> subjects;
  final List<String> teamMembers;
  final Function(Map<String, dynamic>) onSubmit;

  const AddProjectScreen({
    super.key,
    required this.subjects,
    required this.teamMembers,
    required this.onSubmit,
  });

  @override
  ConsumerState<AddProjectScreen> createState() => _AddProjectScreenState();
}

class _AddProjectScreenState extends ConsumerState<AddProjectScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selectedSubject = ref.watch(selectedSubjectProvider);
    final selectedMembers = ref.watch(selectedMembersProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: SPMSTheme.surfaceColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("New Project", style: SPMSTheme.headingMedium),
      ),
      backgroundColor: SPMSTheme.primaryBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(SPMSTheme.spacingXL),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Project Name
                TextFormField(
                  controller: _nameController,
                  decoration: SPMSTheme.inputDecoration.copyWith(
                    labelText: "Project Name*",
                    prefixIcon: const Icon(Icons.work_outline),
                  ),
                  validator: (value) =>
                      value?.isEmpty ?? true ? 'Required' : null,
                ),
                const SizedBox(height: SPMSTheme.spacingXL),

                // Project Description
                TextFormField(
                  controller: _descController,
                  maxLines: 3,
                  decoration: SPMSTheme.inputDecoration.copyWith(
                    labelText: "Description",
                    prefixIcon: const Icon(Icons.description_outlined),
                  ),
                ),
                const SizedBox(height: SPMSTheme.spacingXL),

                // Subject Dropdown (using native Flutter widget)
                DropdownButtonFormField<String>(
                  decoration: SPMSTheme.inputDecoration.copyWith(
                    labelText: "Related Subject*",
                    prefixIcon: const Icon(Icons.subject_outlined),
                  ),
                  isExpanded: true,
                  hint: Text("Select subject", style: SPMSTheme.bodyMedium),
                  items: widget.subjects
                      .map((subject) => DropdownMenuItem(
                            value: subject,
                            child: Text(subject),
                          ))
                      .toList(),
                  value: selectedSubject,
                  validator: (value) => value == null ? 'Required' : null,
                  onChanged: (value) =>
                      ref.read(selectedSubjectProvider.notifier).state = value,
                ),
                const SizedBox(height: SPMSTheme.spacingXL),

                // Team Members Selection - New Implementation
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        left: SPMSTheme.spacingM, 
                        bottom: SPMSTheme.spacingS
                      ),
                      child: Text(
                        "Team Members (${selectedMembers.length})",
                        style: SPMSTheme.labelLarge,
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: SPMSTheme.dividerColor),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      height: 200, // Fixed height
                      child: ListView.builder(
                        itemCount: widget.teamMembers.length,
                        itemBuilder: (context, index) {
                          final member = widget.teamMembers[index];
                          return CheckboxListTile(
                            title: Text(member, style: SPMSTheme.bodyMedium),
                            value: selectedMembers.contains(member),
                            activeColor: SPMSTheme.projectsAccent,
                            onChanged: (value) {
                              ref.read(selectedMembersProvider.notifier).update((state) {
                                if (value!) {
                                  return {...state, member};
                                } else {
                                  final newSet = Set<String>.from(state);
                                  newSet.remove(member);
                                  return newSet;
                                }
                              });
                            },
                            controlAffinity: ListTileControlAffinity.trailing,
                          );
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: SPMSTheme.spacingXL),

                // Submit Button
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      widget.onSubmit({
                        'title': _nameController.text,
                        'description': _descController.text,
                        'subject': selectedSubject,
                        'members': selectedMembers.toList(),
                        'status': 'Planning',
                        'createdAt': DateTime.now().toIso8601String(),
                      });
                      ref.invalidate(selectedMembersProvider);
                      Navigator.pop(context);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: SPMSTheme.projectsAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        vertical: SPMSTheme.spacingL),
                  ),
                  child: Text(
                    "Create Project",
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