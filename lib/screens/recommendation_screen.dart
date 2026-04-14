import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/schedule_analysis.dart'; // Ensure this import exists
import '../services/ai_schedule_service.dart';

class RecommendationScreen extends StatelessWidget {
  const RecommendationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final aiService = Provider.of<AiScheduleService>(context);
    final analysis = aiService.currentAnalysis;

    if (analysis == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Recommendation')),
        body: const Center(child: Text('No recommendations available yet.')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Schedule Recommendation'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildSection('Detected Conflicts', analysis.conflicts, Colors.red.shade50),
            _buildSection('Ranked Tasks', analysis.rankedTasks, Colors.blue.shade50),
            _buildSection('Recommended Schedule', analysis.recommendedSchedule, Colors.green.shade50),
            // Fixed property name: explanation
            _buildSection('Explanation', analysis.explanation, Colors.orange.shade50),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, String content, Color color) {
    return Card(
      color: color,
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const Divider(),
            Text(content),
          ],
        ),
      ),
    );
  }
}