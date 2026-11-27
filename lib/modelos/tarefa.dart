class Tarefa {
  const Tarefa({
    required this.id,
    required this.titulo,
    required this.dia,
    this.concluida = false,
  });

  final int id;
  final String titulo;
  final DateTime dia;
  final bool concluida;

  Tarefa alternada() {
    return Tarefa(id: id, titulo: titulo, dia: dia, concluida: !concluida);
  }
}
