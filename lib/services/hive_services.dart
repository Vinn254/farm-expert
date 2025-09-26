import 'package:hive_flutter/hive_flutter.dart';
import '../models/user_model.dart';
import '../models/farm_input.dart';
import '../models/farm_data.dart';
import '../models/crop_info.dart';
import '../models/livestock_input.dart';

class HiveService {
  static const String _userBoxName = 'users';
  static const String _farmInputBoxName = 'farmInputs';
  static const String _farmDataBoxName = 'farmData';
  static const String _cropInfoBoxName = 'cropInfo';
  static const String _livestockInputBoxName = 'livestockInputs';

  static Box<Map>? _userBox;
  static Box<Map>? _farmInputBox;
  static Box<Map>? _farmDataBox;
  static Box<Map>? _cropInfoBox;
  static Box<Map>? _livestockInputBox;

  static Future<void> init() async {
    await Hive.initFlutter();

    // Register adapters if needed
    // Hive.registerAdapter(UserAdapter());
    // etc.

    _userBox = await Hive.openBox<Map>(_userBoxName);
    _farmInputBox = await Hive.openBox<Map>(_farmInputBoxName);
    _farmDataBox = await Hive.openBox<Map>(_farmDataBoxName);
    _cropInfoBox = await Hive.openBox<Map>(_cropInfoBoxName);
    _livestockInputBox = await Hive.openBox<Map>(_livestockInputBoxName);
  }

  // User operations
  static Future<void> saveUser(User user) async {
    await _userBox?.put(user.id, user.toJson());
  }

  static User? getUser(String id) {
    final data = _userBox?.get(id);
    return data != null ? User.fromJson(Map<String, dynamic>.from(data)) : null;
  }

  static List<User> getAllUsers() {
    return _userBox?.values
        .map((e) => User.fromJson(Map<String, dynamic>.from(e)))
        .toList() ?? [];
  }

  // Farm Input operations
  static Future<void> saveFarmInput(FarmInput input) async {
    await _farmInputBox?.add(input.toJson());
  }

  static List<FarmInput> getFarmInputs(String userId) {
    return _farmInputBox?.values
        .map((e) => FarmInput.fromJson(Map<String, dynamic>.from(e)))
        .where((input) => input.userId == userId)
        .toList() ?? [];
  }

  // Livestock Input operations
  static Future<void> saveLivestockInput(LivestockInput input) async {
    await _livestockInputBox?.add(input.toJson());
  }

  static List<LivestockInput> getLivestockInputs(String userId) {
    return _livestockInputBox?.values
        .map((e) => LivestockInput.fromJson(Map<String, dynamic>.from(e)))
        .where((input) => input.userId == userId)
        .toList() ?? [];
  }

  // Farm Data operations
  static Future<void> saveFarmData(FarmData data) async {
    await _farmDataBox?.put(data.id, data.toJson());
  }

  static FarmData? getFarmData(String id) {
    final data = _farmDataBox?.get(id);
    return data != null ? FarmData.fromJson(Map<String, dynamic>.from(data)) : null;
  }

  // Crop Info operations
  static Future<void> saveCropInfo(CropInfo info) async {
    await _cropInfoBox?.put(info.id, info.toJson());
  }

  static List<CropInfo> getAllCropInfo() {
    return _cropInfoBox?.values
        .map((e) => CropInfo.fromJson(Map<String, dynamic>.from(e)))
        .toList() ?? [];
  }

  static CropInfo? getCropInfo(String id) {
    final data = _cropInfoBox?.get(id);
    return data != null ? CropInfo.fromJson(Map<String, dynamic>.from(data)) : null;
  }

  static Future<void> close() async {
    await _userBox?.close();
    await _farmInputBox?.close();
    await _farmDataBox?.close();
    await _cropInfoBox?.close();
    await _livestockInputBox?.close();
  }
}
