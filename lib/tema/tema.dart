import 'package:agenda_de_tarefas/tema/cores.dart';
import 'package:material_ui/material_ui.dart';

ThemeData criarTema() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: Cores.creme,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Cores.azul,
      primary: Cores.azul,
      surface: Cores.creme,
    ),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: Cores.tinta,
      selectionColor: Cores.amarelo,
      selectionHandleColor: Cores.tinta,
    ),
  );
}
