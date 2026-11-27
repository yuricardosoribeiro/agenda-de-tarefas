import 'package:agenda_de_tarefas/componentes/pressionavel.dart';
import 'package:agenda_de_tarefas/tema/cores.dart';
import 'package:material_ui/material_ui.dart';

class BotaoIcone extends StatelessWidget {
  const BotaoIcone({
    super.key,
    required this.icone,
    required this.descricao,
    required this.aoPressionar,
    this.cor = Cores.branco,
    this.corIcone = Cores.tinta,
    this.tamanho = 44,
    this.tamanhoIcone = 24,
    this.sombra = 4,
  });

  final IconData icone;
  final String descricao;
  final VoidCallback? aoPressionar;
  final Color cor;
  final Color corIcone;
  final double tamanho;
  final double tamanhoIcone;
  final double sombra;

  @override
  Widget build(BuildContext context) {
    return Pressionavel(
      aoPressionar: aoPressionar,
      cor: cor,
      padding: EdgeInsets.zero,
      sombra: sombra,
      descricao: descricao,
      child: SizedBox.square(
        dimension: tamanho,
        child: Icon(icone, color: corIcone, size: tamanhoIcone),
      ),
    );
  }
}
