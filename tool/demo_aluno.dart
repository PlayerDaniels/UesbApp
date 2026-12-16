import 'package:uesb_app/models/aluno.dart';

void main() {
  // 1. Criação do objeto
  final maria = Aluno(
    nome: 'Maria',
    id: 1234,
    anoLetivo: DateTime.now().year,
    nota1: 8.0,
    nota2: 6.0,
  );
  print('Aluno criado: ${maria.nome}, matrícula ${maria.id}, ano ${maria.ano}');

  // 2. Média (deve dar 7.0)
  print('Média: ${maria.media}');

  // 3. Objeto -> Map
  final mapa = maria.toMap();
  print('Map: $mapa');

  // 4. Map -> objeto
  final reconstruida = Aluno.fromMap(mapa);
  print('Reconstruído: ${reconstruida.nome}, média ${reconstruida.media}');

  // 5. Matrícula inválida
  try {
    Aluno(nome: 'Teste', id: -5, anoLetivo: DateTime.now().year);
  } catch (e) {
    print('Matrícula inválida: $e');
  }

  // 6. Ano letivo inválido
  try {
    Aluno(nome: 'Teste', id: 10, anoLetivo: 2010);
  } catch (e) {
    print('Ano inválido: $e');
  }
}