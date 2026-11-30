import 'package:flutter/material.dart';

class SearchResultsScreen extends StatelessWidget {
  final String query;
  final String? moodFilter;
  final String? emotionFilter;
  final String? dateFilter;
  final List<Map<String, dynamic>> results;

  const SearchResultsScreen({
    super.key,
    required this.query,
    this.moodFilter,
    this.emotionFilter,
    this.dateFilter,
    required this.results,
  });

  String _getMoodEmoji(String mood) {
    switch (mood) {
      case 'Very Happy': return '🤩';
      case 'Happy': return '😊';
      case 'Neutral': return '😐';
      case 'Sad': return '😔';
      case 'Very Sad': return '😭';
      default: return '📝';
    }
  }

  Color _getMoodColor(String mood) {
    switch (mood) {
      case 'Very Happy': return const Color(0xFFFFD54F);
      case 'Happy': return const Color(0xFF81C784);
      case 'Neutral': return const Color(0xFF90CAF9);
      case 'Sad': return const Color(0xFFCE93D8);
      case 'Very Sad': return const Color(0xFFEF9A9A);
      default: return const Color(0xFF6E8F68);
    }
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

    // Collect active filter chips
    final List<String> activeFilters = [];
    if (moodFilter != null && moodFilter != 'All') activeFilters.add(moodFilter!);
    if (emotionFilter != null) activeFilters.add(emotionFilter!);
    if (dateFilter != null) activeFilters.add(dateFilter!);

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
          "Search Results",
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: Column(
        children: [
          // Search query display
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
                  Icon(Icons.search, color: subtextColor, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      query.isNotEmpty ? query : "All entries",
                      style: TextStyle(fontSize: 14, color: textColor),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Filter chips + result count
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
            child: Row(
              children: [
                ...activeFilters.map((f) => Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: Chip(
                    label: Text(f, style: const TextStyle(fontSize: 11, color: Colors.white)),
                    backgroundColor: accentColor,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    visualDensity: VisualDensity.compact,
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                  ),
                )),
                if (activeFilters.isNotEmpty)
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Text(
                      "Clear all",
                      style: TextStyle(
                        fontSize: 12,
                        color: accentColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                const Spacer(),
                Text(
                  "${results.length} entries found",
                  style: TextStyle(fontSize: 12, color: subtextColor),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // Results list
          Expanded(
            child: results.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search_off, size: 64, color: subtextColor),
                        const SizedBox(height: 16),
                        Text(
                          "No entries found",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: textColor,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Try adjusting your search or filters",
                          style: TextStyle(fontSize: 13, color: subtextColor),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: results.length,
                    itemBuilder: (context, index) {
                      final entry = results[index];
                      final mood = entry['mood'] ?? 'Neutral';
                      final title = entry['title'] ?? 'Untitled';
                      final content = entry['content'] ?? '';
                      final date = entry['date'] ?? '';
                      final emotions = entry['emotions'] ?? '';

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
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
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          leading: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: _getMoodColor(mood).withOpacity(0.15),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                _getMoodEmoji(mood),
                                style: const TextStyle(fontSize: 22),
                              ),
                            ),
                          ),
                          title: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  title,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: textColor,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Text(
                                date,
                                style: TextStyle(fontSize: 11, color: subtextColor),
                              ),
                            ],
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (content.isNotEmpty) ...[
                                const SizedBox(height: 4),
                                Text(
                                  content,
                                  style: TextStyle(fontSize: 12, color: subtextColor),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                              if (emotions.isNotEmpty) ...[
                                const SizedBox(height: 6),
                                Text(
                                  emotions,
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: accentColor,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ],
                          ),
                          trailing: Icon(
                            Icons.chevron_right,
                            color: isDark ? Colors.white38 : Colors.black26,
                            size: 20,
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
