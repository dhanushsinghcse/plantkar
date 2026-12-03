import 'package:flutter/material.dart';
import '../services/api_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _loc = TextEditingController();
  String _email = '';
  String _type = 'Local Farmer';
  bool _loading = true, _saving = false;
  static const types = ['Local Farmer', 'Small-scale Farmer', 'Home Grower'];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final r = await ApiService.getProfile();
    if (!mounted) return;
    if (r.success) {
      final u = r.data['user'];
      _name.text = u['full_name'] ?? '';
      _phone.text = u['phone'] ?? '';
      _loc.text = u['location'] ?? '';
      _email = u['email'] ?? '';
      _type = types.contains(u['user_type']) ? u['user_type'] : types.first;
    }
    setState(() => _loading = false);
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    final r = await ApiService.updateProfile({
      'full_name': _name.text.trim(),
      'phone': _phone.text.trim(),
      'location': _loc.text.trim(),
      'user_type': _type,
    });
    if (!mounted) return;
    setState(() => _saving = false);
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(r.success ? 'Profile updated' : r.message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(padding: const EdgeInsets.all(24), children: [
              const CircleAvatar(
                  radius: 48,
                  backgroundColor: Color(0xFF2E7D32),
                  child: Icon(Icons.person, size: 56, color: Colors.white)),
              const SizedBox(height: 8),
              Center(child: Text(_email, style: const TextStyle(color: Colors.grey))),
              const SizedBox(height: 20),
              TextField(controller: _name, decoration: const InputDecoration(labelText: 'Full name')),
              const SizedBox(height: 14),
              TextField(
                  controller: _phone,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(labelText: 'Phone')),
              const SizedBox(height: 14),
              TextField(controller: _loc, decoration: const InputDecoration(labelText: 'Village / City')),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                value: _type,
                decoration: const InputDecoration(labelText: 'I am a'),
                items: types.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                onChanged: (v) => setState(() => _type = v!),
              ),
              const SizedBox(height: 22),
              SizedBox(
                height: 50,
                child: FilledButton(
                  onPressed: _saving ? null : _save,
                  child: _saving
                      ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2))
                      : const Text('Save changes', style: TextStyle(fontSize: 17)),
                ),
              ),
            ]),
    );
  }
}
