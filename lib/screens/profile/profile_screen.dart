import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/glass_app_bar.dart';
import '../../theme/app_theme.dart';
import '../../services/auth_service.dart';
import '../auth/sign_in_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);
    
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: GlassAppBar(
                title: 'Profile',
              ),
            ),
            
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // Profile Header
                  GlassCard(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 50,
                            backgroundColor: AppTheme.primaryOrange.withOpacity(0.1),
                            child: Text(
                              authService.currentUser?.name.substring(0, 1).toUpperCase() ?? 'U',
                              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                                color: AppTheme.primaryOrange,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            authService.currentUser?.name ?? 'User',
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            authService.currentUser?.email ?? 'user@example.com',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Settings
                  Text(
                    'Settings',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 12),
                  _buildSettingsItem(
                    context,
                    Icons.person_outline,
                    'Edit Profile',
                    () {},
                  ),
                  const SizedBox(height: 8),
                  _buildSettingsItem(
                    context,
                    Icons.notifications_outlined,
                    'Notifications',
                    () {},
                  ),
                  const SizedBox(height: 8),
                  _buildSettingsItem(
                    context,
                    Icons.language,
                    'Language',
                    () {},
                  ),
                  const SizedBox(height: 8),
                  _buildSettingsItem(
                    context,
                    Icons.help_outline,
                    'Help & Support',
                    () {},
                  ),
                  const SizedBox(height: 8),
                  _buildSettingsItem(
                    context,
                    Icons.privacy_tip_outlined,
                    'Privacy Policy',
                    () {},
                  ),
                  const SizedBox(height: 8),
                  _buildSettingsItem(
                    context,
                    Icons.description_outlined,
                    'Terms & Conditions',
                    () {},
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Logout
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        authService.signOut();
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(builder: (_) => const SignInScreen()),
                          (route) => false,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.errorRed,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('Logout'),
                    ),
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildSettingsItem(
    BuildContext context,
    IconData icon,
    String title,
    VoidCallback onTap,
  ) {
    return GlassCard(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(icon, color: AppTheme.textSecondary),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: AppTheme.textTertiary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
