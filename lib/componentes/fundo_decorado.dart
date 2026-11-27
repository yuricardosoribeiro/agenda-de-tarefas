import 'package:agenda_de_tarefas/tema/cores.dart';
import 'package:flutter/widgets.dart';

class FundoDecorado extends StatelessWidget {
  const FundoDecorado({
    super.key,
    required this.child,
    this.corCirculo = Cores.azul,
    this.corQuadrado = Cores.limao,
  });

  final Widget child;
  final Color corCirculo;
  final Color corQuadrado;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const ColoredBox(color: Cores.creme),
        Positioned(
          top: -70,
          right: -60,
          child: _Forma(tamanho: 200, cor: corCirculo, circular: true),
        ),
        Positioned(
          bottom: -40,
          left: -50,
          child: Transform.rotate(
            angle: 0.35,
            child: _Forma(tamanho: 150, cor: corQuadrado, circular: false),
          ),
        ),
        const Positioned(
          top: 24,
          right: 24,
          child: CustomPaint(
            size: Size(70, 70),
            painter: _PinturaDoPontilhado(),
          ),
        ),
        child,
      ],
    );
  }
}

class _Forma extends StatelessWidget {
  const _Forma({
    required this.tamanho,
    required this.cor,
    required this.circular,
  });

  final double tamanho;
  final Color cor;
  final bool circular;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: tamanho,
      height: tamanho,
      decoration: BoxDecoration(
        color: cor,
        shape: circular ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: circular ? null : BorderRadius.circular(24),
        border: Border.all(color: Cores.tinta, width: 3),
      ),
    );
  }
}

class _PinturaDoPontilhado extends CustomPainter {
  const _PinturaDoPontilhado();

  static const _quantidade = 5;
  static const _raio = 3.0;

  @override
  void paint(Canvas canvas, Size size) {
    final pincel = Paint()..color = Cores.tinta;
    final espaco = (size.width - _raio * 2) / (_quantidade - 1);

    for (var linha = 0; linha < _quantidade; linha++) {
      for (var coluna = 0; coluna < _quantidade; coluna++) {
        canvas.drawCircle(
          Offset(_raio + coluna * espaco, _raio + linha * espaco),
          _raio,
          pincel,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
