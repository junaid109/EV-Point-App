import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String keyCarReg = 'car_reg';
  static const String keyCarMake = 'car_make';
  static const String keySessions = 'charging_sessions';

  Future<void> saveCarDetails(String reg, String make) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(keyCarReg, reg);
    await prefs.setString(keyCarMake, make);
  }

  Future<Map<String, String>?> getCarDetails() async {
    final prefs = await SharedPreferences.getInstance();
    final reg = prefs.getString(keyCarReg);
    final make = prefs.getString(keyCarMake);
    if (reg != null && make != null) {
      return {'reg': reg, 'make': make};
    }
    return null;
  }

  Future<void> saveSession(ChargingSession session) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> sessions = prefs.getStringList(keySessions) ?? [];
    sessions.add(jsonEncode(session.toMap()));
    await prefs.setStringList(keySessions, sessions);
  }

  Future<List<ChargingSession>> getSessions() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> sessions = prefs.getStringList(keySessions) ?? [];
    return sessions
        .map((s) => ChargingSession.fromMap(jsonDecode(s)))
        .toList()
        .reversed
        .toList(); // Newest first
  }
  
  Future<void> clearAll() async {
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
  }
}

class ChargingSession {
  final DateTime date;
  final double kwh;
  final double cost;
  final String location;

  ChargingSession({
    required this.date,
    required this.kwh,
    required this.cost,
    required this.location,
  });

  Map<String, dynamic> toMap() {
    return {
      'date': date.toIso8601String(),
      'kwh': kwh,
      'cost': cost,
      'location': location,
    };
  }

  factory ChargingSession.fromMap(Map<String, dynamic> map) {
    return ChargingSession(
      date: DateTime.parse(map['date']),
      kwh: map['kwh'],
      cost: map['cost'],
      location: map['location'],
    );
  }
}
