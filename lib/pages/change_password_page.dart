import 'package:flutter/material.dart';
import 'package:ui_ecommerce/ui/theme/app_theme.dart';
import 'package:ui_ecommerce/services/user_manager.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _oldPassController = TextEditingController();
  final _newPassController = TextEditingController();
  final _confirmPassController = TextEditingController();

  bool _obscureOld = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;
  // old password is managed by UserService

  // Password strength
  int _getStrength(String pw) {
    int score = 0;
    if (pw.length >= 6) score++;
    if (pw.length >= 10) score++;
    if (RegExp(r'[A-Z]').hasMatch(pw)) score++;
    if (RegExp(r'[0-9]').hasMatch(pw)) score++;
    if (RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(pw)) score++;
    return score;
  }

  String _getStrengthLabel(int score) {
    if (score <= 1) return 'Weak';
    if (score <= 3) return 'Medium';
    return 'Strong';
  }

  Color _getStrengthColor(int score) {
    if (score <= 1) return AppTheme.error;
    if (score <= 3) return AppTheme.warning;
    return AppTheme.success;
  }

  @override
  void dispose() {
    _oldPassController.dispose();
    _newPassController.dispose();
    _confirmPassController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.scaffoldBg,
      appBar: AppBar(
        backgroundColor: AppTheme.surfaceWhite,
        foregroundColor: AppTheme.onSurface,
        elevation: 0,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(color: AppTheme.primaryContainer, borderRadius: BorderRadius.circular(AppTheme.radiusMd)),
            child: const Icon(Icons.arrow_back, color: AppTheme.primary, size: 20),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Change Password',
          style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.onSurface),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(AppTheme.space5),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header icon
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: AppTheme.heroGradient,
                      borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                      boxShadow: AppTheme.shadow2,
                    ),
                    child: const Icon(Icons.lock_reset, color: Colors.white, size: 40),
                  ),
                ),
                SizedBox(height: AppTheme.space5),
                const Text(
                  'Create a strong password to keep your account safe.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13, color: AppTheme.onSurfaceMuted),
                ),
                SizedBox(height: AppTheme.space5),
                // Old password
                _buildPasswordField(
                  controller: _oldPassController,
                  label: 'Current Password',
                  hintText: 'Enter current password',
                  obscureText: _obscureOld,
                  onToggle: () => setState(() => _obscureOld = !_obscureOld),
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Current password is required';
                    final user = UserService();
                    if (v != user.currentPassword) return 'Password is incorrect';
                    return null;
                  },
                ),
                SizedBox(height: AppTheme.space4),
                // New password
                _buildPasswordField(
                  controller: _newPassController,
                  label: 'New Password',
                  hintText: 'Enter new password',
                  obscureText: _obscureNew,
                  onToggle: () => setState(() => _obscureNew = !_obscureNew),
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'New password is required';
                    if (v.length < 6) return 'Min 6 characters';
                    return null;
                  },
                  showStrength: true,
                ),
                SizedBox(height: AppTheme.space4),
                // Confirm password
                _buildPasswordField(
                  controller: _confirmPassController,
                  label: 'Confirm New Password',
                  hintText: 'Confirm your new password',
                  obscureText: _obscureConfirm,
                  onToggle: () => setState(() => _obscureConfirm = !_obscureConfirm),
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Please confirm your password';
                    if (v != _newPassController.text) return 'Passwords do not match';
                    return null;
                  },
                ),
                SizedBox(height: AppTheme.space6),
                // Save button
                Container(
                  decoration: BoxDecoration(
                    gradient: AppTheme.buttonGradient,
                    borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                    boxShadow: AppTheme.shadow2,
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () async {
                        if (!_formKey.currentState!.validate()) return;
                        final navigator = Navigator.of(context);
                        final messenger = ScaffoldMessenger.of(context);
                        final user = UserService();
                        final result = await user.changePassword(_oldPassController.text, _newPassController.text);
                        if (!mounted) return;
                        if (result) {
                          navigator.pop();
                          messenger.showSnackBar(
                            SnackBar(
                              content: const Row(children: [Icon(Icons.check_circle, color: Colors.white), SizedBox(width: 8), Text('Password updated!')],),
                              backgroundColor: AppTheme.success,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.radiusMd)),
                            ),
                          );
                        } else {
                          messenger.showSnackBar(
                            const SnackBar(content: Text('Current password is incorrect'), backgroundColor: AppTheme.error),
                          );
                        }
                      },
                      borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        alignment: Alignment.center,
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.save, color: Colors.white, size: 18),
                            SizedBox(width: 8),
                            Text('Save Password', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: AppTheme.space5),
                // Security tips
                Container(
                  padding: EdgeInsets.all(AppTheme.space4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEEF2FF),
                    borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                    border: Border.all(color: AppTheme.primaryContainer),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.lightbulb, color: AppTheme.primary, size: 18),
                          SizedBox(width: 8),
                          Text('Security Tips', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.onSurface)),
                        ],
                      ),
                      SizedBox(height: AppTheme.space3),
                      _tipItem('Use at least 6 characters'),
                      _tipItem('Mix uppercase and lowercase letters'),
                      _tipItem('Add numbers or special characters'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String label,
    required String hintText,
    required bool obscureText,
    required VoidCallback onToggle,
    required String? Function(String?)? validator,
    bool showStrength = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppTheme.onSurface)),
        SizedBox(height: AppTheme.space2),
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          validator: validator,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: const TextStyle(color: AppTheme.divider),
            filled: true,
            fillColor: AppTheme.surfaceWhite,
            suffixIcon: IconButton(
              icon: Icon(obscureText ? Icons.visibility_off : Icons.visibility, color: AppTheme.onSurfaceMuted),
              onPressed: onToggle,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              borderSide: const BorderSide(color: AppTheme.divider),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              borderSide: const BorderSide(color: AppTheme.divider),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              borderSide: const BorderSide(color: AppTheme.primary, width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              borderSide: const BorderSide(color: AppTheme.error),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              borderSide: const BorderSide(color: AppTheme.error, width: 2),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
        if (showStrength && controller.text.isNotEmpty) ...[
          SizedBox(height: AppTheme.space2),
          _buildStrengthIndicator(_getStrength(controller.text)),
        ],
      ],
    );
  }

  Widget _buildStrengthIndicator(int score) {
    final label = _getStrengthLabel(score);
    final color = _getStrengthColor(score);
    return Row(
      children: [
        Expanded(
          flex: score,
          child: Container(height: 4, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
        ),
        Expanded(
          flex: 5 - score,
          child: ClipRRect(
            borderRadius: BorderRadius.only(bottomRight: Radius.circular(2)),
            child: Container(height: 4, color: AppTheme.divider),
          ),
        ),
        SizedBox(width: AppTheme.space2),
        Text(label, style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _tipItem(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppTheme.space2),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: AppTheme.success, size: 16),
          SizedBox(width: AppTheme.space2),
          Text(text, style: const TextStyle(fontSize: 12, color: AppTheme.onSurfaceMuted)),
        ],
      ),
    );
  }
}
