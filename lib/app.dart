import 'package:agenda_de_tarefas/servicos/servico_autenticacao.dart';
import 'package:agenda_de_tarefas/servicos/servico_tarefas.dart';
import 'package:agenda_de_tarefas/telas/tela_boas_vindas.dart';
import 'package:agenda_de_tarefas/tema/tema.dart';
import 'package:material_ui/material_ui.dart';

class AgendaApp extends StatelessWidget {
  const AgendaApp({
    super.key,
    required this.autenticacao,
    required this.tarefas,
  });

  final ServicoAutenticacao autenticacao;
  final ServicoTarefas tarefas;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Agenda de Tarefas',
      debugShowCheckedModeBanner: false,
      theme: criarTema(),
      home: TelaBoasVindas(autenticacao: autenticacao, tarefas: tarefas),
    );
  }
}
