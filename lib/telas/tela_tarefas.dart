import 'package:agenda_de_tarefas/componentes/botao_icone.dart';
import 'package:agenda_de_tarefas/componentes/caixa_brutalista.dart';
import 'package:agenda_de_tarefas/componentes/cartao_tarefa.dart';
import 'package:agenda_de_tarefas/componentes/dialogo_nova_tarefa.dart';
import 'package:agenda_de_tarefas/componentes/etiqueta.dart';
import 'package:agenda_de_tarefas/componentes/fundo_decorado.dart';
import 'package:agenda_de_tarefas/modelos/tarefa.dart';
import 'package:agenda_de_tarefas/servicos/servico_tarefas.dart';
import 'package:agenda_de_tarefas/tema/cores.dart';
import 'package:agenda_de_tarefas/tema/estilos.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class TelaTarefas extends StatelessWidget {
  const TelaTarefas({super.key, required this.tarefas, required this.dia});

  final ServicoTarefas tarefas;
  final DateTime dia;

  Future<void> _adicionar(BuildContext context) async {
    final titulo = await DialogoNovaTarefa.abrir(context, dia);
    if (titulo == null) {
      return;
    }
    tarefas.adicionar(dia, titulo);
  }

  @override
  Widget build(BuildContext context) {
    final data = DateFormat('dd/MM/yyyy').format(dia);
    final diaDaSemana = DateFormat.EEEE().format(dia);

    return Scaffold(
      floatingActionButton: BotaoIcone(
        icone: Icons.add_rounded,
        descricao: 'Adicionar tarefa',
        cor: Cores.rosa,
        tamanho: 64,
        tamanhoIcone: 38,
        sombra: 6,
        aoPressionar: () => _adicionar(context),
      ),
      body: FundoDecorado(
        corCirculo: Cores.amarelo,
        corQuadrado: Cores.azul,
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 26, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BotaoIcone(
                      icone: Icons.arrow_back_rounded,
                      descricao: 'Voltar para o calendário',
                      aoPressionar: () => Navigator.of(context).pop(),
                    ),
                    const SizedBox(height: 24),
                    Etiqueta(texto: diaDaSemana, cor: Cores.limao),
                    const SizedBox(height: 12),
                    Text(
                      'DIA $data',
                      style: Estilos.destaque.copyWith(fontSize: 36),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListenableBuilder(
                  listenable: tarefas,
                  builder: (context, _) => _ListaDoDia(
                    tarefas: tarefas.doDia(dia),
                    aoAlternar: tarefas.alternarConclusao,
                    aoRemover: tarefas.remover,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ListaDoDia extends StatelessWidget {
  const _ListaDoDia({
    required this.tarefas,
    required this.aoAlternar,
    required this.aoRemover,
  });

  final List<Tarefa> tarefas;
  final ValueChanged<int> aoAlternar;
  final ValueChanged<int> aoRemover;

  List<Widget> _secao(String titulo, Color cor, Color corTexto, List<Tarefa> itens) {
    return [
      Align(
        alignment: Alignment.centerLeft,
        child: Etiqueta(texto: '$titulo · ${itens.length}', cor: cor, corTexto: corTexto),
      ),
      const SizedBox(height: 14),
      for (final tarefa in itens)
        Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: CartaoTarefa(
            key: ValueKey(tarefa.id),
            tarefa: tarefa,
            aoAlternar: () => aoAlternar(tarefa.id),
            aoRemover: () => aoRemover(tarefa.id),
          ),
        ),
      const SizedBox(height: 12),
    ];
  }

  @override
  Widget build(BuildContext context) {
    if (tarefas.isEmpty) {
      return const _ListaVazia();
    }

    final pendentes = tarefas.where((tarefa) => !tarefa.concluida).toList();
    final concluidas = tarefas.where((tarefa) => tarefa.concluida).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 4, 26, 120),
      children: [
        if (pendentes.isNotEmpty)
          ..._secao('Pendentes', Cores.amarelo, Cores.tinta, pendentes),
        if (concluidas.isNotEmpty)
          ..._secao('Concluídas', Cores.azul, Cores.branco, concluidas),
      ],
    );
  }
}

class _ListaVazia extends StatelessWidget {
  const _ListaVazia();

  @override
  Widget build(BuildContext context) {
    return const Align(
      alignment: Alignment.topCenter,
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, 24, 26, 0),
        child: CaixaBrutalista(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.event_available_rounded, size: 44, color: Cores.tinta),
              SizedBox(height: 12),
              Text('NADA POR AQUI', style: Estilos.subtitulo),
              SizedBox(height: 6),
              Text(
                'Toque no + para adicionar a primeira tarefa do dia.',
                style: Estilos.corpo,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
