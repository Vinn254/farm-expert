import 'models/crop_info.dart';
import 'services/hive_services.dart';

class CropData {
  static Future<void> initializeCropData() async {
    final existingCrops = HiveService.getAllCropInfo();
    if (existingCrops.isNotEmpty) return; // Already initialized

    final crops = [
      CropInfo(
        id: '1',
        name: 'Maize',
        type: 'crop',
        optimalYield: 8.0,
        optimalRainfall: 800.0,
        optimalTemperature: 25.0,
        optimalPHMin: 5.5,
        optimalPHMax: 7.0,
        soilType: 'Well-drained loamy soil',
        description: 'Maize is a staple crop grown worldwide.',
        tips: [
          'Plant in well-drained soil',
          'Ensure adequate spacing between plants',
          'Monitor for pests regularly',
          'Apply nitrogen fertilizer at appropriate times'
        ],
      ),
      CropInfo(
        id: '2',
        name: 'Wheat',
        type: 'crop',
        optimalYield: 6.0,
        optimalRainfall: 500.0,
        optimalTemperature: 20.0,
        optimalPHMin: 6.0,
        optimalPHMax: 7.5,
        soilType: 'Fertile clay loam',
        description: 'Wheat is a major cereal grain.',
        tips: [
          'Sow in autumn for spring harvest',
          'Ensure good weed control',
          'Apply phosphorus fertilizer',
          'Monitor for rust diseases'
        ],
      ),
      CropInfo(
        id: '3',
        name: 'Rice',
        type: 'crop',
        optimalYield: 7.0,
        optimalRainfall: 1200.0,
        optimalTemperature: 28.0,
        optimalPHMin: 5.0,
        optimalPHMax: 6.5,
        soilType: 'Clay soil with good water retention',
        description: 'Rice is grown in flooded conditions.',
        tips: [
          'Maintain consistent water levels',
          'Use appropriate rice varieties for your region',
          'Apply potassium fertilizer',
          'Control weeds before flooding'
        ],
      ),
      CropInfo(
        id: '4',
        name: 'Cow',
        type: 'livestock',
        optimalYield: 0.0, // Not applicable for livestock
        optimalRainfall: 600.0,
        optimalTemperature: 22.0,
        optimalPHMin: 6.0,
        optimalPHMax: 7.0,
        soilType: 'Pasture land',
        description: 'Cattle provide milk and meat.',
        tips: [
          'Provide clean water daily',
          'Ensure balanced nutrition',
          'Regular veterinary check-ups',
          'Maintain good pasture management'
        ],
      ),
      CropInfo(
        id: '5',
        name: 'Chicken',
        type: 'livestock',
        optimalYield: 0.0,
        optimalRainfall: 700.0,
        optimalTemperature: 24.0,
        optimalPHMin: 6.5,
        optimalPHMax: 7.5,
        soilType: 'Clean coop area',
        description: 'Poultry farming for eggs and meat.',
        tips: [
          'Keep coop clean and dry',
          'Provide balanced feed',
          'Vaccinate regularly',
          'Ensure proper ventilation'
        ],
      ),
    ];

    for (final crop in crops) {
      await HiveService.saveCropInfo(crop);
    }
  }
}