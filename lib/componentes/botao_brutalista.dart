import 'package:agenda_de_tarefas/componentes/pressionavel.dart';
import 'package:agenda_de_tarefas/tema/cores.dart';
import 'package:agenda_de_tarefas/tema/estilos.dart';
import 'package:material_ui/material_ui.dart';

class BotaoBrutalista extends StatelessWidget {
  const BotaoBrutalista({
    super.key,
    required this.texto,
    required this.aoPressionar,
    this.cor = Cores.amarelo,
    this.corTexto = Cores.tinta,
    this.icone,
  });

  final String texto;
  final VoidCallback? aoPressionar;
  final Color cor;
  final Color corTexto;
  final IconData? icone;

  @override
  Widget build(BuildContext context) {
    final corConteudo = aoPressionar == null ? Cores.tintaSuave : corTexto;

    return Pressionavel(
      aoPressionar: aoPressionar,
      cor: cor,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                texto.toUpperCase(),
                style: Estilos.botao.copyWith(color: corConteudo),
              ),
            ),
          ),
          if (icone != null) ...[
            const SizedBox(width: 10),
            Icon(icone, color: corConteudo, size: 22),
          ],
        ],
      ),
    );
  }
}
