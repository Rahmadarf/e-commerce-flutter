import 'package:flutter/material.dart';
import 'package:ui_ecommerce/ui/theme/app_theme.dart';
import 'package:ui_ecommerce/services/user_manager.dart';

final _formKey = GlobalKey<FormState>();
final TextEditingController _usernameController = TextEditingController();
final TextEditingController _emailController = TextEditingController();
final TextEditingController _passwordController = TextEditingController();

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  bool isPasswordVisible = true;
  bool _agreeTerms = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppTheme.bodyGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: AppTheme.space6),
              child: Column(
                children: [
                  SizedBox(height: AppTheme.space6),
                  // Back button + Title
                  Row(
                    children: [
                      InkWell(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppTheme.surfaceWhite,
                            borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                            boxShadow: AppTheme.shadow1,
                          ),
                          child: const Icon(Icons.arrow_back, color: AppTheme.primary, size: 20),
                        ),
                      ),
                      const Spacer(),
                      const Text(
                        'Create Account',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.onSurface),
                      ),
                      const Spacer(),
                      SizedBox(width: 48),
                    ],
                  ),
                  SizedBox(height: AppTheme.space5),
                  // Form Card
                  Container(
                    padding: EdgeInsets.all(AppTheme.space5),
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceWhite,
                      borderRadius: BorderRadius.circular(AppTheme.radiusXl),
                      boxShadow: AppTheme.shadow2,
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _regField(
                            controller: _usernameController,
                            label: 'Full Name',
                            icon: Icons.person_outline,
                            validator: (v) {
                              if (v == null || v.isEmpty) return 'Name is required';
                              if (v.length < 3) return 'Min 3 characters';
                              return null;
                            },
                          ),
                          SizedBox(height: AppTheme.space3),
                          _regField(
                            controller: _emailController,
                            label: 'Email',
                            icon: Icons.email_outlined,
                            validator: (v) {
                              if (v == null || v.isEmpty) return 'Email is required';
                              if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(v)) return 'Invalid email';
                              return null;
                            },
                          ),
                          SizedBox(height: AppTheme.space3),
                          _regField(
                            controller: _passwordController,
                            label: 'Password',
                            icon: Icons.lock_outline,
                            obscureText: isPasswordVisible,
                            suffixIcon: IconButton(
                              icon: Icon(isPasswordVisible ? Icons.visibility_off : Icons.visibility, color: AppTheme.onSurfaceMuted),
                              onPressed: () => setState(() => isPasswordVisible = !isPasswordVisible),
                            ),
                            validator: (v) {
                              if (v == null || v.isEmpty) return 'Password is required';
                              if (v.length < 6) return 'Min 6 characters';
                              return null;
                            },
                          ),
                          SizedBox(height: AppTheme.space4),
                          // Terms
                          Row(
                            children: [
                              SizedBox(
                                width: 20,
                                height: 20,
                                child: Checkbox(
                                  value: _agreeTerms,
                                  activeColor: AppTheme.primary,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                                  onChanged: (v) => setState(() => _agreeTerms = v ?? false),
                                ),
                              ),
                              SizedBox(width: AppTheme.space2),
                              Expanded(
                                child: Text(
                                  'I agree to the Terms of Service and Privacy Policy',
                                  style: TextStyle(fontSize: 12, color: AppTheme.onSurfaceMuted),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: AppTheme.space5),
                          // Register button
                          _buildGradientButton(
                            label: 'Create Account',
                            onTap: () async {
                              if (_formKey.currentState!.validate() && _agreeTerms) {
                                final user = UserService();
                                final name = _usernameController.text.trim();
                                final email = _emailController.text.trim();
                                final password = _passwordController.text;
                                final registerNav = Navigator.of(context);
                                showDialog(context: context, barrierDismissible: false, builder: (_) => const Center(child: CircularProgressIndicator()));
                                await Future.delayed(const Duration(milliseconds: 1000));
                                if (!mounted) return;
                                registerNav.pop();
                                _doRegister(user, name, email, password);
                              } else if (!_agreeTerms) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Please agree to terms'), backgroundColor: AppTheme.error),
                                );
                              }
                            },
                          ),
                          SizedBox(height: AppTheme.space4),
                          _buildSocialDivider(),
                          SizedBox(height: AppTheme.space3),
                          _buildSocialButtons(),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: AppTheme.space6),
                  // Login link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Already have an account? ", style: TextStyle(color: AppTheme.onSurfaceMuted, fontSize: 14)),
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Sign In', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold, fontSize: 14)),
                      ),
                    ],
                  ),
                  SizedBox(height: AppTheme.space4),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _doRegister(UserService user, String name, String email, String password) {
    if (!mounted) return;
    user.register(name, email, password);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Account created! Welcome, $name'), backgroundColor: AppTheme.success),
    );
    Navigator.pushReplacementNamed(context, 'AccountPage');
  }

  Widget _regField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscureText = false,
    Widget? suffixIcon,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: AppTheme.onSurfaceMuted, fontSize: 13),
        prefixIcon: Icon(icon, color: AppTheme.primary, size: 20),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: AppTheme.scaffoldBg,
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
    );
  }

  Widget _buildGradientButton({required String label, required VoidCallback onTap}) {
    return Container(
      decoration: BoxDecoration(
        gradient: AppTheme.buttonGradient,
        borderRadius: BorderRadius.circular(AppTheme.radiusFull),
        boxShadow: AppTheme.shadow2,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppTheme.radiusFull),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 16),
            alignment: Alignment.center,
            child: const Text(
              'Create Account',
              style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 0.5),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSocialDivider() {
    return Row(
      children: [
        const Expanded(child: Divider(color: AppTheme.divider)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppTheme.space3),
          child: const Text('or sign up with', style: TextStyle(color: AppTheme.onSurfaceMuted, fontSize: 12)),
        ),
        const Expanded(child: Divider(color: AppTheme.divider)),
      ],
    );
  }

  Widget _buildSocialButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _socialButton(Icons.g_mobiledata, 'Google'),
        SizedBox(width: AppTheme.space4),
        _socialButton(Icons.apple, 'Apple'),
      ],
    );
  }

  Widget _socialButton(IconData icon, String label) {
    return InkWell(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppTheme.surfaceWhite,
          borderRadius: BorderRadius.circular(AppTheme.radiusMd),
          border: Border.all(color: AppTheme.divider),
          boxShadow: AppTheme.shadow1,
        ),
        child: Icon(icon, size: 24, color: AppTheme.onSurface),
      ),
    );
  }
}
