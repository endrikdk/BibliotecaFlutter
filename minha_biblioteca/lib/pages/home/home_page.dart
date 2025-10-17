import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../data/models/livro.dart';
import '../../data/repositories/livro_repository.dart';
import '../cadastro/cadastro_page.dart';
import '../../widgets/book_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final LivroRepository _repository = LivroRepository();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Minha Biblioteca')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Theme.of(context).colorScheme.primary),
              child: const Text('Minha Biblioteca', style: TextStyle(fontSize: 20, color: Colors.white)),
            ),
            ListTile(
              leading: const Icon(Icons.library_books),
              title: const Text('Livros'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text('Sobre'),
              onTap: () {
                showAboutDialog(
                  context: context,
                  applicationName: 'Minha Biblioteca',
                  applicationVersion: '1.0.0',
                  children: const [Text('App de exemplo usando Hive.')],
                );
              },
            ),
          ],
        ),
      ),
      body: ValueListenableBuilder(
        valueListenable: _repository.listenable(),
        builder: (context, Box<Livro> box, _) {
          final livros = box.values.toList();
          if (livros.isEmpty) {
            return const Center(child: Text('Nenhum livro cadastrado.'));
          }
          return ListView.builder(
            itemCount: livros.length,
            itemBuilder: (context, index) {
              final livro = livros[index];
              return BookTile(
                livro: livro,
                index: index,
                onDelete: () async => await _repository.delete(index),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async => await Navigator.push(context, MaterialPageRoute(builder: (_) => const CadastroPage())),
        child: const Icon(Icons.add),
      ),
    );
  }
}
