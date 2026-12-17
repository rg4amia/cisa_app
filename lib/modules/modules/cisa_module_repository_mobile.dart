import 'dart:convert';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'cisa_modules.dart';

class CisaModuleRepository {
  CisaModuleRepository._(this._database);

  static Database? _sharedDatabase;

  final Database _database;

  static Future<CisaModuleRepository> create() async {
    if (_sharedDatabase == null) {
      _sharedDatabase = await _openDatabase();
      await _seedModules(_sharedDatabase!);
    }

    return CisaModuleRepository._(_sharedDatabase!);
  }

  static Future<Database> _openDatabase() async {
    final useDesktopFfi =
        Platform.environment.containsKey('FLUTTER_TEST') ||
        kIsWeb ||
        (defaultTargetPlatform != TargetPlatform.android &&
            defaultTargetPlatform != TargetPlatform.iOS);

    if (!useDesktopFfi) {
      final directory = await getApplicationDocumentsDirectory();
      final databasePath = p.join(directory.path, 'cisa_modules.db');
      return openDatabase(
        databasePath,
        version: 1,
        onCreate: (database, version) async {
          await _createTables(database);
        },
      );
    }

    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    final databasesPath = await databaseFactory.getDatabasesPath();
    final databasePath = p.join(databasesPath, 'cisa_modules.db');
    return databaseFactory.openDatabase(
      databasePath,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: (database, version) async {
          await _createTables(database);
        },
      ),
    );
  }

  static Future<void> _createTables(DatabaseExecutor database) async {
    await database.execute('''
      CREATE TABLE IF NOT EXISTS modules (
        week INTEGER PRIMARY KEY,
        module_number INTEGER NOT NULL,
        title TEXT NOT NULL,
        goals_json TEXT NOT NULL,
        key_points_json TEXT NOT NULL,
        summary TEXT NOT NULL
      )
    ''');
  }

  static Future<void> _seedModules(Database database) async {
    final count = Sqflite.firstIntValue(
      await database.rawQuery('SELECT COUNT(*) FROM modules'),
    );
    if ((count ?? 0) > 0) {
      return;
    }

    final batch = database.batch();
    for (final module in cisaModules) {
      batch.insert(
        'modules',
        <String, Object?>{
          'week': module.week,
          'module_number': module.module,
          'title': module.title,
          'goals_json': jsonEncode(module.goals),
          'key_points_json': jsonEncode(module.keyPoints),
          'summary': module.summary,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    await batch.commit(noResult: true);
  }

  Future<List<CisaModuleContent>> getModules() async {
    final rows = await _database.query(
      'modules',
      orderBy: 'week ASC',
    );

    return rows
        .map(
          (row) => CisaModuleContent(
            week: row['week'] as int,
            module: row['module_number'] as int,
            title: row['title'] as String,
            goals: List<String>.from(
              jsonDecode(row['goals_json'] as String) as List<dynamic>,
            ),
            keyPoints: List<String>.from(
              jsonDecode(row['key_points_json'] as String) as List<dynamic>,
            ),
            summary: row['summary'] as String,
          ),
        )
        .toList(growable: false);
  }
}
