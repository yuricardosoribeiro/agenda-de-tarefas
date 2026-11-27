import 'package:agenda_de_tarefas/componentes/botao_icone.dart';
import 'package:agenda_de_tarefas/componentes/caixa_brutalista.dart';
import 'package:agenda_de_tarefas/modelos/tarefa.dart';
import 'package:agenda_de_tarefas/tema/cores.dart';
import 'package:agenda_de_tarefas/tema/estilos.dart';
import 'package:material_ui/material_ui.dart';

class CartaoTarefa extends StatelessWidget {
  const CartaoTarefa({
    super.key,
    required this.tarefa,
    required this.aoAlternar,
    required this.aoRemover,
  });

  final Tarefa tarefa;
  final VoidCallback aoAlternar;
  final VoidCallback aoRemover;

  @override
  Widget build(BuildContext context) {
    final concluida = tarefa.concluida;

    return CaixaBrutalista(
      cor: concluida ? Cores.limao : Cores.branco,
      padding: const EdgeInsets.fromLTRB(12, 10, 10, 10),
      raio: 14,
      sombra: 4,
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              checked: concluida,
              label: tarefa.titulo,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: aoAlternar,
                child: Row(
                  children: [
                    _CaixaDeMarcar(marcada: concluida),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        tarefa.titulo,
                        style: Estilos.corpo.copyWith(
                          decoration: concluida ? TextDecoration.lineThrough : null,
                          decorationColor: Cores.tinta,
                          decorationThickness: 2.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          BotaoIcone(
            icone: Icons.delete_outline_rounded,
            descricao: 'Remover ${tarefa.titulo}',
            cor: Cores.rosa,
            tamanho: 38,
            tamanhoIcone: 22,
            sombra: 3,
            aoPressionar: aoRemover,
          ),
        ],
      ),
    );
  }
}

class _CaixaDeMarcar extends StatelessWidget {
  const _CaixaDeMarcar({required this.marcada});

  final bool marcada;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: marcada ? Cores.azul : Cores.amarelo,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Cores.tinta, width: 3),
      ),
      child: marcada
          ? const Icon(Icons.check_rounded, color: Cores.branco, size: 20)
          : null,
    );
  }
}
