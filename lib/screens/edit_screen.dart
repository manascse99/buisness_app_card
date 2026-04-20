import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../models/user_model.dart';

class EditScreen extends StatefulWidget {
  final UserModel user;

  const EditScreen({super.key, required this.user});

  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  late TextEditingController _nameCtrl;
  late TextEditingController _titleCtrl;
  late TextEditingController _companyCtrl;
  late TextEditingController _phoneCtrl;
  late TextEditingController _emailCtrl;
  late TextEditingController _websiteCtrl;
  late TextEditingController _addressCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.user.name);
    _titleCtrl = TextEditingController(text: widget.user.title);
    _companyCtrl = TextEditingController(text: widget.user.company);
    _phoneCtrl = TextEditingController(text: widget.user.phone);
    _emailCtrl = TextEditingController(text: widget.user.email);
    _websiteCtrl = TextEditingController(text: widget.user.website);
    _addressCtrl = TextEditingController(text: widget.user.address);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _titleCtrl.dispose();
    _companyCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    _websiteCtrl.dispose();
    _addressCtrl.dispose();
    super.dispose();
  }

  void _save() {
    final updated = widget.user.copyWith(
      name: _nameCtrl.text.trim(),
      title: _titleCtrl.text.trim(),
      company: _companyCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      website: _websiteCtrl.text.trim(),
      address: _addressCtrl.text.trim(),
    );
    Navigator.pop(context, updated);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF07050E) : const Color(0xFFF8F7FA),
      appBar: AppBar(
        backgroundColor: isDark ? const Color(0xFF0B081A) : Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(LucideIcons.chevronLeft, color: cs.primary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Edit Profile',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: isDark ? Colors.white : const Color(0xFF1A1040),
            fontSize: 18,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: TextButton.icon(
              onPressed: _save,
              icon: const Icon(LucideIcons.checkCircle, size: 18),
              label: const Text('Save', style: TextStyle(fontWeight: FontWeight.w700)),
              style: TextButton.styleFrom(foregroundColor: cs.primary),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        children: [
          // ── Avatar section ────────────────────────────────────────
          Center(
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: cs.primary, width: 2.5),
                    boxShadow: [
                      BoxShadow(
                        color: cs.primary.withOpacity(0.25),
                        blurRadius: 18,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: CircleAvatar(
                    radius: 48,
                    backgroundColor: cs.primary.withOpacity(0.15),
                    child: Text(
                      _nameCtrl.text.isNotEmpty
                          ? _nameCtrl.text[0].toUpperCase()
                          : '?',
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: cs.primary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(LucideIcons.camera, size: 16),
                  label: const Text('Change Photo'),
                  style: TextButton.styleFrom(foregroundColor: cs.primary),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          // ── Form fields ───────────────────────────────────────────
          _sectionLabel('Basic Info', isDark),
          const SizedBox(height: 12),
          _field(controller: _nameCtrl, label: 'Full Name', icon: LucideIcons.user, isDark: isDark, cs: cs),
          _field(controller: _titleCtrl, label: 'Job Title / Designation', icon: LucideIcons.briefcase, isDark: isDark, cs: cs),
          _field(controller: _companyCtrl, label: 'Company Name', icon: LucideIcons.building, isDark: isDark, cs: cs),

          const SizedBox(height: 8),
          _sectionLabel('Contact', isDark),
          const SizedBox(height: 12),
          _field(controller: _phoneCtrl, label: 'Phone Number', icon: LucideIcons.phone, isDark: isDark, cs: cs, keyboard: TextInputType.phone),
          _field(controller: _emailCtrl, label: 'Email Address', icon: LucideIcons.mail, isDark: isDark, cs: cs, keyboard: TextInputType.emailAddress),

          const SizedBox(height: 8),
          _sectionLabel('Optional', isDark),
          const SizedBox(height: 12),
          _field(controller: _websiteCtrl, label: 'Website', icon: LucideIcons.globe, isDark: isDark, cs: cs, keyboard: TextInputType.url),
          _field(controller: _addressCtrl, label: 'Address', icon: LucideIcons.mapPin, isDark: isDark, cs: cs, maxLines: 2),

          const SizedBox(height: 32),

          // ── Save button ───────────────────────────────────────────
          SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton.icon(
              onPressed: _save,
              icon: const Icon(LucideIcons.checkCircle),
              label: const Text(
                'Save Changes',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: cs.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 6,
                shadowColor: cs.primary.withOpacity(0.45),
              ),
            ),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _sectionLabel(String text, bool isDark) {
    return Text(
      text.toUpperCase(),
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.8,
        color: isDark ? Colors.white38 : Colors.black38,
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required bool isDark,
    required ColorScheme cs,
    TextInputType keyboard = TextInputType.text,
    int maxLines = 1,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        keyboardType: keyboard,
        maxLines: maxLines,
        style: TextStyle(
          color: isDark ? Colors.white : const Color(0xFF1A1040),
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(
            color: isDark ? Colors.white54 : Colors.black45,
            fontSize: 13,
          ),
          prefixIcon: Icon(icon, color: cs.primary, size: 20),
          filled: true,
          fillColor: isDark
              ? Colors.white.withOpacity(0.06)
              : Colors.white,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: isDark ? Colors.white12 : Colors.black12,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: cs.primary, width: 1.8),
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 14),
        ),
        onChanged: (_) => setState(() {}), // live avatar initial update
      ),
    );
  }
}
