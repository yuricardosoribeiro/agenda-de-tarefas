import 'package:agenda_de_tarefas/tema/cores.dart';
import 'package:flutter/widgets.dart';

class CaixaBrutalista extends StatelessWidget {
  const CaixaBrutalista({
    super.key,
    required this.child,
    this.cor = Cores.branco,
    this.padding = const EdgeInsets.all(16),
    this.raio = 16,
    this.sombra = 6,
  });

  final Widget child;
  final Color cor;
  final EdgeInsetsGeometry padding;
  final double raio;
  final double sombra;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: cor,
        borderRadius: BorderRadius.circular(raio),
        border: Border.all(color: Cores.tinta, width: 3),
        boxShadow: [
          BoxShadow(color: Cores.tinta, offset: Offset(sombra, sombra)),
        ],
      ),
      child: child,
    );
  }
}
