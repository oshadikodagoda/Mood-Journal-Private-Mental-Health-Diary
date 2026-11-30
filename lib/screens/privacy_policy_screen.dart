import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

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
          "Privacy Policy",
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Info banner
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: accentColor.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: accentColor.withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  Icon(Icons.verified_user_outlined, color: accentColor, size: 22),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "Your journal is private by design. Your entries are never sent online.",
                      style: TextStyle(
                        fontSize: 13,
                        color: accentColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),
            Text(
              "Last updated: October 2026",
              style: TextStyle(fontSize: 11, color: subtextColor, fontStyle: FontStyle.italic),
            ),

            const SizedBox(height: 24),

            // Section: What we collect
            _buildSectionCard(
              cardBg: cardBg,
              isDark: isDark,
              title: "What we collect",
              icon: Icons.data_usage_outlined,
              textColor: textColor,
              subtextColor: subtextColor,
              content: "Mood Journal stores your moods, emotions, and journal entries. We don't collect your name, email, or any identifying information. All data remains completely private on your device.",
            ),

            const SizedBox(height: 16),

            // Section: Where it's stored
            _buildSectionCard(
              cardBg: cardBg,
              isDark: isDark,
              title: "Where it's stored",
              icon: Icons.phone_android_outlined,
              textColor: textColor,
              subtextColor: subtextColor,
              content: "All data is encrypted and kept on your device. Nothing leaves your phone unless you export it. We never upload your data to any server or cloud service.",
              isWarning: true,
              accentColor: accentColor,
            ),

            const SizedBox(height: 16),

            // Section: Analytics
            _buildSectionCard(
              cardBg: cardBg,
              isDark: isDark,
              title: "Analytics",
              icon: Icons.bar_chart_outlined,
              textColor: textColor,
              subtextColor: subtextColor,
              content: "Anonymous crash reports help us fix bugs. You can turn these off at any time from the app settings. We never track your journal content or mood data.",
            ),

            const SizedBox(height: 16),

            // Section: Your rights
            _buildSectionCard(
              cardBg: cardBg,
              isDark: isDark,
              title: "Your rights",
              icon: Icons.gavel_outlined,
              textColor: textColor,
              subtextColor: subtextColor,
              content: "Export or permanently delete all your data at any time from Settings → Data. Your data, your control. We comply with applicable data protection regulations.",
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard({
    required Color cardBg,
    required bool isDark,
    required String title,
    required IconData icon,
    required Color textColor,
    required Color subtextColor,
    required String content,
    bool isWarning = false,
    Color? accentColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.2 : 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: textColor, size: 20),
              const SizedBox(width: 10),
              Text(
                title,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            content,
            style: TextStyle(
              fontSize: 13,
              color: subtextColor,
              height: 1.5,
            ),
          ),
          if (isWarning && accentColor != null) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFE57373).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFE57373).withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.warning_amber_outlined, color: Color(0xFFE57373), size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "Not responsible for data loss if you delete the app.",
                      style: TextStyle(fontSize: 11, color: subtextColor),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
