import 'package:sqflite/sqflite.dart';

class User {
  int id;
  String nombre;
  String password;

  User({
    required this.id,
    required this.nombre,
    required this.password,
  });

  static Future<User?> validarUsuario(String n, String p, Database db) async {
    List<Map<String, dynamic>> resultado = await db.query(
      'usuario',
      where: 'nombre = ? AND pass = ?',
      whereArgs: [n, p],
    );

    if (resultado.isNotEmpty) {
      final user = resultado.first;
      return User(
        id: user['id'],
        nombre: user['nombre'],
        password: user['pass'],
      );
    } else {
      return null;
    }

  }
}
