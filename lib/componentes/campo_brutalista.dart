import 'package:agenda_de_tarefas/tema/cores.dart';
import 'package:agenda_de_tarefas/tema/estilos.dart';
import 'package:material_ui/material_ui.dart';

class CampoBrutalista extends StatelessWidget {
  const CampoBrutalista({
    super.key,
    required this.rotulo,
    required this.controlador,
    this.dica,
    this.oculto = false,
    this.tipoTeclado = TextInputType.text,
    this.acaoTeclado = TextInputAction.next,
    this.capitalizacao = TextCapitalization.none,
    this.autofocus = false,
    this.aoEnviar,
    this.corRotulo = Cores.tinta,
  });

  final String rotulo;
  final TextEditingController controlador;
  final String? dica;
  final bool oculto;
  final TextInputType tipoTeclado;
  final TextInputAction acaoTeclado;
  final TextCapitalization capitalizacao;
  final bool autofocus;
  final ValueChanged<String>? aoEnviar;
  final Color corRotulo;

  @override
  Widget build(BuildContext context) {
    const borda = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(12)),
      borderSide: BorderSide(color: Cores.tinta, width: 3),
    );
    final textoLivre = !oculto && tipoTeclado != TextInputType.emailAddress;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(rotulo.toUpperCase(), style: Estilos.rotulo.copyWith(color: corRotulo)),
        const SizedBox(height: 8),
        DecoratedBox(
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            boxShadow: [BoxShadow(color: Cores.tinta, offset: Offset(4, 4))],
          ),
          child: TextField(
            controller: controlador,
            obscureText: oculto,
            keyboardType: tipoTeclado,
            textInputAction: acaoTeclado,
            textCapitalization: capitalizacao,
            autofocus: autofocus,
            autocorrect: textoLivre,
            enableSuggestions: textoLivre,
            onSubmitted: aoEnviar,
            style: Estilos.corpo,
            cursorColor: Cores.tinta,
            decoration: InputDecoration(
              hintText: dica,
              hintStyle: Estilos.corpo.copyWith(color: Cores.tintaSuave),
              filled: true,
              fillColor: Cores.branco,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              border: borda,
              enabledBorder: borda,
              focusedBorder: borda.copyWith(
                borderSide: const BorderSide(color: Cores.tinta, width: 4.5),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
