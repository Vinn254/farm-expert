class FarmData {
  final String id;
  final String userId;
  final String cropType;
  final double averageYield;
  final double totalArea;
  final int numberOfInputs;
  final DateTime lastUpdated;

  FarmData({
    required this.id,
    required this.userId,
    required this.cropType,
    required this.averageYield,
    required this.totalArea,
    required this.numberOfInputs,
    required this.lastUpdated,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'cropType': cropType,
      'averageYield': averageYield,
      'totalArea': totalArea,
      'numberOfInputs': numberOfInputs,
      'lastUpdated': lastUpdated.toIso8601String(),
    };
  }

  factory FarmData.fromJson(Map<String, dynamic> json) {
    return FarmData(
      id: json['id'],
      userId: json['userId'],
      cropType: json['cropType'],
      averageYield: json['averageYield'],
      totalArea: json['totalArea'],
      numberOfInputs: json['numberOfInputs'],
      lastUpdated: DateTime.parse(json['lastUpdated']),
    );
  }
}
