import 'package:agenda_de_tarefas/componentes/botao_brutalista.dart';
import 'package:agenda_de_tarefas/componentes/botao_icone.dart';
import 'package:agenda_de_tarefas/componentes/caixa_brutalista.dart';
import 'package:agenda_de_tarefas/componentes/campo_brutalista.dart';
import 'package:agenda_de_tarefas/componentes/etiqueta.dart';
import 'package:agenda_de_tarefas/componentes/fundo_decorado.dart';
import 'package:agenda_de_tarefas/servicos/servico_autenticacao.dart';
import 'package:agenda_de_tarefas/tema/cores.dart';
import 'package:agenda_de_tarefas/tema/estilos.dart';
import 'package:material_ui/material_ui.dart';

class TelaCadastro extends StatefulWidget {
  const TelaCadastro({super.key, required this.autenticacao});

  final ServicoAutenticacao autenticacao;

  @override
  State<TelaCadastro> createState() => _TelaCadastroState();
}

class _TelaCadastroState extends State<TelaCadastro> {
  final _email = TextEditingController();
  final _senha = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _senha.dispose();
    super.dispose();
  }

  void _cadastrar() {
    final email = _email.text.trim();
    widget.autenticacao.cadastrar(email, _senha.text);
    Navigator.of(context).pop(email);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FundoDecorado(
        corCirculo: Cores.amarelo,
        corQuadrado: Cores.azul,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 16, 30, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BotaoIcone(
                  icone: Icons.arrow_back_rounded,
                  descricao: 'Voltar para o login',
                  aoPressionar: () => Navigator.of(context).pop(),
                ),
                const SizedBox(height: 32),
                const Text('CRIAR\nCONTA', style: Estilos.destaque),
                const SizedBox(height: 10),
                const Etiqueta(texto: 'leva só alguns segundos', cor: Cores.limao),
                const SizedBox(height: 32),
                CaixaBrutalista(
                  cor: Cores.rosa,
                  padding: const EdgeInsets.all(20),
                  raio: 20,
                  sombra: 8,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CampoBrutalista(
                        rotulo: 'E-mail',
                        controlador: _email,
                        dica: 'voce@email.com',
                        tipoTeclado: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 16),
                      CampoBrutalista(
                        rotulo: 'Senha',
                        controlador: _senha,
                        dica: '••••••',
                        oculto: true,
                        acaoTeclado: TextInputAction.done,
                        aoEnviar: (_) => _cadastrar(),
                      ),
                      const SizedBox(height: 26),
                      BotaoBrutalista(
                        texto: 'Cadastrar',
                        icone: Icons.check_rounded,
                        cor: Cores.amarelo,
                        aoPressionar: _cadastrar,
                      ),
                    ],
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
