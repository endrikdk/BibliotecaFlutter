import 'package:flutter/material.dart';
import '../data/models/livro.dart';

class BookTile extends StatelessWidget {
  final Livro livro;
  final int index;
  final VoidCallback? onDelete;

  const BookTile({Key? key, required this.livro, required this.index, this.onDelete}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(livro.titulo),
      subtitle: Text('${livro.autor} • ${livro.anoPublicacao > 0 ? livro.anoPublicacao : 'Ano desconhecido'}'),
      trailing: IconButton(icon: const Icon(Icons.delete), onPressed: onDelete),
    );
  }
}
