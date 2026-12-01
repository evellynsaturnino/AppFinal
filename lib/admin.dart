import 'package:flutter/material.dart';

import 'supabase_config.dart';

class Admin extends StatefulWidget {
  const Admin({super.key});

  @override
  State<Admin> createState() => _Admin();
}

class _Admin extends State<Admin> {
  TextEditingController titulo = TextEditingController();
  TextEditingController sinopse = TextEditingController();
  TextEditingController avaliacao = TextEditingController();
  TextEditingController imagem = TextEditingController();
  TextEditingController comentario = TextEditingController();

  Future<void> salvarFilme() async {
    try {
      await SupabaseConfig.client.from('filmes').insert({
        'titulo': titulo.text,
        'sinopse': sinopse.text,
        'avaliacao': double.parse(avaliacao.text),
        'imagem': imagem.text,
        'comentario': comentario.text,
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Filme cadastrado com sucesso!')),
      );

      titulo.clear();
      sinopse.clear();
      avaliacao.clear();
      imagem.clear();
      comentario.clear();
    } catch (erro) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Erro ao cadastrar filme: $erro')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(230, 223, 6, 78),
        title: const Text('Cadastrar Filme'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: ListView(
          children: [
            const Text('Título do filme'),
            TextField(controller: titulo),

            const SizedBox(height: 15),

            const Text('Sinopse'),
            TextField(controller: sinopse, maxLines: 3),

            const SizedBox(height: 15),

            const Text('Avaliação (0 a 10)'),
            TextField(
              controller: avaliacao,
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 15),

            const Text('Link da imagem'),
            TextField(controller: imagem),

            const SizedBox(height: 15),

            const Text('Comentário'),
            TextField(controller: comentario, maxLines: 2),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: salvarFilme,
              child: const Text('Cadastrar Filme'),
            ),
          ],
        ),
      ),
    );
  }
}
