import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/tarif.dart';

class VeritabaniYoneticisi {
  // Singleton pattern - tek bir veritabanı örneği
  static final VeritabaniYoneticisi _instance = VeritabaniYoneticisi._internal();
  static Database? _veritabani;

  factory VeritabaniYoneticisi() => _instance;
  VeritabaniYoneticisi._internal();

  // Veritabanını al (yoksa oluştur)
  Future<Database> get veritabani async {
    if (_veritabani != null) return _veritabani!;
    _veritabani = await _veritabaniniOlustur();
    return _veritabani!;
  }

  Future<Database> _veritabaniniOlustur() async {
    // Veritabanı dosyasının yolunu belirle
    String yol = join(await getDatabasesPath(), 'tarif_defteri.db');

    return await openDatabase(
      yol,
      version: 2,
      onCreate: (db, version) async {
        // Tarifler tablosunu oluştur
        await db.execute('''
          CREATE TABLE tarifler (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            ad TEXT NOT NULL,
            kategori TEXT NOT NULL,
            malzemeler TEXT NOT NULL,
            yapilis TEXT NOT NULL,
            fotografYolu TEXT,
            favori INTEGER DEFAULT 0,
            hazirlamaSuresi INTEGER DEFAULT 0,
            olusturmaTarihi TEXT NOT NULL
          )
        ''');
        
        // Kullanıcılar tablosunu oluştur
        await db.execute('''
          CREATE TABLE kullanicilar (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            email TEXT UNIQUE NOT NULL,
            sifre TEXT NOT NULL
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('''
            CREATE TABLE kullanicilar (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              email TEXT UNIQUE NOT NULL,
              sifre TEXT NOT NULL
            )
          ''');
        }
      },
    );
  }

  // ---- Kullanıcı İşlemleri ----

  Future<int> kullaniciKaydet(String email, String sifre) async {
    final db = await veritabani;
    try {
      return await db.insert('kullanicilar', {
        'email': email,
        'sifre': sifre,
      });
    } catch (e) {
      if (e.toString().contains('UNIQUE constraint failed')) {
        throw Exception('Bu e-posta adresi zaten kullanılıyor.');
      }
      throw Exception('Kayıt olurken hata oluştu: $e');
    }
  }

  Future<bool> kullaniciGiris(String email, String sifre) async {
    final db = await veritabani;
    try {
      final List<Map<String, dynamic>> maps = await db.query(
        'kullanicilar',
        where: 'email = ? AND sifre = ?',
        whereArgs: [email, sifre],
      );
      return maps.isNotEmpty;
    } catch (e) {
      throw Exception('Giriş yapılırken hata oluştu: $e');
    }
  }

  // ---- CRUD İşlemleri ----

  // Yeni tarif ekle
  Future<int> tarifEkle(Tarif tarif) async {
    final db = await veritabani;
    try {
      return await db.insert('tarifler', tarif.toMap(),
          conflictAlgorithm: ConflictAlgorithm.replace);
    } catch (e) {
      throw Exception('Tarif eklenirken hata oluştu: $e');
    }
  }

  // Tüm tarifleri getir
  Future<List<Tarif>> tumTarifleriGetir() async {
    final db = await veritabani;
    try {
      final List<Map<String, dynamic>> maps =
          await db.query('tarifler', orderBy: 'olusturmaTarihi DESC');
      return maps.map((map) => Tarif.fromMap(map)).toList();
    } catch (e) {
      throw Exception('Tarifler getirilirken hata oluştu: $e');
    }
  }

  // Kategoriye göre tarifleri getir
  Future<List<Tarif>> kategoriyeGoreTarifleriGetir(String kategori) async {
    final db = await veritabani;
    try {
      final List<Map<String, dynamic>> maps = await db.query(
        'tarifler',
        where: 'kategori = ?',
        whereArgs: [kategori],
        orderBy: 'olusturmaTarihi DESC',
      );
      return maps.map((map) => Tarif.fromMap(map)).toList();
    } catch (e) {
      throw Exception('Tarifler getirilirken hata oluştu: $e');
    }
  }

  // Favorileri getir
  Future<List<Tarif>> favorileriGetir() async {
    final db = await veritabani;
    try {
      final List<Map<String, dynamic>> maps = await db.query(
        'tarifler',
        where: 'favori = ?',
        whereArgs: [1],
        orderBy: 'olusturmaTarihi DESC',
      );
      return maps.map((map) => Tarif.fromMap(map)).toList();
    } catch (e) {
      throw Exception('Favoriler getirilirken hata oluştu: $e');
    }
  }

  // Tarif ara
  Future<List<Tarif>> tarifAra(String aramaMetni) async {
    final db = await veritabani;
    try {
      final List<Map<String, dynamic>> maps = await db.query(
        'tarifler',
        where: 'ad LIKE ?',
        whereArgs: ['$aramaMetni%'],
        orderBy: 'olusturmaTarihi DESC',
      );
      return maps.map((map) => Tarif.fromMap(map)).toList();
    } catch (e) {
      throw Exception('Arama sırasında hata oluştu: $e');
    }
  }

  // Tarif güncelle
  Future<int> tarifGuncelle(Tarif tarif) async {
    final db = await veritabani;
    try {
      return await db.update(
        'tarifler',
        tarif.toMap(),
        where: 'id = ?',
        whereArgs: [tarif.id],
      );
    } catch (e) {
      throw Exception('Tarif güncellenirken hata oluştu: $e');
    }
  }

  // Favori durumunu değiştir
  Future<void> favoriDegistir(int id, bool favori) async {
    final db = await veritabani;
    try {
      await db.update(
        'tarifler',
        {'favori': favori ? 1 : 0},
        where: 'id = ?',
        whereArgs: [id],
      );
    } catch (e) {
      throw Exception('Favori güncellenirken hata oluştu: $e');
    }
  }

  // Tarif sil
  Future<int> tarifSil(int id) async {
    final db = await veritabani;
    try {
      return await db.delete(
        'tarifler',
        where: 'id = ?',
        whereArgs: [id],
      );
    } catch (e) {
      throw Exception('Tarif silinirken hata oluştu: $e');
    }
  }

  // Veritabanını kapat
  Future<void> kapat() async {
    final db = await veritabani;
    db.close();
  }
}
