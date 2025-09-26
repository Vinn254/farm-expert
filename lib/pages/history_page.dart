import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../models/farm_input.dart';
import '../models/livestock_input.dart';
import '../services/hive_services.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  List<FarmInput> _farmInputs = [];
  List<LivestockInput> _livestockInputs = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    final user = AuthService.currentUser;
    if (user == null) return;

    setState(() => _isLoading = true);
    try {
      _farmInputs = HiveService.getFarmInputs(user.id);
      _livestockInputs = HiveService.getLivestockInputs(user.id);
      _farmInputs.sort((a, b) => b.date.compareTo(a.date)); // Most recent first
      _livestockInputs.sort((a, b) => b.date.compareTo(a.date)); // Most recent first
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
        : (_farmInputs.isEmpty && _livestockInputs.isEmpty)
          ? const Center(child: Text('No inputs recorded yet'))
          : ListView.builder(
              itemCount: _farmInputs.length + _livestockInputs.length,
              itemBuilder: (context, index) {
                if (index < _farmInputs.length) {
                  final input = _farmInputs[index];
                  return Card(
                    margin: const EdgeInsets.all(8.0),
                    child: ExpansionTile(
                      title: Text('Farm: ${input.cropType} - ${input.date.toLocal().toString().split(' ')[0]}'),
                      subtitle: Text('Yield: ${input.cropYield} tons/ha, Area: ${input.area} ha'),
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Soil Type: ${input.soilType}'),
                              Text('Rainfall: ${input.rainfall} mm'),
                              Text('Temperature: ${input.temperature}°C'),
                              Text('Soil pH: ${input.soilPH}'),
                              Text('Humidity: ${input.humidity}%'),
                              if (input.location.isNotEmpty)
                                Text('Location: ${input.location}'),
                              if (input.imageBytes != null) ...[
                                const SizedBox(height: 8),
                                Container(
                                  constraints: const BoxConstraints(maxHeight: 200),
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: Colors.grey),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.memory(
                                      input.imageBytes!,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                } else {
                  final input = _livestockInputs[index - _farmInputs.length];
                  return Card(
                    margin: const EdgeInsets.all(8.0),
                    child: ExpansionTile(
                      title: Text('Livestock: ${input.breedType} - ${input.date.toLocal().toString().split(' ')[0]}'),
                      subtitle: Text('Age: ${input.age} months, Weight: ${input.weight} kg'),
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Height: ${input.height} cm'),
                              if (input.location.isNotEmpty)
                                Text('Location: ${input.location}'),
                              if (input.imageBytes != null) ...[
                                const SizedBox(height: 8),
                                Container(
                                  constraints: const BoxConstraints(maxHeight: 200),
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: Colors.grey),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.memory(
                                      input.imageBytes!,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }
              },
            ),
    );
  }
}
