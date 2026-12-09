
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
    final resposta = await SupabaseConfig.client
        .from('filmes')
        .select()
        .order('created_at', ascending: false);

    return List<Map<String, dynamic>>.from(resposta);
  }

  void ampliarImagem(BuildContext context, String imagem) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(20),

          child: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },

            child: InteractiveViewer(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),

                child: Image.network(
                  imagem,
                  fit: BoxFit.contain,

                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.broken_image,
                      color: Colors.white,
                      size: 60,
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> acessarAdmin(BuildContext context) async {
    TextEditingController senhaController = TextEditingController();

    final senha = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Acesso administrador'),

          content: TextField(
            controller: senhaController,
            obscureText: true,
            decoration: const InputDecoration(
              labelText: 'Digite a senha',
              border: OutlineInputBorder(),
            ),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancelar'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext, senhaController.text);
              },
              child: const Text('Entrar'),
            ),
          ],
        );
      },
    );

    senhaController.dispose();

    if (!mounted) return;

    if (senha == '1234') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const Admin(),
        ),
      );
    } else if (senha != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Senha incorreta!'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    const rosa = Color(0xFFD93670);
    const fundo = Color(0xFFFFF5F8);

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        scaffoldBackgroundColor: fundo,

        colorScheme: ColorScheme.fromSeed(
          seedColor: rosa,
        ),

        useMaterial3: true,
      ),

      home: Builder(
        builder: (context) {
          return Scaffold(

            // Cabeçalho
            appBar: AppBar(
              backgroundColor: rosa,
              foregroundColor: Colors.white,
              centerTitle: true,
              elevation: 2,

              title: const Text(
                'Dicas de Filmes',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),

              actions: [
                IconButton(
                  icon: const Icon(Icons.lock_outline),
                  tooltip: 'Administrador',

                  onPressed: () {
                    acessarAdmin(context);
                  },
                ),
              ],
            ),

            body: Column(
              children: [

            
                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.symmetric(
                    vertical: 24,
                    horizontal: 18,
                  ),

                  child: const Column(
                    children: [
                      Icon(
                        Icons.movie_filter_outlined,
                        color: rosa,
                        size: 38,
                      ),

                      SizedBox(height: 10),

                      Text(
                        'Encontre seu próximo filme favorito!',
                        textAlign: TextAlign.center,

                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF4A2533),
                        ),
                      ),

                      SizedBox(height: 5),

                      Text(
                        'Descubra histórias que merecem ser assistidas.',
                        textAlign: TextAlign.center,

                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),

              
                Expanded(
                  child: FutureBuilder<List<Map<String, dynamic>>>(
                    future: buscarFilmes(),

                    builder: (context, snapshot) {

                      if (snapshot.connectionState ==
                          ConnectionState.waiting) {
                        return const Center(
                          child: CircularProgressIndicator(
                            color: rosa,
                          ),
                        );
                      }

                      if (snapshot.hasError) {
                        return const Center(
                          child: Text('Erro ao carregar filmes.'),
                        );
                      }

                      if (!snapshot.hasData ||
                          snapshot.data!.isEmpty) {
                        return const Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              Icon(
                                Icons.movie_outlined,
                                size: 60,
                                color: rosa,
                              ),

                              SizedBox(height: 10),

                              Text(
                                'Nenhum filme cadastrado ainda.',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        );
                      }

                      final filmes = snapshot.data!;

                      return ListView.builder(
                        padding: const EdgeInsets.only(
                          left: 14,
                          right: 14,
                          bottom: 20,
                        ),

                        itemCount: filmes.length,

                        itemBuilder: (context, index) {
                          final filme = filmes[index];

                          final imagem =
                              filme['imagem']?.toString() ?? '';

                          return Card(
                            color: Colors.white,
                            elevation: 3,
                            shadowColor: rosa.withOpacity(0.15),

                            margin: const EdgeInsets.only(
                              bottom: 16,
                            ),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),

                            clipBehavior: Clip.antiAlias,

                            child: Padding(
                              padding: const EdgeInsets.all(10),

                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [

                                
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(12),

                                    child: GestureDetector(
                                      onTap: imagem.isNotEmpty
                                          ? () {
                                              ampliarImagem(context, imagem);
                                            }
                                          : null,

                                      child: imagem.isNotEmpty
                                          ? Image.network(
                                              imagem,
                                              width: 105,
                                              height: 165,
                                              fit: BoxFit.cover,

                                              errorBuilder: (context, error, stackTrace) {
                                                return Container(
                                                  width: 105,
                                                  height: 165,
                                                  color: const Color(0xFFFCE4EC),

                                                  child: const Icon(
                                                    Icons.movie_outlined,
                                                    color: rosa,
                                                    size: 40,
                                                  ),
                                                );
                                              },
                                            )
                                          : Container(
                                              width: 105,
                                              height: 165,
                                              color: const Color(0xFFFCE4EC),

                                              child: const Icon(
                                                Icons.movie_outlined,
                                                color: rosa,
                                                size: 40,
                                              ),
                                            ),
                                    ),
                                  ),

                                  const SizedBox(width: 12),

                                  // Informações do filme
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,

                                      children: [

                                        // Título
                                        Text(
                                          filme['titulo']?.toString() ?? '',

                                          style: const TextStyle(
                                            fontSize: 17,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF4A2533),
                                          ),
                                        ),

                                        const SizedBox(height: 7),

                                        // Sinopse
                                        Text(
                                          filme['sinopse']?.toString() ?? '',

                                          style: const TextStyle(
                                            fontSize: 12,
                                            height: 1.4,
                                            color: Colors.black87,
                                          ),
                                        ),

                                        const SizedBox(height: 9),

                                        
                                        Row(
                                          children: [
                                            const Icon(
                                              Icons.star_rounded,
                                              color: Color(0xFFFFB300),
                                              size: 20,
                                            ),

                                            const SizedBox(width: 4),

                                            Text(
                                              '${filme['avaliacao'] ?? ''}/10',

                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 13,
                                              ),
                                            ),
                                          ],
                                        ),

                                        const SizedBox(height: 9),

                                      
                                        Container(
                                          width: double.infinity,

                                          padding: const EdgeInsets.all(9),

                                          decoration: BoxDecoration(
                                            color: const Color(0xFFFFF5F8),

                                            borderRadius:
                                                BorderRadius.circular(9),
                                          ),

                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,

                                            children: [
                                              const Text(
                                                '♡ Comentário',

                                                style: TextStyle(
                                                  color: rosa,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 12,
                                                ),
                                              ),

                                              const SizedBox(height: 4),

                                              Text(
                                                filme['comentario']
                                                        ?.toString() ??
                                                    '',

                                                style: const TextStyle(
                                                  fontSize: 11,
                                                  height: 1.3,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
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
