import 'package:performatic_app/database/database_helper.dart';
import 'package:performatic_app/models/computadoras_model.dart';

class ComputadorasDao {
  final database = DatabaseHelper.instance.db;

  Future<List<ComputadoraModel>> readAll() async {
    final db = database;
    final data = await db.query('computadoras');
    return data.map((e) => ComputadoraModel.fromMap(e)).toList();
  }

  Future<int> insert(ComputadoraModel compu) async {
    final db = database;
    return await db.insert('computadoras', {
      'tipo': compu.tipo,
      'marca': compu.marca,
      'cpu': compu.cpu,
      'ram': compu.ram,
      'hdd': compu.hdd,
    });
  }

  Future<void> update(ComputadoraModel compu) async {
    final db = database;
    await db.update(
      'computadoras',
      compu.toMap(),
      where: 'id = ?',
      whereArgs: [compu.id],
    );
  }

  Future<void> delete(ComputadoraModel compu) async {
    final db = database;
    await db.delete('computadoras', where: 'id = ?', whereArgs: [compu.id]);
  }
}
