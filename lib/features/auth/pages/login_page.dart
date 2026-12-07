import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:realtime_local_notif/features/announcement/pages/announcement_page.dart';
import '../../../core/enums/user_role.dart';
import '../providers/auth_provider.dart';
import '../widgets/login_form.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _goToAnnouncementPage() {
    final authProvider = context.read<AuthProvider>();
    final success = authProvider.login(_nameController.text);

    if (!success) {
      final errorMessage =
          authProvider.errorMessage ?? 'Nama tidak boleh kosong';
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(errorMessage)));
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const AnnouncementPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedRole = context.select<AuthProvider, UserRole>(
      (auth) => auth.role,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Login Sederhana')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: LoginForm(
          nameController: _nameController,
          selectedRole: selectedRole,
          onRoleChanged: (newRole) =>
              context.read<AuthProvider>().setRole(newRole),
          onSubmit: _goToAnnouncementPage,
        ),
      ),
    );
  }
}
