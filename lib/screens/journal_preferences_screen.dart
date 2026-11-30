import 'package:flutter/material.dart';

class JournalPreferencesScreen extends StatefulWidget {
  const JournalPreferencesScreen({super.key});

  @override
  State<JournalPreferencesScreen> createState() => _JournalPreferencesScreenState();
}

class _JournalPreferencesScreenState extends State<JournalPreferencesScreen> {
  // Writing Settings
  bool _dailyWritingPrompts = true;
  bool _autoSaveDrafts = true;
  int _entryLength = 500;

  // Prompt Style Selection
  String _selectedPromptStyle = 'Reflective';
  final List<String> _promptStyles = ['Reflective', 'Gratitude', 'Free writing', 'Goals'];

  // Display Settings
  String _defaultView = 'List';
  String _weekStartsOn = 'Monday';
  bool _showMoodsOnCalendar = true;

  final Color _primarySage = const Color(0xFF659173);

  void _onSave() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("Journal preferences saved!"),
        backgroundColor: _primarySage,
        behavior: SnackBarBehavior.floating,
      ),
    );
    Navigator.pop(context);
  }

  void _showEntryLengthDialog() {
    showDialog(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: const Text("Select Entry Length", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        children: [250, 500, 1000, 2000].map((len) {
          return SimpleDialogOption(
            onPressed: () {
              setState(() => _entryLength = len);
              Navigator.pop(ctx);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("$len characters", style: const TextStyle(fontSize: 15)),
                  if (_entryLength == len) Icon(Icons.check, color: _primarySage, size: 20),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  void _showDefaultViewDialog() {
    showDialog(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: const Text("Default View", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        children: ['List', 'Calendar'].map((view) {
          return SimpleDialogOption(
            onPressed: () {
              setState(() => _defaultView = view);
              Navigator.pop(ctx);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(view, style: const TextStyle(fontSize: 15)),
                  if (_defaultView == view) Icon(Icons.check, color: _primarySage, size: 20),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  void _showWeekStartsOnDialog() {
    showDialog(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: const Text("Week starts on", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        children: ['Monday', 'Sunday', 'Saturday'].map((day) {
          return SimpleDialogOption(
            onPressed: () {
              setState(() => _weekStartsOn = day);
              Navigator.pop(ctx);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(day, style: const TextStyle(fontSize: 15)),
                  if (_weekStartsOn == day) Icon(Icons.check, color: _primarySage, size: 20),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scaffoldBg = isDark ? const Color(0xFF121212) : const Color(0xFFF3F5F3);
    final cardBg = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF232B25);
    final headerColor = isDark ? Colors.white60 : const Color(0xFF707873);
    final iconColor = isDark ? Colors.white70 : const Color(0xFF2C382F);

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
          "Journal Preferences",
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Section 1: Writing ---
            _buildSectionHeader("Writing", headerColor),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(isDark ? 0.2 : 0.02),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Daily writing prompts
                  _buildSwitchTile(
                    icon: Icons.auto_awesome,
                    title: "Daily writing prompts",
                    value: _dailyWritingPrompts,
                    iconColor: iconColor,
                    textColor: textColor,
                    onChanged: (val) => setState(() => _dailyWritingPrompts = val),
                  ),
                  Divider(height: 1, indent: 52, endIndent: 16, color: isDark ? Colors.white12 : const Color(0xFFEFEFEF)),

                  // Auto-save drafts
                  _buildSwitchTile(
                    icon: Icons.edit_outlined,
                    title: "Auto-save drafts",
                    value: _autoSaveDrafts,
                    iconColor: iconColor,
                    textColor: textColor,
                    onChanged: (val) => setState(() => _autoSaveDrafts = val),
                  ),
                  Divider(height: 1, indent: 52, endIndent: 16, color: isDark ? Colors.white12 : const Color(0xFFEFEFEF)),

                  // Entry length · 500 characters
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                    leading: Icon(Icons.title, color: iconColor, size: 22),
                    title: Text(
                      "Entry length · $_entryLength characters",
                      style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15, color: textColor),
                    ),
                    trailing: const Icon(Icons.chevron_right, color: Color(0xFFB0B0B0), size: 20),
                    onTap: _showEntryLengthDialog,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // --- Section 2: Prompt style ---
            _buildSectionHeader("Prompt style", headerColor),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: _promptStyles.map((style) {
                final isSelected = _selectedPromptStyle == style;
                return GestureDetector(
                  onTap: () => setState(() => _selectedPromptStyle = style),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? (isDark ? const Color(0xFF1E3324) : const Color(0xFFE5EFE7))
                          : cardBg,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: isSelected ? _primarySage : const Color(0xFFE2E4E2),
                        width: 1.2,
                      ),
                      boxShadow: isSelected
                          ? []
                          : [
                              BoxShadow(
                                color: Colors.black.withOpacity(isDark ? 0.2 : 0.02),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              )
                            ],
                    ),
                    child: Text(
                      style,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                        color: isSelected ? _primarySage : textColor,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 24),

            // --- Section 3: Display ---
            _buildSectionHeader("Display", headerColor),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(isDark ? 0.2 : 0.02),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Default view · List
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                    leading: Icon(Icons.menu_book_outlined, color: iconColor, size: 22),
                    title: Text(
                      "Default view · $_defaultView",
                      style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15, color: textColor),
                    ),
                    trailing: const Icon(Icons.chevron_right, color: Color(0xFFB0B0B0), size: 20),
                    onTap: _showDefaultViewDialog,
                  ),
                  Divider(height: 1, indent: 52, endIndent: 16, color: isDark ? Colors.white12 : const Color(0xFFEFEFEF)),

                  // Week starts on · Monday
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                    leading: Icon(Icons.calendar_today_outlined, color: iconColor, size: 20),
                    title: Text(
                      "Week starts on · $_weekStartsOn",
                      style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15, color: textColor),
                    ),
                    trailing: const Icon(Icons.chevron_right, color: Color(0xFFB0B0B0), size: 20),
                    onTap: _showWeekStartsOnDialog,
                  ),
                  Divider(height: 1, indent: 52, endIndent: 16, color: isDark ? Colors.white12 : const Color(0xFFEFEFEF)),

                  // Show moods on calendar
                  _buildSwitchTile(
                    icon: Icons.favorite_border,
                    title: "Show moods on calendar",
                    value: _showMoodsOnCalendar,
                    iconColor: iconColor,
                    textColor: textColor,
                    onChanged: (val) => setState(() => _showMoodsOnCalendar = val),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 48),

            // --- Save Button ---
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _onSave,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primarySage,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(26),
                  ),
                ),
                child: const Text(
                  "Save",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, Color color) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: color,
      ),
    );
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required String title,
    required bool value,
    required Color iconColor,
    required Color textColor,
    required ValueChanged<bool> onChanged,
  }) {
    return SwitchListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
      secondary: Icon(icon, color: iconColor, size: 22),
      title: Text(
        title,
        style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15, color: textColor),
      ),
      value: value,
      activeColor: Colors.white,
      activeTrackColor: _primarySage,
      inactiveThumbColor: Colors.white,
      inactiveTrackColor: const Color(0xFFE0E0E0),
      onChanged: onChanged,
    );
  }
}
