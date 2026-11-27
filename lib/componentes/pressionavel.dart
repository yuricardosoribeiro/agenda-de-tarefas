import 'package:agenda_de_tarefas/tema/cores.dart';
import 'package:flutter/widgets.dart';

class Pressionavel extends StatefulWidget {
  const Pressionavel({
    super.key,
    required this.aoPressionar,
    required this.cor,
    required this.child,
    this.padding = const EdgeInsets.all(12),
    this.raio = 12,
    this.sombra = 5,
    this.descricao,
  });

  final VoidCallback? aoPressionar;
  final Color cor;
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double raio;
  final double sombra;
  final String? descricao;

  @override
  State<Pressionavel> createState() => _PressionavelState();
}

class _PressionavelState extends State<Pressionavel> {
  static const _duracao = Duration(milliseconds: 80);

  bool _pressionado = false;

  void _definirPressionado(bool pressionado) {
    setState(() => _pressionado = pressionado);
  }

  @override
  Widget build(BuildContext context) {
    final habilitado = widget.aoPressionar != null;
    final sombraAtual = _pressionado ? 1.0 : widget.sombra;
    final afundamento = widget.sombra - sombraAtual;

    return Semantics(
      button: true,
      enabled: habilitado,
      label: widget.descricao,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: habilitado ? (_) => _definirPressionado(true) : null,
        onTapUp: habilitado ? (_) => _definirPressionado(false) : null,
        onTapCancel: habilitado ? () => _definirPressionado(false) : null,
        onTap: widget.aoPressionar,
        child: AnimatedContainer(
          duration: _duracao,
          transform: Matrix4.translationValues(afundamento, afundamento, 0),
          padding: widget.padding,
          decoration: BoxDecoration(
            color: habilitado ? widget.cor : Cores.apagado,
            borderRadius: BorderRadius.circular(widget.raio),
            border: Border.all(color: Cores.tinta, width: 3),
            boxShadow: [
              BoxShadow(
                color: Cores.tinta,
                offset: Offset(sombraAtual, sombraAtual),
              ),
            ],
          ),
          child: widget.child,
        ),
      ),
    );
  }
}
