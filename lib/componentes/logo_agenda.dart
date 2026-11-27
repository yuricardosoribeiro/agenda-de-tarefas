import 'package:agenda_de_tarefas/componentes/caixa_brutalista.dart';
import 'package:agenda_de_tarefas/tema/cores.dart';
import 'package:flutter/widgets.dart';

class LogoAgenda extends StatelessWidget {
  const LogoAgenda({super.key, this.tamanho = 96});

  final double tamanho;

  @override
  Widget build(BuildContext context) {
    final argola = Container(
      width: tamanho * 0.1,
      height: tamanho * 0.16,
      decoration: BoxDecoration(
        color: Cores.tinta,
        borderRadius: BorderRadius.circular(4),
      ),
    );

    return Transform.rotate(
      angle: -0.08,
      child: SizedBox.square(
        dimension: tamanho,
        child: CaixaBrutalista(
          padding: EdgeInsets.zero,
          raio: 18,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Column(
              children: [
                Container(
                  height: tamanho * 0.28,
                  color: Cores.rosa,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [argola, argola],
                  ),
                ),
                Container(height: 3, color: Cores.tinta),
                const Expanded(
                  child: SizedBox.expand(
                    child: CustomPaint(painter: _PinturaDoVisto()),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PinturaDoVisto extends CustomPainter {
  const _PinturaDoVisto();

  @override
  void paint(Canvas canvas, Size size) {
    final pincel = Paint()
      ..color = Cores.azul
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.14
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final visto = Path()
      ..moveTo(size.width * 0.24, size.height * 0.52)
      ..lineTo(size.width * 0.44, size.height * 0.74)
      ..lineTo(size.width * 0.78, size.height * 0.28);

    canvas.drawPath(visto, pincel);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
