import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SearchFilterScreen extends StatefulWidget {
  final String initialQuery;
  final String initialMood;
  final String? initialEmotion;
  final DateTime? initialDate;

  const SearchFilterScreen({
    super.key,
    this.initialQuery = "",
    this.initialMood = "All",
    this.initialEmotion,
    this.initialDate,
  });

  @override
  State<SearchFilterScreen> createState() => _SearchFilterScreenState();
}

class _SearchFilterScreenState extends State<SearchFilterScreen> {
  late TextEditingController _searchController;
  late String _selectedMood;
  String? _selectedEmotion;
  DateTime? _selectedDate;

  final List<String> _moods = [
    "All", "Very Happy", "Happy", "Neutral", "Sad", "Very Sad"
  ];

  final List<String> _emotions = [
    "Happy", "Sad", "Angry", "Excited", "Relaxed",
    "Stressed", "Worried", "Grateful", "Motivated", "Lonely"
  ];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initialQuery);
    _selectedMood = widget.initialMood;
    _selectedEmotion = widget.initialEmotion;
    _selectedDate = widget.initialDate;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _getMoodEmoji(String mood) {
    switch (mood) {
      case 'Very Happy': return '🤩';
      case 'Happy': return '😊';
      case 'Neutral': return '😐';
      case 'Sad': return '😔';
      case 'Very Sad': return '😭';
      default: return '✨';
    }
  }

  Future<void> _pickDate(Color accentColor) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: accentColor,
              onPrimary: Colors.white,
              onSurface: Colors.black87,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  void _onApply() {
    Navigator.pop(context, {
      'query': _searchController.text.trim(),
      'mood': _selectedMood,
      'emotion': _selectedEmotion,
      'date': _selectedDate,
    });
  }

  void _onReset() {
    setState(() {
      _searchController.clear();
      _selectedMood = "All";
      _selectedEmotion = null;
      _selectedDate = null;
    });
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
        title: Text(
          "Search Journal",
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        actions: [
          TextButton(
            onPressed: _onReset,
            child: Text(
              "Reset",
              style: TextStyle(color: accentColor, fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Input Field (Figma match)
            Container(
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(isDark ? 0.2 : 0.03),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: TextField(
                controller: _searchController,
                style: TextStyle(color: textColor),
                decoration: InputDecoration(
                  hintText: 'Search your thoughts...',
                  hintStyle: TextStyle(color: subtextColor),
                  prefixIcon: Icon(Icons.search, color: subtextColor),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: Icon(Icons.clear, color: subtextColor, size: 18),
                          onPressed: () => setState(() => _searchController.clear()),
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                ),
              ),
            ),

            const SizedBox(height: 24),
            Text(
              "Filter by",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: textColor),
            ),
            const SizedBox(height: 16),

            // Section 1: Mood Filter
            _buildSectionHeader("Mood", subtextColor),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 10,
              children: _moods.map((mood) {
                final isSelected = _selectedMood == mood;
                return ChoiceChip(
                  label: Text(
                    mood == "All" ? "All Moods" : "${_getMoodEmoji(mood)} $mood",
                    style: TextStyle(
                      color: isSelected ? Colors.white : textColor,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  selected: isSelected,
                  selectedColor: accentColor,
                  backgroundColor: cardBg,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(
                      color: isSelected ? accentColor : (isDark ? Colors.white12 : Colors.black12),
                    ),
                  ),
                  onSelected: (selected) {
                    if (selected) setState(() => _selectedMood = mood);
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 24),

            // Section 2: Emotion Tags Filter
            _buildSectionHeader("Emotion", subtextColor),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 10,
              children: _emotions.map((emotion) {
                final isSelected = _selectedEmotion == emotion;
                return ChoiceChip(
                  label: Text(
                    emotion,
                    style: TextStyle(
                      color: isSelected ? Colors.white : textColor,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  selected: isSelected,
                  selectedColor: accentColor,
                  backgroundColor: cardBg,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(
                      color: isSelected ? accentColor : (isDark ? Colors.white12 : Colors.black12),
                    ),
                  ),
                  onSelected: (selected) {
                    setState(() {
                      _selectedEmotion = selected ? emotion : null;
                    });
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 24),

            // Section 3: Date Filter
            _buildSectionHeader("Date", subtextColor),
            const SizedBox(height: 10),
            GestureDetector(
              onTap: () => _pickDate(accentColor),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(isDark ? 0.2 : 0.03),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(Icons.calendar_today_outlined, color: accentColor, size: 20),
                    const SizedBox(width: 12),
                    Text(
                      _selectedDate == null
                          ? "Select date"
                          : DateFormat('MMMM d, yyyy').format(_selectedDate!),
                      style: TextStyle(
                        fontSize: 14,
                        color: _selectedDate == null ? subtextColor : textColor,
                        fontWeight: _selectedDate == null ? FontWeight.normal : FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    if (_selectedDate != null)
                      GestureDetector(
                        onTap: () => setState(() => _selectedDate = null),
                        child: Icon(Icons.close, color: subtextColor, size: 18),
                      )
                    else
                      Icon(Icons.keyboard_arrow_right, color: subtextColor),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 36),

            // Apply Filters Button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _onApply,
                style: ElevatedButton.styleFrom(
                  backgroundColor: accentColor,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(26),
                  ),
                ),
                child: const Text(
                  "Apply Filters",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 24),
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
        fontWeight: FontWeight.w600,
        color: color,
      ),
    );
  }
}
