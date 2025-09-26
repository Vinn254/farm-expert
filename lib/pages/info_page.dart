import 'package:flutter/material.dart';
import '../models/crop_info.dart';
import '../services/hive_services.dart';

class InfoPage extends StatefulWidget {
  const InfoPage({super.key});

  @override
  State<InfoPage> createState() => _InfoPageState();
}

class _InfoPageState extends State<InfoPage> {
  List<CropInfo> _farmItems = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFarmItems();
  }

  Future<void> _loadFarmItems() async {
    setState(() => _isLoading = true);
    try {
      _farmItems = HiveService.getAllCropInfo();
    } catch (e) {
      // Handle error
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _isLoading
        ? const Center(child: CircularProgressIndicator())
        : _farmItems.isEmpty
          ? const Center(child: Text('No farm information available'))
          : ListView.builder(
              itemCount: _farmItems.length,
              itemBuilder: (context, index) {
                final item = _farmItems[index];
                return Card(
                  margin: const EdgeInsets.all(8.0),
                  child: ExpansionTile(
                    title: Text(
                      item.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(item.type == 'crop' ? 'Crop' : 'Livestock'),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Description: ${item.description}'),
                            const SizedBox(height: 8),
                            if (item.type == 'crop' && item.optimalYield > 0)
                              Text('Optimal Yield: ${item.optimalYield} tons/ha'),
                            Text('Optimal Rainfall: ${item.optimalRainfall} mm'),
                            Text('Optimal Temperature: ${item.optimalTemperature}°C'),
                            Text('Optimal pH: ${item.optimalPHMin} - ${item.optimalPHMax}'),
                            Text('Environment: ${item.soilType}'),
                            const SizedBox(height: 8),
                            const Text(
                              'Tips:',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            ...item.tips.map((tip) => Padding(
                              padding: const EdgeInsets.only(left: 16, top: 4),
                              child: Text('• $tip'),
                            )),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}