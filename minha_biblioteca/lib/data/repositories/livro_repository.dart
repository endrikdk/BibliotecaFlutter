import 'package:hive/hive.dart';
import 'package:flutter/foundation.dart'; // <- adicione isso
import 'package:hive_flutter/adapters.dart';
import '../models/livro.dart';

class LivroRepository {
  static const String boxName = 'livrosBox';

  Box<Livro> get _box => Hive.box<Livro>(boxName);

  List<Livro> getAll() => _box.values.toList();

  ValueListenable<Box<Livro>> listenable() => _box.listenable();

  Future<void> add(Livro livro) async => _box.add(livro);

  Future<void> delete(int index) async => _box.deleteAt(index);
}
