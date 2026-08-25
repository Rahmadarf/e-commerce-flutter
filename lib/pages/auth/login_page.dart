import 'package:flutter/material.dart';
import 'package:ui_ecommerce/ui/theme/app_theme.dart';
import 'package:ui_ecommerce/services/user_manager.dart';

final _formKey = GlobalKey<FormState>();
final TextEditingController _emailController = TextEditingController();
final TextEditingController _passwordController = TextEditingController();

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isPasswordVisible = true;
  bool _rememberMe = false;

  @override
  void dispose() {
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
                  SizedBox(height: AppTheme.space8),
                  // Logo + Title
                  _buildLogoSection(),
                  SizedBox(height: AppTheme.space8),
                  // Form Card
                  Container(
                    padding: EdgeInsets.all(AppTheme.space6),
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
                          // Email
                          _buildTextField(
                            controller: _emailController,
                            label: 'Email',
                            icon: Icons.email_outlined,
                            hintText: 'Enter your email',
                            validator: (v) {
                              if (v == null || v.isEmpty) return 'Email is required';
                              if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(v)) return 'Invalid email';
                              return null;
                            },
                          ),
                          SizedBox(height: AppTheme.space4),
                          // Password
                          _buildTextField(
                            controller: _passwordController,
                            label: 'Password',
                            icon: Icons.lock_outline,
                            hintText: 'Enter your password',
                            obscureText: isPasswordVisible,
                            suffixIcon: IconButton(
                              icon: Icon(
                                isPasswordVisible ? Icons.visibility_off : Icons.visibility,
                                color: AppTheme.onSurfaceMuted,
                              ),
                              onPressed: () => setState(() => isPasswordVisible = !isPasswordVisible),
                            ),
                            validator: (v) {
                              if (v == null || v.isEmpty) return 'Password is required';
                              if (v.length < 6) return 'Min 6 characters';
                              return null;
                            },
                          ),
                          SizedBox(height: AppTheme.space3),
                          // Remember me + Forgot
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: Checkbox(
                                      value: _rememberMe,
                                      activeColor: AppTheme.primary,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                                      onChanged: (v) => setState(() => _rememberMe = v ?? false),
                                    ),
                                  ),
                                  SizedBox(width: AppTheme.space2),
                                  const Text('Remember me', style: TextStyle(fontSize: 13, color: AppTheme.onSurfaceMuted)),
                                ],
                              ),
                              TextButton(
                                onPressed: () {},
                                child: const Text('Forgot password?', style: TextStyle(color: AppTheme.primary, fontSize: 13)),
                              ),
                            ],
                          ),
                          SizedBox(height: AppTheme.space5),
                          // Login button
                          _buildGradientButton(
                            label: 'Sign In',
                            onTap: () async {
                              if (!_formKey.currentState!.validate()) return;
                              final user = UserService();
                              final email = _emailController.text.trim();
                              final password = _passwordController.text;
                              final navigator = Navigator.of(context);
                              showDialog(context: context, barrierDismissible: false, builder: (_) => const Center(child: CircularProgressIndicator()));
                              await Future.delayed(const Duration(milliseconds: 1000));
                              if (!mounted) return;
                              navigator.pop();
                              _doLogin(user, email, password);
                            },
                          ),
                          SizedBox(height: AppTheme.space4),
                          // Social login
                          _buildSocialDivider(),
                          SizedBox(height: AppTheme.space3),
                          _buildSocialButtons(),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: AppTheme.space6),
                  // Sign up link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Don't have an account? ", style: TextStyle(color: AppTheme.onSurfaceMuted, fontSize: 14)),
                      TextButton(
                        onPressed: () => Navigator.pushNamed(context, 'RegisterPage'),
                        child: const Text('Sign Up', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold, fontSize: 14)),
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

  void _doLogin(UserService user, String email, String password) {
    if (!mounted) return;
    if (password == user.currentPassword || password == 'admin') {
      user.login(email, password);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Welcome back, ${email.split('@').first}!'), backgroundColor: AppTheme.success),
      );
      Navigator.pushReplacementNamed(context, 'AccountPage');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Wrong password. Hint: admin'), backgroundColor: AppTheme.error),
      );
    }
  }

  Widget _buildLogoSection() {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            gradient: AppTheme.heroGradient,
            borderRadius: BorderRadius.circular(AppTheme.radiusFull),
            boxShadow: AppTheme.shadow2,
          ),
          child: const Icon(Icons.shopping_bag, color: Colors.white, size: 40),
        ),
        SizedBox(height: AppTheme.space3),
        const Text(
          'EcoGlobal',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppTheme.onSurface),
        ),
        const SizedBox(height: 4),
        Text(
          'Welcome back! Sign in to continue',
          style: TextStyle(fontSize: 14, color: AppTheme.onSurfaceMuted),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String hintText,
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
        hintText: hintText,
        hintStyle: const TextStyle(color: AppTheme.divider),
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
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.login, color: Colors.white, size: 18),
                SizedBox(width: AppTheme.space2),
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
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
          child: const Text('or continue with', style: TextStyle(color: AppTheme.onSurfaceMuted, fontSize: 12)),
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
