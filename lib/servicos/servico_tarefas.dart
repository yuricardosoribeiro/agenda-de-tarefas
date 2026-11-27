import 'package:agenda_de_tarefas/modelos/tarefa.dart';
import 'package:agenda_de_tarefas/utilitarios/texto.dart';
import 'package:flutter/foundation.dart';

class ServicoTarefas extends ChangeNotifier {
  final List<Tarefa> _tarefas = [];
  int _proximoId = 1;

  List<Tarefa> doDia(DateTime dia) {
    final data = _somenteData(dia);
    return _tarefas.where((tarefa) => tarefa.dia == data).toList()
      ..sort(_compararTarefas);
  }

  void adicionar(DateTime dia, String titulo) {
    _tarefas.add(Tarefa(id: _proximoId, titulo: titulo, dia: _somenteData(dia)));
    _proximoId++;
    notifyListeners();
  }

  void alternarConclusao(int id) {
    final indice = _tarefas.indexWhere((tarefa) => tarefa.id == id);
    _tarefas[indice] = _tarefas[indice].alternada();
    notifyListeners();
  }

  void remover(int id) {
    _tarefas.removeWhere((tarefa) => tarefa.id == id);
    notifyListeners();
  }
}

DateTime _somenteData(DateTime dia) {
  return DateTime(dia.year, dia.month, dia.day);
}

int _compararTarefas(Tarefa a, Tarefa b) {
  if (a.concluida != b.concluida) {
    return a.concluida ? 1 : -1;
  }

  final porTitulo = normalizarParaOrdenacao(a.titulo)
      .compareTo(normalizarParaOrdenacao(b.titulo));
  if (porTitulo != 0) {
    return porTitulo;
  }

  return a.id.compareTo(b.id);
}
