import 'package:app_uesb_academico/models/aluno.dart';

void main() {
  // 1. Criar um objeto Aluno com os dados solicitados pelo professor.
  final aluno = Aluno(
    nome: 'Maria',
    id: 1234,
    anoLetivo: DateTime.now().year,
    nota1: 8.0,
    nota2: 6.0,
  );

  print('===== 1. CRIAÇÃO DO ALUNO =====');
  print('Nome: ${aluno.nome}');
  print('Matrícula: ${aluno.id}');
  print('Ano letivo: ${aluno.ano}');
  print('Nota 1: ${aluno.nota1}');
  print('Nota 2: ${aluno.nota2}');

  // 2. Consultar a média das notas.
  print('\n===== 2. CÁLCULO DA MÉDIA =====');
  print('Média: ${aluno.media}');

  // 3. Converter o objeto Aluno para Map.
  print('\n===== 3. CONVERSÃO PARA MAP =====');
  final dados = aluno.toMap();
  print(dados);

  // 4. Reconstruir o objeto Aluno a partir do Map.
  print('\n===== 4. RECONSTRUÇÃO COM FROMMAP =====');
  final alunoReconstruido = Aluno.fromMap(dados);
  print('Nome: ${alunoReconstruido.nome}');
  print('Matrícula: ${alunoReconstruido.id}');
  print('Ano letivo: ${alunoReconstruido.ano}');
  print('Média: ${alunoReconstruido.media}');

  // 5. Testar a validação de matrícula inválida.
  print('\n===== 5. TESTE DE MATRÍCULA INVÁLIDA =====');
  try {
    aluno.id = 0;
  } catch (e) {
    print('Validação realizada: $e');
  }

  // 6. Testar a validação de ano letivo inválido.
  print('\n===== 6. TESTE DE ANO LETIVO INVÁLIDO =====');
  try {
    aluno.ano = 2019;
  } catch (e) {
    print('Validação realizada: $e');
  }
}
