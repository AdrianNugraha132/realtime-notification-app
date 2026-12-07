import 'package:flutter/material.dart';
import '../../../core/enums/user_role.dart';

class RoleSelector extends StatelessWidget {
  final UserRole selectedRole;
  final ValueChanged<UserRole> onRoleChanged;

  const RoleSelector({
    super.key,
    required this.selectedRole,
    required this.onRoleChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Pilih Mode:',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        RadioGroup<UserRole>(
          groupValue: selectedRole,
          onChanged: (UserRole? value) {
            if (value != null) {
              onRoleChanged(value);
            }
          },
          child: const Column(
            children: [
              RadioListTile<UserRole>(
                title: Text('Sebagai Pengirim (Sender)'),
                value: UserRole.sender,
              ),
              RadioListTile<UserRole>(
                title: Text('Sebagai Penerima (Receiver)'),
                value: UserRole.receiver,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
