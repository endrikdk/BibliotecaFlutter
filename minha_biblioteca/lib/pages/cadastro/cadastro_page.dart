import 'package:flutter/material.dart';

import '../../data/models/livro.dart';
import '../../data/repositories/livro_repository.dart';

class CadastroPage extends StatefulWidget {
  const CadastroPage({Key? key}) : super(key: key);

  @override
  State<CadastroPage> createState() => _CadastroPageState();
}

class _CadastroPageState extends State<CadastroPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _tituloController = TextEditingController();
  final TextEditingController _autorController = TextEditingController();
  final TextEditingController _anoController = TextEditingController();
  final TextEditingController _editoraController = TextEditingController();

  final LivroRepository _repository = LivroRepository();

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final livro = Livro(
      titulo: _tituloController.text.trim(),
      autor: _autorController.text.trim(),
      anoPublicacao: int.tryParse(_anoController.text.trim()) ?? 0,
      editora: _editoraController.text.trim(),
    );
    await _repository.add(livro);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cadastrar Livro')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(controller: _tituloController, decoration: const InputDecoration(labelText: 'Título'), validator: (v) => v!.isEmpty ? 'Informe o título' : null),
              TextFormField(controller: _autorController, decoration: const InputDecoration(labelText: 'Autor'), validator: (v) => v!.isEmpty ? 'Informe o autor' : null),
              TextFormField(controller: _anoController, decoration: const InputDecoration(labelText: 'Ano de publicação'), keyboardType: TextInputType.number),
              TextFormField(controller: _editoraController, decoration: const InputDecoration(labelText: 'Editora')),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: _save, child: const Text('Salvar')),
            ],
          ),
        ),
      ),
    );
  }
}
