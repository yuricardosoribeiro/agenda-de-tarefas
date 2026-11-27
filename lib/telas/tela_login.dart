import 'package:agenda_de_tarefas/componentes/aviso.dart';
import 'package:agenda_de_tarefas/componentes/botao_brutalista.dart';
import 'package:agenda_de_tarefas/componentes/caixa_brutalista.dart';
import 'package:agenda_de_tarefas/componentes/campo_brutalista.dart';
import 'package:agenda_de_tarefas/componentes/etiqueta.dart';
import 'package:agenda_de_tarefas/componentes/fundo_decorado.dart';
import 'package:agenda_de_tarefas/componentes/logo_agenda.dart';
import 'package:agenda_de_tarefas/servicos/servico_autenticacao.dart';
import 'package:agenda_de_tarefas/servicos/servico_tarefas.dart';
import 'package:agenda_de_tarefas/telas/tela_cadastro.dart';
import 'package:agenda_de_tarefas/telas/tela_calendario.dart';
import 'package:agenda_de_tarefas/tema/cores.dart';
import 'package:agenda_de_tarefas/tema/estilos.dart';
import 'package:material_ui/material_ui.dart';

class TelaLogin extends StatefulWidget {
  const TelaLogin({
    super.key,
    required this.autenticacao,
    required this.tarefas,
  });

  final ServicoAutenticacao autenticacao;
  final ServicoTarefas tarefas;

  @override
  State<TelaLogin> createState() => _TelaLoginState();
}

class _TelaLoginState extends State<TelaLogin> {
  final _email = TextEditingController();
  final _senha = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _senha.dispose();
    super.dispose();
  }

  void _entrar() {
    final entrou = widget.autenticacao.entrar(_email.text.trim(), _senha.text);
    if (!entrou) {
      mostrarAviso(context, 'E-mail ou senha inválidos.', cor: Cores.rosa);
      return;
    }

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => TelaCalendario(tarefas: widget.tarefas)),
    );
  }

  Future<void> _abrirCadastro() async {
    final email = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => TelaCadastro(autenticacao: widget.autenticacao),
      ),
    );
    if (email == null || !mounted) {
      return;
    }

    _email.text = email;
    _senha.clear();
    mostrarAviso(context, 'Cadastro feito! Agora é só entrar.', cor: Cores.limao);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FundoDecorado(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 24, 30, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const LogoAgenda(),
                  const SizedBox(height: 22),
                  const Text('AGENDA', style: Estilos.destaque),
                  const SizedBox(height: 8),
                  const Etiqueta(texto: 'de tarefas do dia', cor: Cores.limao),
                  const SizedBox(height: 28),
                  CaixaBrutalista(
                    cor: Cores.azul,
                    padding: const EdgeInsets.all(20),
                    raio: 20,
                    sombra: 8,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'ENTRAR',
                          style: Estilos.titulo.copyWith(color: Cores.branco),
                        ),
                        const SizedBox(height: 18),
                        CampoBrutalista(
                          rotulo: 'E-mail',
                          controlador: _email,
                          dica: 'voce@email.com',
                          tipoTeclado: TextInputType.emailAddress,
                          corRotulo: Cores.branco,
                        ),
                        const SizedBox(height: 16),
                        CampoBrutalista(
                          rotulo: 'Senha',
                          controlador: _senha,
                          dica: '••••••',
                          oculto: true,
                          acaoTeclado: TextInputAction.done,
                          aoEnviar: (_) => _entrar(),
                          corRotulo: Cores.branco,
                        ),
                        const SizedBox(height: 26),
                        BotaoBrutalista(
                          texto: 'Entrar',
                          icone: Icons.arrow_forward_rounded,
                          aoPressionar: _entrar,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 26),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Não tem conta?', style: Estilos.corpo),
                      const SizedBox(width: 8),
                      Semantics(
                        link: true,
                        child: GestureDetector(
                          onTap: _abrirCadastro,
                          child: Text(
                            'CADASTRE-SE',
                            style: Estilos.rotulo.copyWith(
                              fontSize: 15,
                              decoration: TextDecoration.underline,
                              decorationColor: Cores.rosa,
                              decorationThickness: 3,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
