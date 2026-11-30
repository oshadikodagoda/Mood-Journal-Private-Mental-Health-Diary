import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ShareAppScreen extends StatelessWidget {
  const ShareAppScreen({super.key});

  void _copyLink(BuildContext context) {
    Clipboard.setData(const ClipboardData(text: "https://moodjournal.app/download"));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("Link copied to clipboard!"),
        backgroundColor: Theme.of(context).colorScheme.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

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
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 24),

            // Title
            Text(
              "Share Mood Journal",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Invite a friend to start their own calm, private journal.",
              style: TextStyle(fontSize: 13, color: subtextColor, height: 1.4),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 28),

            // Share card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(isDark ? 0.2 : 0.05),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF2C2C2C) : const Color(0xFFE8F3E9),
                      shape: BoxShape.circle,
                    ),
                    child: const Center(child: Text('🌿', style: TextStyle(fontSize: 30))),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    "Mood Journal",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "moodjournal.app/download",
                    style: TextStyle(fontSize: 12, color: accentColor),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Share options
            Text(
              "Share via",
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: subtextColor),
            ),
            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildShareOption(
                  icon: Icons.copy_rounded,
                  label: "Copy link",
                  color: accentColor,
                  cardBg: cardBg,
                  textColor: textColor,
                  isDark: isDark,
                  onTap: () => _copyLink(context),
                ),
                _buildShareOption(
                  icon: Icons.message_rounded,
                  label: "Messages",
                  color: const Color(0xFF66BB6A),
                  cardBg: cardBg,
                  textColor: textColor,
                  isDark: isDark,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Opening Messages...")),
                    );
                  },
                ),
                _buildShareOption(
                  icon: Icons.email_rounded,
                  label: "Email",
                  color: const Color(0xFF42A5F5),
                  cardBg: cardBg,
                  textColor: textColor,
                  isDark: isDark,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Opening Email...")),
                    );
                  },
                ),
                _buildShareOption(
                  icon: Icons.more_horiz_rounded,
                  label: "Other",
                  color: const Color(0xFFAB47BC),
                  cardBg: cardBg,
                  textColor: textColor,
                  isDark: isDark,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Opening share sheet...")),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 40),

            // Back to About button
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: accentColor),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(26),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
              ),
              child: Text(
                "Back to About",
                style: TextStyle(
                  color: accentColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildShareOption({
    required IconData icon,
    required String label,
    required Color color,
    required Color cardBg,
    required Color textColor,
    required bool isDark,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 26),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: textColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
