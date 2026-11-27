import 'package:agenda_de_tarefas/aluno.dart';
import 'package:agenda_de_tarefas/componentes/botao_brutalista.dart';
import 'package:agenda_de_tarefas/componentes/botao_icone.dart';
import 'package:agenda_de_tarefas/componentes/caixa_brutalista.dart';
import 'package:agenda_de_tarefas/componentes/etiqueta.dart';
import 'package:agenda_de_tarefas/componentes/fundo_decorado.dart';
import 'package:agenda_de_tarefas/servicos/servico_tarefas.dart';
import 'package:agenda_de_tarefas/telas/tela_tarefas.dart';
import 'package:agenda_de_tarefas/tema/cores.dart';
import 'package:agenda_de_tarefas/tema/estilos.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:table_calendar/table_calendar.dart';

class TelaCalendario extends StatefulWidget {
  const TelaCalendario({super.key, required this.tarefas});

  final ServicoTarefas tarefas;

  @override
  State<TelaCalendario> createState() => _TelaCalendarioState();
}

class _TelaCalendarioState extends State<TelaCalendario> {
  DateTime _diaFocado = DateTime.now();
  DateTime _diaSelecionado = DateTime.now();

  void _selecionarDia(DateTime selecionado, DateTime focado) {
    setState(() {
      _diaSelecionado = selecionado;
      _diaFocado = focado;
    });
  }

  void _mudarDeMes(DateTime focado) {
    setState(() => _diaFocado = focado);
  }

  void _abrirTarefas() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => TelaTarefas(tarefas: widget.tarefas, dia: _diaSelecionado),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dataSelecionada = DateFormat('dd/MM').format(_diaSelecionado);

    return Scaffold(
      body: FundoDecorado(
        corCirculo: Cores.limao,
        corQuadrado: Cores.rosa,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 24, 26, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'BEM-VINDO,\n${Aluno.nome.toUpperCase()}!',
                  style: Estilos.destaque,
                ),
                const SizedBox(height: 12),
                const Etiqueta(
                  texto: 'escolha um dia',
                  cor: Cores.azul,
                  corTexto: Cores.branco,
                ),
                const SizedBox(height: 26),
                CaixaBrutalista(
                  padding: const EdgeInsets.fromLTRB(8, 10, 8, 12),
                  raio: 20,
                  sombra: 8,
                  child: _Calendario(
                    diaFocado: _diaFocado,
                    diaSelecionado: _diaSelecionado,
                    aoSelecionar: _selecionarDia,
                    aoMudarDeMes: _mudarDeMes,
                  ),
                ),
                const SizedBox(height: 30),
                BotaoBrutalista(
                  texto: 'Ver tarefas de $dataSelecionada',
                  icone: Icons.arrow_forward_rounded,
                  cor: Cores.rosa,
                  aoPressionar: _abrirTarefas,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Calendario extends StatelessWidget {
  const _Calendario({
    required this.diaFocado,
    required this.diaSelecionado,
    required this.aoSelecionar,
    required this.aoMudarDeMes,
  });

  final DateTime diaFocado;
  final DateTime diaSelecionado;
  final void Function(DateTime selecionado, DateTime focado) aoSelecionar;
  final ValueChanged<DateTime> aoMudarDeMes;

  static const _raioDoDia = BorderRadius.all(Radius.circular(10));
  static const _diaComum = BoxDecoration(borderRadius: _raioDoDia);
  static const _textoDoDia = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w800,
    color: Cores.tinta,
  );

  static final _primeiroDia = DateTime.utc(2020, 1, 1);
  static final _ultimoDia = DateTime.utc(2035, 12, 31);

  int _indiceDoMes(DateTime data) => data.year * 12 + data.month;

  void _deslocarMes(int meses) {
    aoMudarDeMes(DateTime.utc(diaFocado.year, diaFocado.month + meses));
  }

  @override
  Widget build(BuildContext context) {
    final mesFocado = _indiceDoMes(diaFocado);

    return Column(
      children: [
        _CabecalhoDoMes(
          mes: diaFocado,
          aoVoltar: mesFocado > _indiceDoMes(_primeiroDia) ? () => _deslocarMes(-1) : null,
          aoAvancar: mesFocado < _indiceDoMes(_ultimoDia) ? () => _deslocarMes(1) : null,
        ),
        _construirTabela(),
      ],
    );
  }

  Widget _construirTabela() {
    return TableCalendar<void>(
      locale: 'pt_BR',
      firstDay: _primeiroDia,
      lastDay: _ultimoDia,
      focusedDay: diaFocado,
      selectedDayPredicate: (dia) => isSameDay(dia, diaSelecionado),
      onDaySelected: aoSelecionar,
      onPageChanged: aoMudarDeMes,
      startingDayOfWeek: StartingDayOfWeek.sunday,
      availableCalendarFormats: const {CalendarFormat.month: 'Mês'},
      headerVisible: false,
      rowHeight: 46,
      daysOfWeekHeight: 28,
      daysOfWeekStyle: DaysOfWeekStyle(
        dowTextFormatter: (data, locale) =>
            DateFormat.E(locale).format(data).replaceAll('.', '').toUpperCase(),
        weekdayStyle: Estilos.rotulo.copyWith(fontSize: 11),
        weekendStyle: Estilos.rotulo.copyWith(fontSize: 11, color: Cores.rosa),
      ),
      calendarStyle: CalendarStyle(
        cellMargin: const EdgeInsets.all(4),
        defaultTextStyle: _textoDoDia,
        weekendTextStyle: _textoDoDia,
        outsideTextStyle: _textoDoDia.copyWith(color: Cores.tintaSuave),
        todayTextStyle: _textoDoDia,
        selectedTextStyle: _textoDoDia.copyWith(fontWeight: FontWeight.w900),
        defaultDecoration: _diaComum,
        weekendDecoration: _diaComum,
        outsideDecoration: _diaComum,
        disabledDecoration: _diaComum,
        holidayDecoration: _diaComum,
        todayDecoration: BoxDecoration(
          color: Cores.limao,
          borderRadius: _raioDoDia,
          border: Border.all(color: Cores.tinta, width: 2),
        ),
        selectedDecoration: BoxDecoration(
          color: Cores.amarelo,
          borderRadius: _raioDoDia,
          border: Border.all(color: Cores.tinta, width: 3),
          boxShadow: const [BoxShadow(color: Cores.tinta, offset: Offset(3, 3))],
        ),
      ),
    );
  }
}

class _CabecalhoDoMes extends StatelessWidget {
  const _CabecalhoDoMes({
    required this.mes,
    required this.aoVoltar,
    required this.aoAvancar,
  });

  final DateTime mes;
  final VoidCallback? aoVoltar;
  final VoidCallback? aoAvancar;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
      child: Row(
        children: [
          BotaoIcone(
            icone: Icons.chevron_left_rounded,
            descricao: 'Mês anterior',
            cor: Cores.amarelo,
            tamanho: 34,
            sombra: 3,
            aoPressionar: aoVoltar,
          ),
          Expanded(
            child: Text(
              DateFormat.yMMMM().format(mes).toUpperCase(),
              textAlign: TextAlign.center,
              style: Estilos.subtitulo,
            ),
          ),
          BotaoIcone(
            icone: Icons.chevron_right_rounded,
            descricao: 'Próximo mês',
            cor: Cores.amarelo,
            tamanho: 34,
            sombra: 3,
            aoPressionar: aoAvancar,
          ),
        ],
      ),
    );
  }
}
