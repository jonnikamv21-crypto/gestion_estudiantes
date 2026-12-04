
import '../database/database_helper.dart';
import '../models/estudiante.dart';

class EstudianteRepository {
  final DatabaseHelper databaseHelper = DatabaseHelper.instance;

  // Registrar estudiante
  Future<int> registrar(Estudiante estudiante) async {
    final db = await databaseHelper.database;

    return await db.insert(
      'estudiantes',
      estudiante.toMap(),
    );
  }

  // Listar todos los estudiantes
  Future<List<Estudiante>> listar() async {
    final db = await databaseHelper.database;

    final resultado = await db.query(
      'estudiantes',
      orderBy: 'codigo DESC',
    );

    return resultado.map((map) {
      return Estudiante.fromMap(map);
    }).toList();
  }

  // Buscar estudiante por nombre o código
  Future<List<Estudiante>> buscar(String texto) async {
    final db = await databaseHelper.database;

    final resultado = await db.query(
      'estudiantes',
      where: 'nombres_apellidos LIKE ? OR CAST(codigo AS TEXT) LIKE ?',
      whereArgs: ['%$texto%', '%$texto%'],
    );

    return resultado.map((map) {
      return Estudiante.fromMap(map);
    }).toList();
  }

  // Actualizar estudiante
  Future<int> actualizar(Estudiante estudiante) async {
    final db = await databaseHelper.database;

    return await db.update(
      'estudiantes',
      estudiante.toMap(),
      where: 'codigo = ?',
      whereArgs: [estudiante.codigo],
    );
  }

  // Eliminar estudiante
  Future<int> eliminar(int codigo) async {
    final db = await databaseHelper.database;

    return await db.delete(
      'estudiantes',
      where: 'codigo = ?',
      whereArgs: [codigo],
    );
  }
}
