import 'package:agenda_de_tarefas/modelos/usuario.dart';

class ServicoAutenticacao {
  final List<Usuario> _usuarios = [];

  void cadastrar(String email, String senha) {
    _usuarios.add(Usuario(email: email, senha: senha));
  }

  bool entrar(String email, String senha) {
    return _usuarios.any(
      (usuario) => usuario.email == email && usuario.senha == senha,
    );
  }
}
