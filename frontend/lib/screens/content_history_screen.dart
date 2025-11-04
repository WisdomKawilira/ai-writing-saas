import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/api_service.dart';

class ContentHistoryScreen extends StatefulWidget {
  const ContentHistoryScreen({super.key});

  @override
  State<ContentHistoryScreen> createState() => _ContentHistoryScreenState();
}

class _ContentHistoryScreenState extends State<ContentHistoryScreen> {
  List<dynamic> _contentHistory = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadContentHistory();
  }

  Future<void> _loadContentHistory() async {
    try {
      final apiService = context.read<ApiService>();
      final history = await apiService.getContentHistory();
      setState(() {
        _contentHistory = history;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      // For MVP, we'll show mock data
      _loadMockHistory();
    }
  }

  void _loadMockHistory() {
    setState(() {
      _contentHistory = [
        {
          'id': 1,
          'prompt': 'Write a blog post about AI in healthcare',
          'content': 'This is a sample generated content about AI in healthcare...',
          'style': 'professional',
          'word_count': 456,
          'created_at': '2024-01-15T10:30:00Z',
        },
        {
          'id': 2,
          'prompt': 'Create social media posts for a coffee shop',
          'content': 'Sample social media content for coffee shop...',
          'style': 'casual',
          'word_count': 234,
          'created_at': '2024-01-14T15:45:00Z',
        },
      ];
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Content History',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Review your previously generated content',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 32),

          if (_isLoading)
            const Center(child: CircularProgressIndicator())
          else if (_contentHistory.isEmpty)
            Container(
              height: 200,
              alignment: Alignment.center,
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.history, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'No content history yet',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Start generating content to see it here',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            )
          else
            Column(
              children: _contentHistory.map((item) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Chip(
                              label: Text(
                                item['style']?.toString().toUpperCase() ?? 'PROFESSIONAL',
                                style: const TextStyle(fontSize: 12),
                              ),
                            ),
                            Text(
                              '${item['word_count']} words',
                              style: TextStyle(color: Colors.grey.shade600),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item['prompt'] ?? '',
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          item['content'] ?? '',
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: Colors.grey.shade700),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          _formatDate(item['created_at']),
                          style: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year} at ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
    } catch (e) {
      return dateString;
    }
  }
}
