import 'package:flutter/material.dart';

class TermsOfUseScreen extends StatelessWidget {
  const TermsOfUseScreen({super.key});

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
          "Terms of Use",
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
            Text(
              "Last updated: October 2026",
              style: TextStyle(fontSize: 11, color: subtextColor, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 20),

            // Section 1: Using Mood Journal
            _buildSection(
              cardBg: cardBg,
              isDark: isDark,
              title: "Using Mood Journal",
              textColor: textColor,
              subtextColor: subtextColor,
              content: "Mood Journal is a personal space to record your moods and reflections. Please use it as part of your self-care routine. It is not a substitute for professional medical advice.",
            ),
            const SizedBox(height: 16),

            // Warning: Not medical advice
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFE57373).withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE57373).withOpacity(0.25)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.medical_services_outlined, color: Color(0xFFE57373), size: 22),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Not medical advice",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Mood Journal is not a medical device or treatment. If you are in crisis, please contact local emergency services immediately.",
                          style: TextStyle(fontSize: 12, color: subtextColor, height: 1.4),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Section 2: Your content
            _buildSection(
              cardBg: cardBg,
              isDark: isDark,
              title: "Your content",
              textColor: textColor,
              subtextColor: subtextColor,
              content: "Everything you write belongs to you. We never claim ownership of your journal entries. You can export or delete your data at any time from the app settings.",
            ),
            const SizedBox(height: 16),

            // Section 3: Changes to these terms
            _buildSection(
              cardBg: cardBg,
              isDark: isDark,
              title: "Changes to these terms",
              textColor: textColor,
              subtextColor: subtextColor,
              content: "If we update these terms, we'll let you know in the app before they take effect. Continued use after changes means you accept the updated terms.",
            ),
            const SizedBox(height: 16),

            // Section 4: Acceptable use
            _buildSection(
              cardBg: cardBg,
              isDark: isDark,
              title: "Acceptable use",
              textColor: textColor,
              subtextColor: subtextColor,
              content: "Use Mood Journal responsibly and lawfully. Don't attempt to reverse-engineer, modify, or distribute the app without permission. The app is provided \"as is\" without warranties.",
            ),

            const SizedBox(height: 32),

            // Footer
            Center(
              child: Text(
                "Have questions? Contact us from About → Contact Support",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: subtextColor, fontStyle: FontStyle.italic),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required Color cardBg,
    required bool isDark,
    required String title,
    required Color textColor,
    required Color subtextColor,
    required String content,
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
          Text(
            title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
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
        ],
      ),
    );
  }
}
