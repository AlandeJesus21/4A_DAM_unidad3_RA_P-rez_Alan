import 'package:sqflite/sqflite.dart';
import 'package:staygo/models/propiedad.dart';

class Conect {
  static Future<Database> conecta() async {
    final path = '${await getDatabasesPath()}/StayGO.db';

    return openDatabase(
      path,
      version: 2, // <--- IMPORTANTE: CAMBIAR VERSIÓN
      onCreate: (db, version) async {
        await _crearTablas(db);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        await db.execute('DROP TABLE IF EXISTS propiedades');
        await _crearTablas(db);
      },
    );
  }

  static Future<void> _crearTablas(Database db) async {
    await db.execute('''
      CREATE TABLE propiedades (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        Titulo TEXT,
        Direccion TEXT,
        precio TEXT,
        Descripcion TEXT,
        ocupado INTEGER,

        barrio TEXT,
        calle TEXT,
        numero TEXT,
        tipoPropiedad TEXT,
        tipoPago TEXT,
        servicios TEXT,
        cercaniaHospitales TEXT,
        cercaniaEscuelas TEXT,
        imagenes TEXT
      )
    ''');
    await db.execute('''
      CREATE TABLE usuario (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT,
        pass TEXT
      )
    ''');

    // Insertar usuario
    await db.insert('usuario', {'nombre': 'arrendador', 'pass': '1234'});
  }

  // Obtener lista
  static Future<List<Propiedad>> obtenerPropiedades(Database db) async {
    final data = await db.query('propiedades');
    return data.map((e) => Propiedad.fromMap(e)).toList();
  }

  // Insertar
  static Future<int> insertarPropiedad(Database db, Propiedad p) async {
    return await db.insert('propiedades', p.toMap());
  }

  // Editar
  static Future<int> editarPropiedad(Database db, Propiedad p) async {
    return await db.update(
      'propiedades',
      p.toMap(),
      where: 'id = ?',
      whereArgs: [p.id],
    );
  }

  // Eliminar
  static Future<int> eliminarPropiedad(Database db, int id) async {
    return await db.delete('propiedades', where: 'id = ?', whereArgs: [id]);
  }
}
