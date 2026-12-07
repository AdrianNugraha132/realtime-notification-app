import 'package:flutter/material.dart';
import 'package:realtime_local_notif/features/announcement/pages/announcement_page.dart';
import '../../../core/enums/user_role.dart';
// import '../../announcement/pages/announcement_page.dart';
import '../widgets/login_form.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _nameController = TextEditingController();
  UserRole _role = UserRole.sender;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _goToAnnouncementPage() {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Nama tidak boleh kosong')));
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AnnouncementPage(userName: name, role: _role),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login Sederhana')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: LoginForm(
          nameController: _nameController,
          selectedRole: _role,
          onRoleChanged: (newRole) => setState(() => _role = newRole),
          onSubmit: _goToAnnouncementPage,
        ),
      ),
    );
  }
}
