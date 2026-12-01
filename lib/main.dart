import 'package:flutter/material.dart';
import 'cadastro_aula_page.dart';

final navigatorKey = GlobalKey<NavigatorState>();

final List<Map<String, String>> aulas = [
  {'Instrumento': 'Violão', 'Aluno': 'Ana Souza', 'Professor': 'Carlos Mendes'},
  {'Instrumento': 'Piano', 'Aluno': 'Pedro Lima', 'Professor': 'Helena Duarte'},
  {'Instrumento': 'Bateria', 'Aluno': 'Lucas Ferreira', 'Professor': 'Rafael Costa'},
  {'Instrumento': 'Violino', 'Aluno': 'Marina Alves', 'Professor': 'Beatriz Nogueira'},
];

class AulaPage extends StatefulWidget {
  const AulaPage({super.key});

  @override
  State<AulaPage> createState() => _AulaPageState();
}

class _AulaPageState extends State<AulaPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Aulas'),
      ),
      body: ListView.builder(
        itemCount: aulas.length,
        itemBuilder: (context, index) {
          return ListTile(
            onTap: () async {
              final aulaEditada = await Navigator.push<Map<String, String>>(
                context,
                MaterialPageRoute(
                  builder: (context) => CadastroAulaPage(
                    aula: aulas[index],
                  ),
                ),
              );

              if (aulaEditada != null) {
                setState(() {
                  aulas[index] = aulaEditada; // substitui, não adiciona
                });
              }
            },
            leading: const Icon(Icons.music_note),
            title: Text(aulas[index]['Instrumento']!),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Aluno: ${aulas[index]['Aluno']!}'),
                Text('Professor: ${aulas[index]['Professor']!}'),
              ],
            ),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.orange),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Excluir aula? :/'),
                    content: Text('${aulas[index]['Instrumento']!} - ${aulas[index]['Aluno']!}'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancelar'),
                      ),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            aulas.removeAt(index);
                          });
                          Navigator.pop(context);
                        },
                        child: const Text('Excluir'),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final novaAula = await Navigator.push<Map<String, String>>(
            context,
            MaterialPageRoute(
              builder: (context) => const CadastroAulaPage(),
            ),
          );

          if (novaAula != null) {
            setState(() {
              aulas.add(novaAula); // só o botão + adiciona
            });
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

void mainAntigo() {
  runApp(
    MaterialApp(
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text('Escola de Música'),
        ),
        body: ListView.builder(
          itemCount: aulas.length,
          itemBuilder: (context, index) {
            return ListTile(
              onTap: () async {
                final aulaEditada = await Navigator.push<Map<String, String>>(
                  navigatorKey.currentContext!,
                  MaterialPageRoute(
                    builder: (context) => CadastroAulaPage(
                      aula: aulas[index],
                    ),
                  ),
                );

                if (aulaEditada != null) {
                  aulas[index] = aulaEditada;
                }
              },
              leading: const Icon(Icons.music_note),
              title: Text(aulas[index]['Instrumento']!),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Aluno: ${aulas[index]['Aluno']!}'),
                  Text('Professor: ${aulas[index]['Professor']!}'),
                ],
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.blue),
                onPressed: () {
                  aulas.removeAt(index);
                },
              ),
            );
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            final novaAula = await Navigator.push<Map<String, String>>(
              navigatorKey.currentContext!,
              MaterialPageRoute(
                builder: (context) => const CadastroAulaPage(),
              ),
            );
            debugPrint('Aula recebida: $novaAula');
            if (novaAula != null) {
              aulas.add(novaAula);
            }
          },
          child: const Icon(Icons.add),
        ),
      ),
    ),
  );
}

void main() {
  runApp(
    MaterialApp(
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      home: const AulaPage(),
    ),
  );
}