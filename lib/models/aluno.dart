// lib/models/aluno.dart

/// Classe abstrata: molde base, não pode ser instanciada diretamente.
abstract class Pessoa {
  late int _id; // atributo privado
  String nome;

  Pessoa(this.nome);

  int get id => _id;

  // Setter com validação
  set id(int novoId) {
    if (novoId > 0) {
      _id = novoId;
    } else {
      throw ArgumentError('O identificador deve ser estritamente positivo.');
    }
  }
}

/// Mixin: reaproveita código sem herança múltipla.
mixin Ano {
  late int _ano;

  int get ano => _ano;

  set ano(int novoAno) {
    if (novoAno >= 2020 && novoAno <= DateTime.now().year + 1) {
      _ano = novoAno;
    } else {
      throw ArgumentError(
          'Ano letivo inválido (deve estar entre 2020 e o próximo ano).');
    }
  }
}

/// Aluno herda de Pessoa e incorpora o mixin Ano.
class Aluno extends Pessoa with Ano {
  double nota1;
  double nota2;

  Aluno({
    required String nome,
    required int id,
    required int anoLetivo,
    this.nota1 = 0.0,
    this.nota2 = 0.0,
  }) : super(nome) {
    this.id = id; // aciona o setter com validação
    ano = anoLetivo; // aciona o setter do mixin
  }

  // Média calculada sob demanda
  double get media => (nota1 + nota2) / 2;

  // Objeto -> Map (formato aceito pelo Firestore)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome': nome,
      'ano': ano,
      'nota1': nota1,
      'nota2': nota2,
      'media': media,
    };
  }

  // Map -> objeto
  factory Aluno.fromMap(Map<String, dynamic> map) {
    return Aluno(
      nome: map['nome'] as String? ?? 'Sem nome',
      id: (map['id'] as num?)?.toInt() ?? 1,
      anoLetivo: (map['ano'] as num?)?.toInt() ?? DateTime.now().year,
      nota1: (map['nota1'] as num?)?.toDouble() ?? 0.0,
      nota2: (map['nota2'] as num?)?.toDouble() ?? 0.0,
    );
  }
}