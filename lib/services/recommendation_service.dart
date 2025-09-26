import '../models/farm_input.dart';
import '../models/crop_info.dart';
import 'hive_services.dart';

class RecommendationService {
  static Future<List<String>> getRecommendations(FarmInput input) async {
    List<String> recommendations = [];

    // Get crop info
    final crops = HiveService.getAllCropInfo();
    final crop = crops.firstWhere(
      (c) => c.name.toLowerCase() == input.cropType.toLowerCase(),
      orElse: () => CropInfo(
        id: '',
        name: '',
        type: '',
        optimalYield: 0,
        optimalRainfall: 0,
        optimalTemperature: 0,
        optimalPHMin: 0,
        optimalPHMax: 0,
        soilType: '',
        description: '',
        tips: [],
      ),
    );

    if (crop.id.isEmpty) {
      recommendations.add('Crop information not available. Please check crop type.');
      return recommendations;
    }

    // Check soil pH
    if (input.soilPH < crop.optimalPHMin) {
      recommendations.add('Soil pH (${input.soilPH}) is too low. Consider adding lime to increase pH.');
    } else if (input.soilPH > crop.optimalPHMax) {
      recommendations.add('Soil pH (${input.soilPH}) is too high. Consider adding sulfur to decrease pH.');
    }

    // Check rainfall
    if (input.rainfall < crop.optimalRainfall * 0.8) {
      recommendations.add('Rainfall (${input.rainfall}mm) is below optimal. Consider irrigation.');
    } else if (input.rainfall > crop.optimalRainfall * 1.2) {
      recommendations.add('Rainfall (${input.rainfall}mm) is above optimal. Monitor for waterlogging.');
    }

    // Check temperature
    if (input.temperature < crop.optimalTemperature - 5) {
      recommendations.add('Temperature (${input.temperature}°C) is too low. Consider protective measures.');
    } else if (input.temperature > crop.optimalTemperature + 5) {
      recommendations.add('Temperature (${input.temperature}°C) is too high. Consider shade or cooling.');
    }

    // Check yield
    if (input.cropYield < crop.optimalYield * 0.7) {
      recommendations.add('Yield (${input.cropYield} tons/ha) is significantly below optimal. Review farming practices.');
    }

    // General tips
    recommendations.addAll(crop.tips);

    if (recommendations.isEmpty) {
      recommendations.add('Your farming conditions look good! Keep up the good work.');
    }

    return recommendations;
  }

  static Future<String> getAdviceSummary(String userId) async {
    final inputs = HiveService.getFarmInputs(userId);
    if (inputs.isEmpty) {
      return 'No farm data available. Start by adding your farm inputs.';
    }

    final recentInputs = inputs.where((input) =>
      input.date.isAfter(DateTime.now().subtract(const Duration(days: 30)))
    ).toList();

    if (recentInputs.isEmpty) {
      return 'No recent farm data. Add current inputs for better advice.';
    }

    double avgYield = recentInputs.map((e) => e.cropYield).reduce((a, b) => a + b) / recentInputs.length;
    double avgRainfall = recentInputs.map((e) => e.rainfall).reduce((a, b) => a + b) / recentInputs.length;

    String summary = 'Based on your recent data:\n';
    summary += 'Average yield: ${avgYield.toStringAsFixed(2)} tons/ha\n';
    summary += 'Average rainfall: ${avgRainfall.toStringAsFixed(1)} mm\n';

    if (avgYield < 5.0) {
      summary += 'Consider improving soil management and irrigation.';
    } else {
      summary += 'Your yields are good. Focus on maintaining current practices.';
    }

    return summary;
  }
}
