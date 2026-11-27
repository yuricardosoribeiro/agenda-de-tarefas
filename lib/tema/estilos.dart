import 'package:agenda_de_tarefas/tema/cores.dart';
import 'package:flutter/painting.dart';

abstract final class Estilos {
  static const destaque = TextStyle(
    fontSize: 40,
    fontWeight: FontWeight.w900,
    height: 1.0,
    letterSpacing: -1.2,
    color: Cores.tinta,
  );

  static const titulo = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w900,
    height: 1.1,
    letterSpacing: -0.5,
    color: Cores.tinta,
  );

  static const subtitulo = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w900,
    letterSpacing: 0.4,
    color: Cores.tinta,
  );

  static const rotulo = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w900,
    letterSpacing: 1.4,
    color: Cores.tinta,
  );

  static const corpo = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: Cores.tinta,
  );

  static const botao = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w900,
    letterSpacing: 1.2,
  );
}
