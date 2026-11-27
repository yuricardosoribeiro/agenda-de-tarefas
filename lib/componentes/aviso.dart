import 'package:agenda_de_tarefas/componentes/caixa_brutalista.dart';
import 'package:agenda_de_tarefas/tema/cores.dart';
import 'package:agenda_de_tarefas/tema/estilos.dart';
import 'package:material_ui/material_ui.dart';

void mostrarAviso(
  BuildContext context,
  String mensagem, {
  Color cor = Cores.amarelo,
}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.transparent,
        elevation: 0,
        padding: EdgeInsets.zero,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
        content: Padding(
          padding: const EdgeInsets.only(right: 6, bottom: 6),
          child: CaixaBrutalista(
            cor: cor,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            raio: 12,
            sombra: 5,
            child: Text(mensagem, style: Estilos.corpo),
          ),
        ),
      ),
    );
}
