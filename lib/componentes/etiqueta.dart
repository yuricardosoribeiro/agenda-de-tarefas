import 'package:agenda_de_tarefas/componentes/caixa_brutalista.dart';
import 'package:agenda_de_tarefas/tema/cores.dart';
import 'package:agenda_de_tarefas/tema/estilos.dart';
import 'package:flutter/widgets.dart';

class Etiqueta extends StatelessWidget {
  const Etiqueta({
    super.key,
    required this.texto,
    this.cor = Cores.amarelo,
    this.corTexto = Cores.tinta,
    this.inclinacao = -0.03,
  });

  final String texto;
  final Color cor;
  final Color corTexto;
  final double inclinacao;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: inclinacao,
      child: CaixaBrutalista(
        cor: cor,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        raio: 8,
        sombra: 3,
        child: Text(
          texto.toUpperCase(),
          style: Estilos.rotulo.copyWith(color: corTexto),
        ),
      ),
    );
  }
}
