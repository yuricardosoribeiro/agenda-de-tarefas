import 'package:agenda_de_tarefas/componentes/botao_brutalista.dart';
import 'package:agenda_de_tarefas/componentes/caixa_brutalista.dart';
import 'package:agenda_de_tarefas/componentes/campo_brutalista.dart';
import 'package:agenda_de_tarefas/componentes/etiqueta.dart';
import 'package:agenda_de_tarefas/tema/cores.dart';
import 'package:agenda_de_tarefas/tema/estilos.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class DialogoNovaTarefa extends StatefulWidget {
  const DialogoNovaTarefa({super.key, required this.dia});

  final DateTime dia;

  static Future<String?> abrir(BuildContext context, DateTime dia) {
    return showDialog<String>(
      context: context,
      barrierColor: Cores.veu,
      builder: (_) => DialogoNovaTarefa(dia: dia),
    );
  }

  @override
  State<DialogoNovaTarefa> createState() => _DialogoNovaTarefaState();
}

class _DialogoNovaTarefaState extends State<DialogoNovaTarefa> {
  final _titulo = TextEditingController();

  @override
  void dispose() {
    _titulo.dispose();
    super.dispose();
  }

  void _confirmar() {
    final titulo = _titulo.text.trim();
    if (titulo.isEmpty) {
      return;
    }
    Navigator.of(context).pop(titulo);
  }

  @override
  Widget build(BuildContext context) {
    final data = DateFormat('dd/MM').format(widget.dia);

    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: CaixaBrutalista(
        cor: Cores.amarelo,
        padding: const EdgeInsets.all(20),
        raio: 20,
        sombra: 8,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Etiqueta(
              texto: 'para $data',
              cor: Cores.rosa,
              inclinacao: 0.03,
            ),
            const SizedBox(height: 14),
            const Text('NOVA TAREFA', style: Estilos.titulo),
            const SizedBox(height: 18),
            CampoBrutalista(
              rotulo: 'O que precisa ser feito?',
              controlador: _titulo,
              dica: 'Ex.: estudar Flutter',
              autofocus: true,
              acaoTeclado: TextInputAction.done,
              capitalizacao: TextCapitalization.sentences,
              aoEnviar: (_) => _confirmar(),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: BotaoBrutalista(
                    texto: 'Cancelar',
                    cor: Cores.branco,
                    aoPressionar: () => Navigator.of(context).pop(),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ValueListenableBuilder<TextEditingValue>(
                    valueListenable: _titulo,
                    builder: (context, valor, _) => BotaoBrutalista(
                      texto: 'Adicionar',
                      cor: Cores.azul,
                      corTexto: Cores.branco,
                      aoPressionar: valor.text.trim().isEmpty ? null : _confirmar,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
