import 'package:agenda_de_tarefas/aluno.dart';
import 'package:agenda_de_tarefas/componentes/botao_brutalista.dart';
import 'package:agenda_de_tarefas/componentes/caixa_brutalista.dart';
import 'package:agenda_de_tarefas/componentes/fundo_decorado.dart';
import 'package:agenda_de_tarefas/componentes/logo_agenda.dart';
import 'package:agenda_de_tarefas/servicos/servico_autenticacao.dart';
import 'package:agenda_de_tarefas/servicos/servico_tarefas.dart';
import 'package:agenda_de_tarefas/telas/tela_login.dart';
import 'package:agenda_de_tarefas/tema/cores.dart';
import 'package:agenda_de_tarefas/tema/estilos.dart';
import 'package:material_ui/material_ui.dart';

class TelaBoasVindas extends StatelessWidget {
  const TelaBoasVindas({
    super.key,
    required this.autenticacao,
    required this.tarefas,
  });

  final ServicoAutenticacao autenticacao;
  final ServicoTarefas tarefas;

  void _comecar(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => TelaLogin(autenticacao: autenticacao, tarefas: tarefas),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FundoDecorado(
        corCirculo: Cores.rosa,
        corQuadrado: Cores.amarelo,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 30, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const LogoAgenda(tamanho: 72),
                const Spacer(),
                Transform.rotate(
                  angle: -0.04,
                  child: CaixaBrutalista(
                    cor: Cores.amarelo,
                    padding: const EdgeInsets.fromLTRB(20, 18, 24, 18),
                    raio: 18,
                    sombra: 8,
                    child: Text(
                      'BEM-VINDO,\n${Aluno.nome.toUpperCase()}!',
                      style: Estilos.destaque,
                    ),
                  ),
                ),
                const SizedBox(height: 26),
                Align(
                  alignment: Alignment.centerRight,
                  child: Transform.rotate(
                    angle: 0.05,
                    child: CaixaBrutalista(
                      cor: Cores.azul,
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                      child: Text(
                        'MEU RA: ${Aluno.ra}',
                        style: Estilos.titulo.copyWith(color: Cores.branco),
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                BotaoBrutalista(
                  texto: 'Começar',
                  icone: Icons.arrow_forward_rounded,
                  cor: Cores.limao,
                  aoPressionar: () => _comecar(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
