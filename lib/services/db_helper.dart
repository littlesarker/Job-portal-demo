import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/job.dart';


import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';


class DBHelper {
  static Database? _db;
  static const String DB_NAME = 'job_portal.db';

  static Future<void> init() async {
    if (_db != null) return;

    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, DB_NAME);

    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
CREATE TABLE saved_jobs (
  id TEXT PRIMARY KEY,
  title TEXT,
  company TEXT,
  location TEXT,
  salary TEXT,
  description TEXT
)
''');
      },
    );
  }

  static Future<int> insertJob(Job job) async {
    if (_db == null) {
      await init(); // Ensure DB is initialized
    }
    return await _db!.insert(
      'saved_jobs',
      job.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  static Future<List<Job>> getSavedJobs() async {
    final res = await _db!.query('saved_jobs');
    return res.map((e) => Job.fromJson(e)).toList();
  }

  static Future<int> deleteJob(String id) async {
    return await _db!.delete('saved_jobs', where: 'id = ?', whereArgs: [id]);
  }
}
