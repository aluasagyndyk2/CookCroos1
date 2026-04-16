import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../models/auth.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  void _showLogoutDialog(BuildContext context, AuthManager auth) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Log Out'),
        content: const Text('Are you sure you want to log out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () async {
              await auth.signOut();
              if (dialogContext.mounted) {
                Navigator.pop(dialogContext);
                context.go('/login');
              }
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Log Out'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthManager>(context);
    final user = auth.currentUser;
    const Color babyBlue = Color(0xFF89CFF0);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF89CFF0), Color(0xFFA8E6CF)],
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 90,
                        height: 90,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              blurRadius: 20,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            user?.name.isNotEmpty == true ? user!.name[0].toUpperCase() : '?',
                            style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Color(0xFF89CFF0)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        user?.name ?? 'Guest',
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        user?.email ?? 'No email',
                        style: const TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Stats Card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          babyBlue.withValues(alpha: 0.1),
                          Colors.white,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildStatItem('1250', 'Points', babyBlue),
                        Container(width: 1, height: 40, color: Colors.grey[300]),
                        _buildStatItem('24', 'Orders', babyBlue),
                        Container(width: 1, height: 40, color: Colors.grey[300]),
                        _buildStatItem('3', 'Reviews', babyBlue),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Menu Card
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    child: Column(
                      children: [
                        _buildMenuItem(Icons.person_outline, 'Profile Settings', () {}, babyBlue),
                        _buildDivider(),
                        _buildMenuItem(Icons.notifications, 'Notifications', () {}, babyBlue),
                        _buildDivider(),
                        _buildMenuItem(Icons.payment, 'Payment Methods', () {}, babyBlue),
                        _buildDivider(),
                        _buildMenuItem(Icons.security, 'Privacy & Security', () {}, babyBlue),
                        _buildDivider(),
                        _buildMenuItem(Icons.help, 'Help Center', () {}, babyBlue),
                        _buildDivider(),
                        _buildMenuItem(Icons.logout, 'Log Out', () => _showLogoutDialog(context, auth), babyBlue, isLogout: true),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text('Version 1.0.0', style: TextStyle(color: Colors.grey[400], fontSize: 12)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label, Color babyBlue) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: babyBlue)),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
      ],
    );
  }

  Widget _buildMenuItem(IconData icon, String title, VoidCallback onTap, Color babyBlue, {bool isLogout = false}) {
    return ListTile(
      leading: Icon(icon, color: isLogout ? Colors.red : babyBlue, size: 24),
      title: Text(title, style: TextStyle(color: isLogout ? Colors.red : Colors.black87, fontWeight: FontWeight.w500)),
      trailing: Icon(Icons.chevron_right, color: isLogout ? Colors.red : Colors.grey[400]),
      onTap: onTap,
    );
  }

  Widget _buildDivider() => Divider(height: 1, color: Colors.grey[200], indent: 16, endIndent: 16);
}