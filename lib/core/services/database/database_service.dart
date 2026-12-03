import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

/// Local database service (sqflite)
class DatabaseService {
  static const String _dbName = 'zc_hpp.db';
  static const int _maxVersion = 1;

  Database? _db;
  bool _isInitialized = false;

  Database get db => _db!;

  bool get isInitialized => _isInitialized;

  /// Initialize database
  Future<void> init() async {
    await _open();
    _isInitialized = true;
  }

  /// Ensure database is initialized (safe to call multiple times)
  Future<void> ensureInit() async {
    if (!_isInitialized) {
      await init();
    }
  }

  Future<void> openWithPath(String path, {int version = 1}) async {
    await _close();
    await _open(path, version);
  }

  Future<void> _open([String? path, int? version]) async {
    final dir = await getApplicationDocumentsDirectory();
    final dbPath = path ?? p.join(dir.path, _dbName);
    await _close();
    _db = await _openDatabase(dbPath, version: version ?? _maxVersion);
  }

  Future<void> _close() async {
    await _db?.close();
    _db = null;
  }

  Future<void> close() async {
    _isInitialized = false;
    await _close();
  }

  Future<Database> getDb() async {
    if (_db == null) {
      await init();
    }
    return _db!;
  }

  Future<void> clearDb() async {
    _isInitialized = false;
    await _close();
  }
}

/// Bridge to sqflite top-level openDatabase (avoids shadowing)
Future<Database> _openDatabase(String path, {int version = 1}) async {
  return await openDatabase(path, version: version);
}
