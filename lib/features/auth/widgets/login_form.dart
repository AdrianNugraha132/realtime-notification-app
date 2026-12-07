import 'package:flutter/material.dart';
import '../../../core/enums/user_role.dart';
import 'role_selector.dart';

class LoginForm extends StatelessWidget {
  final TextEditingController nameController;
  final UserRole selectedRole;
  final ValueChanged<UserRole> onRoleChanged;
  final VoidCallback onSubmit;

  const LoginForm({
    super.key,
    required this.nameController,
    required this.selectedRole,
    required this.onRoleChanged,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: nameController,
          decoration: const InputDecoration(
            labelText: 'Nama Anda',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        RoleSelector(selectedRole: selectedRole, onRoleChanged: onRoleChanged),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: onSubmit,
            child: const Text('Masuk'),
          ),
        ),
      ],
    );
  }
}
