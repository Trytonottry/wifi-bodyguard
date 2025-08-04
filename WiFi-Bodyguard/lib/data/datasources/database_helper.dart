import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/ap_risk_model.dart';

class DatabaseHelper {
  static const _dbName = 'wifi_bodyguard.db';
  static const _dbVersion = 1;
  static const _table = 'risks';

  static Future<Database> _openDB() async =>
      openDatabase(join(await getDatabasesPath(), _dbName),
          onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_table (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            bssid TEXT,
            ssid TEXT,
            risk REAL,
            lat REAL,
            lng REAL,
            ts INTEGER
          )
        ''');
      }, version: _dbVersion);

  static Future<void> insertRisk(ApRiskModel risk) async {
    final db = await _openDB();
    await db.insert(_table, risk.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  static Future<List<ApRiskModel>> fetchRisks() async {
    final db = await _openDB();
    final maps = await db.query(_table, orderBy: 'ts DESC');
    return maps.map((m) => ApRiskModel.fromMap(m)).toList();
  }
}