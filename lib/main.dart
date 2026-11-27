import 'package:agenda_de_tarefas/app.dart';
import 'package:agenda_de_tarefas/servicos/servico_autenticacao.dart';
import 'package:agenda_de_tarefas/servicos/servico_tarefas.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('pt_BR');
  Intl.defaultLocale = 'pt_BR';

  runApp(
    AgendaApp(
      autenticacao: ServicoAutenticacao(),
      tarefas: ServicoTarefas(),
    ),
  );
}
