
import 'package:flutter/material.dart';

import 'supabase_config.dart';
import 'admin.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseConfig.inicializar();

  runApp(const MainFull());
}

class MainFull extends StatefulWidget {
  const MainFull({super.key});

  @override
  State<MainFull> createState() => _MainApp();
}

class _MainApp extends State<MainFull> {
  Future<List<Map<String, dynamic>>> buscarFilmes() async {
    final dados = await SupabaseConfig.client
        .from('filmes')
        .select();

    return List<Map<String, dynamic>>.from(dados);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(
              backgroundColor: const Color.fromARGB(230, 223, 6, 78),
              title: const Text('Dicas de Filmes'),
              actions: [
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Admin(),
                      ),
                    );
                  },
                ),
              ],
            ),

            body: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(20),
                  child: Text(
                    'Encontre seu próximo filme favorito!',
                    style: TextStyle(fontSize: 20),
                  ),
                ),

                Expanded(
                  child: FutureBuilder(
                    future: buscarFilmes(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState ==
                          ConnectionState.waiting) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }

                      if (snapshot.hasError) {
                        return const Center(
                          child: Text('Erro ao carregar os filmes.'),
                        );
                      }

                      final filmes = snapshot.data ?? [];

                      if (filmes.isEmpty) {
                        return const Center(
                          child: Text('Nenhum filme cadastrado ainda.'),
                        );
                      }

                      return ListView.builder(
                        padding: const EdgeInsets.all(12),
                        itemCount: filmes.length,
                        itemBuilder: (context, index) {
                          final filme = filmes[index];

                          return Card(
                            margin: const EdgeInsets.only(bottom: 18),
                            child: Padding(
                              padding: const EdgeInsets.all(15),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    filme['titulo'] ?? 'Sem título',
                                    style: const TextStyle(
                                      fontSize: 21,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 12),

                                  if (filme['imagem'] != null &&
                                      filme['imagem'].toString().isNotEmpty)
                                    Image.network(
                                      filme['imagem'],
                                      height: 250,
                                      width: double.infinity,
                                      fit: BoxFit.contain,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        return const SizedBox(
                                          height: 150,
                                          child: Center(
                                            child: Text(
                                              'Imagem indisponível',
                                            ),
                                          ),
                                        );
                                      },
                                    ),

                                  const SizedBox(height: 12),

                                  const Text(
                                    'Sinopse',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  Text(filme['sinopse'] ?? ''),

                                  const SizedBox(height: 12),

                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.star,
                                        color: Colors.amber,
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        'Avaliação: ${filme['avaliacao']}/10',
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 12),

                                  const Text(
                                    'Comentário',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  Text(
                                    filme['comentario'] ?? 'Sem comentário',
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
