import 'package:hive/hive.dart';
import '../models/farm_data.dart';

class HistoryService {
  static const String boxName = "farm_history";

  static Future<void> saveFarmData(FarmData data) async {
    final box = await Hive.openBox<FarmData>(boxName);
    await box.add(data);
  }

  static Future<List<FarmData>> getHistory() async {
    final box = await Hive.openBox<FarmData>(boxName);
    return box.values.toList();
  }

  static Future<void> clearHistory() async {
    final box = await Hive.openBox<FarmData>(boxName);
    await box.clear();
  }
}
