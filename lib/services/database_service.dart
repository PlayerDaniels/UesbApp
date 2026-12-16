// lib/services/database_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/aluno.dart';

// Serviço que concentra o acesso ao banco, separando persistência da interface.
class DatabaseService {
  // Singleton: uma única instância durante a execução.
  static final DatabaseService _instancia = DatabaseService._interno();

  // Instância padrão do Firestore, já inicializado no main.
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Construtor privado: impede criar instâncias de fora da classe.
  DatabaseService._interno();

  // Factory sempre devolve a instância única.
  factory DatabaseService() => _instancia;

  // Referência à coleção 'alunos'.
  CollectionReference<Map<String, dynamic>> get _alunosRef =>
      _firestore.collection('alunos');

  // Grava um aluno; a matrícula é o ID do documento.
  Future<void> salvarAluno(Aluno aluno) async {
    final documento = _alunosRef.doc(aluno.id.toString());
    bool gravou;
    try {
      // A transação devolve true se gravou e false se a matrícula já existia.
      gravou = await _firestore.runTransaction<bool>((transacao) async {
        final existente = await transacao.get(documento);
        if (existente.exists) {
          return false;
        }
        transacao.set(documento, aluno.toMap());
        return true;
      });
    } catch (e) {
      throw Exception('Falha ao gravar no Firestore: $e');
    }
    // O erro de duplicidade é lançado fora da transação, mantendo o tipo.
    if (!gravou) {
      throw StateError('Já existe um aluno com essa matrícula.');
    }
  }

  // Consulta a coleção e devolve uma lista de objetos Aluno.
  Future<List<Aluno>> listarAlunos() async {
    try {
      final consulta = await _alunosRef.get();
      return consulta.docs.map((doc) => Aluno.fromMap(doc.data())).toList();
    } catch (e) {
      throw Exception('Falha ao consultar o Firestore: $e');
    }
  }
}