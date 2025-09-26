import 'dart:convert';
import 'dart:typed_data';
class FarmInput {
  final String id;
  final String userId;
  final String cropType;
  final double area; // in hectares
  final double cropYield; // in tons
  final String soilType;
  final double rainfall; // in mm
  final double temperature; // in Celsius
  final double soilPH;
  final double humidity; // in percentage
  final String location; // latitude,longitude
  final Uint8List? imageBytes; // image data
  final DateTime date;

  FarmInput({
    required this.id,
    required this.userId,
    required this.cropType,
    required this.area,
    required this.cropYield,
    required this.soilType,
    required this.rainfall,
    required this.temperature,
    required this.soilPH,
    required this.humidity,
    required this.location,
    required this.imageBytes,
    required this.date,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'cropType': cropType,
      'area': area,
      'yield': cropYield,
      'soilType': soilType,
      'rainfall': rainfall,
      'temperature': temperature,
      'soilPH': soilPH,
      'humidity': humidity,
      'location': location,
      'imageBytes': imageBytes != null ? base64Encode(imageBytes!) : null,
      'date': date.toIso8601String(),
    };
  }

  factory FarmInput.fromJson(Map<String, dynamic> json) {
    return FarmInput(
      id: json['id'],
      userId: json['userId'],
      cropType: json['cropType'],
      area: json['area'],
      cropYield: json['yield'],
      soilType: json['soilType'],
      rainfall: json['rainfall'],
      temperature: json['temperature'],
      soilPH: json['soilPH'],
      humidity: json['humidity'] ?? 0.0,
      location: json['location'],
      imageBytes: json['imageBytes'] != null ? base64Decode(json['imageBytes']) : null,
      date: DateTime.parse(json['date']),
    );
  }
}
