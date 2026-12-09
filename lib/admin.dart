import 'package:flutter/material.dart';
import 'supabase_config.dart';

class Admin extends StatefulWidget {
  const Admin({super.key});

  @override
  State<Admin> createState() => _Admin();
}

class _Admin extends State<Admin> {
  final Color rosa = const Color(0xFFD93670);
  final Color fundo = const Color(0xFFFFF5F8);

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
        const SnackBar(
          content: Text('Filme cadastrado com sucesso!'),
          backgroundColor: Color(0xFFD93670),
        ),
      );

      titulo.clear();
      sinopse.clear();
      avaliacao.clear();
      imagem.clear();
      comentario.clear();

    } catch (erro) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao cadastrar filme: $erro')),
      );
    }
  }

  InputDecoration estiloCampo(String texto, IconData icone) {
    return InputDecoration(
      labelText: texto,
      prefixIcon: Icon(icone, color: rosa),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: rosa.withOpacity(0.3)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: rosa.withOpacity(0.3)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: rosa, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fundo,

      appBar: AppBar(
        backgroundColor: rosa,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Cadastrar Filme',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),

        children: [
          const Icon(
            Icons.movie_creation_outlined,
            size: 55,
            color: Color(0xFFD93670),
          ),

          const SizedBox(height: 10),

          const Text(
            'Adicionar um novo filme',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: Color(0xFFD93670),
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Preencha as informações para compartilhar uma dica.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.black54),
          ),

          const SizedBox(height: 25),

          TextField(
            controller: titulo,
            decoration: estiloCampo('Título do filme', Icons.movie_outlined),
          ),

          const SizedBox(height: 16),

          TextField(
            controller: sinopse,
            maxLines: 3,
            decoration: estiloCampo('Sinopse', Icons.description_outlined),
          ),

          const SizedBox(height: 16),

          TextField(
            controller: avaliacao,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: estiloCampo('Avaliação (0 a 10)', Icons.star_outline),
          ),

          const SizedBox(height: 16),

          TextField(
            controller: imagem,
            decoration: estiloCampo('Link da imagem', Icons.image_outlined),
          ),

          const SizedBox(height: 16),

          TextField(
            controller: comentario,
            maxLines: 2,
            decoration: estiloCampo('Comentário', Icons.favorite_border),
          ),

          const SizedBox(height: 25),

          ElevatedButton.icon(
            onPressed: salvarFilme,
            icon: const Icon(Icons.add),
            label: const Text('Cadastrar Filme'),
            style: ElevatedButton.styleFrom(
              backgroundColor: rosa,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
