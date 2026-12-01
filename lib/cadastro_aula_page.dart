import 'package:flutter/material.dart';

class CadastroAulaPage extends StatefulWidget {
  final Map<String, String>? aula;
  const CadastroAulaPage({super.key, this.aula});

  @override
  State<CadastroAulaPage> createState() {
    return _CadastroAulaPageState();
  }
}

class _CadastroAulaPageState extends State<CadastroAulaPage> {

  final instrumentoController = TextEditingController();
  final alunoController = TextEditingController();
  final professorController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.aula != null){
      instrumentoController.text = widget.aula!['Instrumento']??'';
      alunoController.text = widget.aula!['Aluno']??'';
      professorController.text = widget.aula!['Professor']??'';
    }
  }

  @override
  void dispose() {
    instrumentoController.dispose();
    alunoController.dispose();
    professorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Cadastrar aula'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: instrumentoController,
              keyboardType: TextInputType.text,
              decoration: const InputDecoration(
                labelText: 'Instrumento',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),
            TextField(
              controller: alunoController,
              keyboardType: TextInputType.text,
              decoration: const InputDecoration(
                labelText: 'Aluno',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),
            TextField(
              controller: professorController,
              keyboardType: TextInputType.text,
              decoration: const InputDecoration(
                labelText: 'Professor',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                String instrumento = instrumentoController.text;
                String aluno = alunoController.text;
                String professor = professorController.text;

                if (instrumento.trim().isEmpty ||
                    aluno.trim().isEmpty ||
                    professor.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Preenche tudo ae paizão'),
                    ),
                  );
                  return;
                }

                Navigator.pop(context, {
                  'Instrumento': instrumento.trim(),
                  'Aluno': aluno.trim(),
                  'Professor': professor.trim(),
                });
              },
              child: const Text('Salvar'),
            ),
          ],
        ),
      ),
    );
  }
}