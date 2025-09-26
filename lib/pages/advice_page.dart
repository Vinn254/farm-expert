import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/recommendation_service.dart';
import '../services/hive_services.dart';
import '../models/livestock_input.dart';

class AdvicePage extends StatefulWidget {
  const AdvicePage({super.key});

  @override
  State<AdvicePage> createState() => _AdvicePageState();
}

class _AdvicePageState extends State<AdvicePage> {
  List<String> _cropRecommendations = [];
  List<String> _livestockRecommendations = [];
  String _cropSummary = '';
  String _livestockSummary = '';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAdvice();
  }

  Future<void> _loadAdvice() async {
    final user = AuthService.currentUser;
    if (user == null) return;

    setState(() => _isLoading = true);

    try {
      // Get latest farm input for recommendations
      final farmInputs = HiveService.getFarmInputs(user.id);
      if (farmInputs.isNotEmpty) {
        final latestFarmInput = farmInputs.reduce((a, b) =>
          a.date.isAfter(b.date) ? a : b
        );

        _cropRecommendations = await RecommendationService.getRecommendations(latestFarmInput);
        _cropSummary = await _getCropAdviceSummary(user.id);
      } else {
        _cropSummary = 'No crop data available.';
      }

      // Get latest livestock input for recommendations
      final livestockInputs = HiveService.getLivestockInputs(user.id);
      if (livestockInputs.isNotEmpty) {
        final latestLivestockInput = livestockInputs.reduce((a, b) =>
          a.date.isAfter(b.date) ? a : b
        );

        _livestockRecommendations = await _getLivestockRecommendations(latestLivestockInput);
        _livestockSummary = await _getLivestockAdviceSummary(user.id);
      } else {
        _livestockSummary = 'No livestock data available.';
      }
    } catch (e) {
      _cropRecommendations = ['Failed to load crop recommendations'];
      _livestockRecommendations = ['Failed to load livestock recommendations'];
      _cropSummary = 'Failed to load crop summary';
      _livestockSummary = 'Failed to load livestock summary';
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<List<String>> _getLivestockRecommendations(LivestockInput input) async {
    List<String> recommendations = [];

    // Basic recommendations based on age and weight
    if (input.age < 6) {
      recommendations.add('Livestock is young (${input.age} months). Ensure proper nutrition for growth.');
    } else if (input.age > 60) {
      recommendations.add('Livestock is mature (${input.age} months). Monitor health and consider breeding.');
    }

    if (input.weight < 200) {
      recommendations.add('Weight (${input.weight} kg) is low. Improve feeding regimen.');
    } else if (input.weight > 800) {
      recommendations.add('Weight (${input.weight} kg) is high. Monitor for health issues.');
    }

    if (input.height < 120) {
      recommendations.add('Height (${input.height} cm) is below average. Check breed standards.');
    }

    // General tips
    recommendations.add('Ensure clean water and shelter for livestock.');
    recommendations.add('Regular veterinary check-ups are recommended.');
    recommendations.add('Monitor for signs of disease and isolate if necessary.');

    return recommendations;
  }

  Future<String> _getCropAdviceSummary(String userId) async {
    final farmInputs = HiveService.getFarmInputs(userId);

    if (farmInputs.isEmpty) {
      return 'No crop data available. Start by adding crop inputs.';
    }

    final recentFarmInputs = farmInputs.where((input) =>
      input.date.isAfter(DateTime.now().subtract(const Duration(days: 30)))
    ).toList();

    if (recentFarmInputs.isEmpty) {
      return 'No recent crop data. Add current crop inputs for better advice.';
    }

    double avgYield = recentFarmInputs.map((e) => e.cropYield).reduce((a, b) => a + b) / recentFarmInputs.length;
    double avgRainfall = recentFarmInputs.map((e) => e.rainfall).reduce((a, b) => a + b) / recentFarmInputs.length;

    String summary = 'Average yield: ${avgYield.toStringAsFixed(2)} tons/ha\n';
    summary += 'Average rainfall: ${avgRainfall.toStringAsFixed(1)} mm\n';

    if (avgYield < 5.0) {
      summary += 'Consider improving soil management and irrigation.';
    } else {
      summary += 'Your yields are good. Focus on maintaining current practices.';
    }

    return summary;
  }

  Future<String> _getLivestockAdviceSummary(String userId) async {
    final livestockInputs = HiveService.getLivestockInputs(userId);

    if (livestockInputs.isEmpty) {
      return 'No livestock data available. Start by adding livestock inputs.';
    }

    final recentLivestockInputs = livestockInputs.where((input) =>
      input.date.isAfter(DateTime.now().subtract(const Duration(days: 30)))
    ).toList();

    if (recentLivestockInputs.isEmpty) {
      return 'No recent livestock data. Add current livestock inputs for better advice.';
    }

    double avgWeight = recentLivestockInputs.map((e) => e.weight).reduce((a, b) => a + b) / recentLivestockInputs.length;
    double avgAge = recentLivestockInputs.map((e) => e.age).reduce((a, b) => a + b) / recentLivestockInputs.length;

    String summary = 'Average weight: ${avgWeight.toStringAsFixed(1)} kg\n';
    summary += 'Average age: ${avgAge.toStringAsFixed(1)} months\n';

    if (avgWeight < 300) {
      summary += 'Livestock weights are low. Improve nutrition.';
    } else {
      summary += 'Livestock weights are healthy.';
    }

    return summary;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _isLoading
        ? const Center(child: CircularProgressIndicator())
        : SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Crop Section
                if (_cropSummary.isNotEmpty || _cropRecommendations.isNotEmpty) ...[
                  const Text(
                    'Crop Summary',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(_cropSummary),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Crop Recommendations',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  ..._cropRecommendations.map((rec) => Card(
                    child: ListTile(
                      leading: const Icon(Icons.lightbulb, color: Colors.amber),
                      title: Text(rec),
                    ),
                  )),
                  if (_cropRecommendations.isEmpty)
                    const Card(
                      child: ListTile(
                        leading: Icon(Icons.info),
                        title: Text('No crop recommendations available.'),
                      ),
                    ),
                  const SizedBox(height: 32),
                ],

                // Livestock Section
                if (_livestockSummary.isNotEmpty || _livestockRecommendations.isNotEmpty) ...[
                  const Text(
                    'Livestock Summary',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(_livestockSummary),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Livestock Recommendations',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  ..._livestockRecommendations.map((rec) => Card(
                    child: ListTile(
                      leading: const Icon(Icons.lightbulb, color: Colors.green),
                      title: Text(rec),
                    ),
                  )),
                  if (_livestockRecommendations.isEmpty)
                    const Card(
                      child: ListTile(
                        leading: Icon(Icons.info),
                        title: Text('No livestock recommendations available.'),
                      ),
                    ),
                ],

                if (_cropSummary.isEmpty && _livestockSummary.isEmpty)
                  const Center(child: Text('No data available. Add farm or livestock inputs first.')),
              ],
            ),
          ),
    );
  }
}
