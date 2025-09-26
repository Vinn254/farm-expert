class CropInfo {
  final String id;
  final String name;
  final String type; // crop or livestock
  final double optimalYield; // tons per hectare
  final double optimalRainfall; // mm
  final double optimalTemperature; // Celsius
  final double optimalPHMin;
  final double optimalPHMax;
  final String soilType;
  final String description;
  final List<String> tips;

  CropInfo({
    required this.id,
    required this.name,
    required this.type,
    required this.optimalYield,
    required this.optimalRainfall,
    required this.optimalTemperature,
    required this.optimalPHMin,
    required this.optimalPHMax,
    required this.soilType,
    required this.description,
    required this.tips,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'optimalYield': optimalYield,
      'optimalRainfall': optimalRainfall,
      'optimalTemperature': optimalTemperature,
      'optimalPHMin': optimalPHMin,
      'optimalPHMax': optimalPHMax,
      'soilType': soilType,
      'description': description,
      'tips': tips,
    };
  }

  factory CropInfo.fromJson(Map<String, dynamic> json) {
    return CropInfo(
      id: json['id'],
      name: json['name'],
      type: json['type'],
      optimalYield: json['optimalYield'],
      optimalRainfall: json['optimalRainfall'],
      optimalTemperature: json['optimalTemperature'],
      optimalPHMin: json['optimalPHMin'],
      optimalPHMax: json['optimalPHMax'],
      soilType: json['soilType'],
      description: json['description'],
      tips: List<String>.from(json['tips']),
    );
  }
}
