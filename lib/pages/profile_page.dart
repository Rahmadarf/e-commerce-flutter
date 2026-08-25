import 'package:flutter/material.dart';
import 'package:ui_ecommerce/ui/theme/app_theme.dart';
import 'package:ui_ecommerce/services/user_manager.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late final nameController = TextEditingController(text: UserService().name.isEmpty ? 'Rahmad Arifin Susilo' : UserService().name);
  final emailController = TextEditingController(text: 'rahmadarifin@gmail.com');
  late final phoneController = TextEditingController(text: UserService().phone.isEmpty ? '+62 812 3456 7890' : UserService().phone);
  late final addressController = TextEditingController(text: UserService().address.isEmpty ? 'Jakarta, Indonesia' : UserService().address);

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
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
            decoration: BoxDecoration(
              color: AppTheme.primaryContainer,
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
            ),
            child: const Icon(Icons.arrow_back, color: AppTheme.primary, size: 20),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Edit Profile',
          style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.onSurface),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppTheme.space4),
            child: IconButton(
              icon: const Icon(Icons.check, color: AppTheme.primary, size: 24),
              onPressed: () {
                final messenger = ScaffoldMessenger.of(context);
                final navigator = Navigator.of(context);
                messenger.showSnackBar(
                  SnackBar(
                    content: const Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.white),
                        SizedBox(width: 8),
                        Text('Profile updated successfully!'),
                      ],
                    ),
                    backgroundColor: AppTheme.success,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                    ),
                  ),
                );
                Future.delayed(const Duration(milliseconds: 800), () {
                  navigator.pop();
                });
              },
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppTheme.space4),
          child: Column(
            children: [
              SizedBox(height: AppTheme.space5),
              // Avatar
              Center(
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppTheme.primary, width: 3),
                    boxShadow: AppTheme.shadow2,
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/A.png',
                      width: 96,
                      height: 96,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              SizedBox(height: AppTheme.space3),
              const Text(
                'Tap avatar to change photo',
                style: TextStyle(fontSize: 12, color: AppTheme.onSurfaceMuted),
              ),
              SizedBox(height: AppTheme.space6),
              // Name field
              _buildFieldCard(
                context,
                icon: Icons.person_outline,
                label: 'Full Name',
                controller: nameController,
              ),
              SizedBox(height: AppTheme.space3),
              // Email field
              _buildFieldCard(
                context,
                icon: Icons.email_outlined,
                label: 'Email',
                controller: emailController,
                readOnly: true,
              ),
              SizedBox(height: AppTheme.space3),
              // Phone field
              _buildFieldCard(
                context,
                icon: Icons.phone_outlined,
                label: 'Phone',
                controller: phoneController,
                keyboardType: TextInputType.phone,
              ),
              SizedBox(height: AppTheme.space3),
              // Address field
              _buildFieldCard(
                context,
                icon: Icons.location_on_outlined,
                label: 'Address',
                controller: addressController,
                maxLines: 3,
              ),
              SizedBox(height: AppTheme.space8),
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
                      final navigator = Navigator.of(context);
                      final messenger = ScaffoldMessenger.of(context);
                      final user = UserService();
                      await user.updateProfile(
                        nameController.text.trim(),
                        phoneController.text.trim(),
                        addressController.text.trim(),
                      );
                      if (!mounted) return;
                      navigator.pop();
                      messenger.showSnackBar(
                        SnackBar(
                          content: const Row(
                            children: [Icon(Icons.check_circle, color: Colors.white), SizedBox(width: 8), Text('Profile updated!')],
                          ),
                          backgroundColor: AppTheme.success,
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.radiusMd)),
                        ),
                      );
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
                          Text(
                            'Save Changes',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: AppTheme.space6),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFieldCard(
    BuildContext context, {
    required IconData icon,
    required String label,
    required TextEditingController controller,
    TextInputType? keyboardType,
    bool readOnly = false,
    int maxLines = 1,
  }) {
    return Container(
      padding: EdgeInsets.all(AppTheme.space4),
      decoration: BoxDecoration(
        color: AppTheme.surfaceWhite,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        boxShadow: AppTheme.shadow1,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppTheme.primary, size: 18),
              SizedBox(width: AppTheme.space2),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.onSurface,
                ),
              ),
            ],
          ),
          SizedBox(height: AppTheme.space2),
          TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            maxLines: maxLines,
            readOnly: readOnly,
            decoration: InputDecoration(
              hintText: 'Enter $label',
              hintStyle: const TextStyle(color: AppTheme.divider),
              filled: true,
              fillColor: readOnly ? AppTheme.scaffoldBg : AppTheme.surfaceWhite,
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
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
