// lib/teste_servico.dart (rotina provisória do Marco 2.2)
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:uesb_app/firebase_options.dart';
import 'package:uesb_app/models/aluno.dart';
import 'package:uesb_app/services/database_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const TesteServico());
}

class TesteServico extends StatefulWidget {
  const TesteServico({super.key});
  @override
  State<TesteServico> createState() => _TesteServicoState();
}

class _TesteServicoState extends State<TesteServico> {
  final List<String> _log = [];

  void _registrar(String msg) {
    debugPrint(msg);
    setState(() => _log.add(msg));
  }

  Future<void> _executar() async {
    final db = DatabaseService();
    final matricula = DateTime.now().millisecondsSinceEpoch % 1000000;

    // 1. Criar um objeto Aluno
    final aluno = Aluno(
      nome: 'Maria',
      id: matricula,
      anoLetivo: DateTime.now().year,
      nota1: 8.0,
      nota2: 6.0,
    );
    _registrar('1. Aluno criado: ${aluno.nome}, matrícula ${aluno.id}');

    // 2. Salvar
    try {
      await db.salvarAluno(aluno);
      _registrar('2. salvarAluno() executado com sucesso');
    } catch (e) {
      _registrar('2. ERRO ao salvar: $e');
      return;
    }

    // 3 e 4. Listar e conferir se o aluno aparece
    final lista = await db.listarAlunos();
    _registrar('3. listarAlunos() retornou ${lista.length} aluno(s)');
    final achou = lista.any((a) => a.id == aluno.id);
    _registrar('4. Aluno cadastrado aparece na lista? $achou');

    // 5. Tentar duplicar a mesma matrícula
    try {
      await db.salvarAluno(aluno);
      _registrar('5. ERRO: permitiu matrícula duplicada!');
    } on StateError catch (e) {
      _registrar('5. Duplicidade bloqueada: ${e.message}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Teste do DatabaseService')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ElevatedButton(
                onPressed: _executar,
                child: const Text('Executar teste'),
              ),
              const SizedBox(height: 16),
              for (final linha in _log) Text(linha),
            ],
          ),
        ),
      ),
    );
  }
}