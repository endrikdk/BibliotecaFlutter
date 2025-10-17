import 'package:hive/hive.dart';

class Livro {
  String titulo;
  String autor;
  int anoPublicacao;
  String editora;

  Livro({
    required this.titulo,
    required this.autor,
    required this.anoPublicacao,
    required this.editora,
  });
}

class LivroAdapter extends TypeAdapter<Livro> {
  @override
  final int typeId = 0;

  @override
  Livro read(BinaryReader reader) {
    final titulo = reader.readString();
    final autor = reader.readString();
    final anoPublicacao = reader.readInt();
    final editora = reader.readString();
    return Livro(
      titulo: titulo,
      autor: autor,
      anoPublicacao: anoPublicacao,
      editora: editora,
    );
  }

  @override
  void write(BinaryWriter writer, Livro obj) {
    writer.writeString(obj.titulo);
    writer.writeString(obj.autor);
    writer.writeInt(obj.anoPublicacao);
    writer.writeString(obj.editora);
  }
}
