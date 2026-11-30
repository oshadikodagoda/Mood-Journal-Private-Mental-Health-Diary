import 'package:flutter/material.dart';
import 'privacy_policy_screen.dart';
import 'terms_of_use_screen.dart';
import 'rate_app_screen.dart';
import 'share_app_screen.dart';
import 'contact_support_screen.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final theme = Theme.of(context);
    final accentColor = theme.colorScheme.primary;
    final scaffoldBg = isDark ? const Color(0xFF121212) : const Color(0xFFFAF6EF);
    final cardBg = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black87;
    final subtextColor = isDark ? Colors.white60 : Colors.black54;

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        backgroundColor: scaffoldBg,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "About",
          style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 20),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          children: [
            const SizedBox(height: 10),
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF2C2C2C) : const Color(0xFFE8F3E9),
                shape: BoxShape.circle,
              ),
              child: const Center(child: Text('🌿', style: TextStyle(fontSize: 42))),
            ),
            const SizedBox(height: 16),
            Text("Mood Journal", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: textColor)),
            const SizedBox(height: 4),
            Text("Version 1.0.0 (Release Build)", style: TextStyle(fontSize: 13, color: subtextColor)),
            const SizedBox(height: 24),

            // Group 28 Team Credits Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(isDark ? 0.2 : 0.03), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.groups_outlined, color: accentColor, size: 22),
                      const SizedBox(width: 8),
                      Text("Project Team (Group 28)", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: textColor)),
                    ],
                  ),
                  const Divider(height: 20),
                  Text("• Dilrukshi R.T. (EG/2023/5565)", style: TextStyle(fontSize: 13, color: textColor)),
                  const SizedBox(height: 6),
                  Text("• Kodagoda O.D. (EG/2023/5683)", style: TextStyle(fontSize: 13, color: textColor)),
                  const SizedBox(height: 6),
                  Text("• Sewmini H.K.T. (EG/2023/5886)", style: TextStyle(fontSize: 13, color: textColor)),
                  const SizedBox(height: 12),
                  Text("Faculty of Engineering • University of Ruhuna", style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: subtextColor)),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Privacy-first badge
            Container(
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(isDark ? 0.2 : 0.03), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.shield_outlined, color: textColor, size: 22),
                    title: Text("Privacy-First & Offline", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: textColor)),
                    subtitle: Text("All journal data stored locally in SQLite", style: TextStyle(fontSize: 12, color: subtextColor)),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Legal & More section
            _buildSectionHeader("Legal & More", subtextColor),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(isDark ? 0.2 : 0.03), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: Column(
                children: [
                  // Privacy Policy
                  _buildAboutTile(
                    icon: Icons.privacy_tip_outlined,
                    title: "Privacy Policy",
                    textColor: textColor,
                    isDark: isDark,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PrivacyPolicyScreen())),
                  ),
                  Divider(height: 1, indent: 56, endIndent: 16, color: isDark ? Colors.white12 : Colors.black12),

                  // Terms of Use
                  _buildAboutTile(
                    icon: Icons.gavel_outlined,
                    title: "Terms of Use",
                    textColor: textColor,
                    isDark: isDark,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TermsOfUseScreen())),
                  ),
                  Divider(height: 1, indent: 56, endIndent: 16, color: isDark ? Colors.white12 : Colors.black12),

                  // Rate App
                  _buildAboutTile(
                    icon: Icons.star_outline_rounded,
                    title: "Rate Mood Journal",
                    textColor: textColor,
                    isDark: isDark,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RateAppScreen())),
                  ),
                  Divider(height: 1, indent: 56, endIndent: 16, color: isDark ? Colors.white12 : Colors.black12),

                  // Share with Friend
                  _buildAboutTile(
                    icon: Icons.share_outlined,
                    title: "Share with a Friend",
                    textColor: textColor,
                    isDark: isDark,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ShareAppScreen())),
                  ),
                  Divider(height: 1, indent: 56, endIndent: 16, color: isDark ? Colors.white12 : Colors.black12),

                  // Contact Support
                  _buildAboutTile(
                    icon: Icons.support_agent_outlined,
                    title: "Contact Support",
                    textColor: textColor,
                    isDark: isDark,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ContactSupportScreen())),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),
            Text(
              "\"A calmer mind builds a brighter tomorrow ✨\"",
              textAlign: TextAlign.center,
              style: TextStyle(fontStyle: FontStyle.italic, color: accentColor, fontSize: 14, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, Color color) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: color),
      ),
    );
  }

  Widget _buildAboutTile({
    required IconData icon,
    required String title,
    required Color textColor,
    required bool isDark,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: textColor, size: 22),
      title: Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: textColor)),
      trailing: Icon(Icons.chevron_right, color: isDark ? Colors.white38 : Colors.black38, size: 20),
      onTap: onTap,
    );
  }
}
