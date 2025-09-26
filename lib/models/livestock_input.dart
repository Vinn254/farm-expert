import 'dart:convert';
import 'dart:typed_data';

class LivestockInput {
  final String id;
  final String userId;
  final String breedType;
  final int age; // in months
  final double weight; // in kg
  final double height; // in cm
  final String location; // latitude,longitude
  final Uint8List? imageBytes; // image data
  final DateTime date;

  LivestockInput({
    required this.id,
    required this.userId,
    required this.breedType,
    required this.age,
    required this.weight,
    required this.height,
    required this.location,
    required this.imageBytes,
    required this.date,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'breedType': breedType,
      'age': age,
      'weight': weight,
      'height': height,
      'location': location,
      'imageBytes': imageBytes != null ? base64Encode(imageBytes!) : null,
      'date': date.toIso8601String(),
    };
  }

  factory LivestockInput.fromJson(Map<String, dynamic> json) {
    return LivestockInput(
      id: json['id'],
      userId: json['userId'],
      breedType: json['breedType'],
      age: json['age'],
      weight: json['weight'],
      height: json['height'],
      location: json['location'],
      imageBytes: json['imageBytes'] != null ? base64Decode(json['imageBytes']) : null,
      date: DateTime.parse(json['date']),
    );
  }
}