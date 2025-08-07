import 'package:flutter/material.dart';

class CadastroFuncionario extends StatefulWidget {
  const CadastroFuncionario({super.key});

  @override
  _CadastroFuncionarioState createState() => _CadastroFuncionarioState();
}

class _CadastroFuncionarioState extends State<CadastroFuncionario> {
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _matriculaController = TextEditingController();
  final TextEditingController _telefoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _senhaController = TextEditingController();
  final TextEditingController _confirmarSenhaController =
      TextEditingController();

  bool _isPasswordVisible = false; // Controla a visibilidade da senha
  bool _isConfirmPasswordVisible =
      false; // Controla a visibilidade do campo Confirmar Senha
  bool _aceitouTermos = false;
  bool _isLoading = false;

  String _nomeError = "";
  String _matriculaError = "";
  String _telefoneError = "";
  String _emailError = "";
  String _senhaError = "";
  String _confirmarSenhaError = "";

  // Função para realizar a validação e cadastro
  void _cadastrar() {
    setState(() {
      // Resetando os erros
      _nomeError = "";
      _matriculaError = "";
      _telefoneError = "";
      _emailError = "";
      _senhaError = "";
      _confirmarSenhaError = "";
      _isLoading = true;

      bool valid = true;

      // Validação dos campos
      if (_nomeController.text.isEmpty) {
        _nomeError = "Por favor, insira o nome.";
        valid = false;
      }
      if (_matriculaController.text.isEmpty) {
        _matriculaError = "Por favor, insira a matrícula.";
        valid = false;
      }
      if (_telefoneController.text.isEmpty) {
        _telefoneError = "Por favor, insira o telefone.";
        valid = false;
      }
      if (_emailController.text.isEmpty) {
        _emailError = "Por favor, insira o e-mail.";
        valid = false;
      }
      if (_senhaController.text.isEmpty) {
        _senhaError = "Por favor, insira a senha.";
        valid = false;
      }
      if (_confirmarSenhaController.text.isEmpty) {
        _confirmarSenhaError = "Por favor, confirme a senha.";
        valid = false;
      }

      // Validação das senhas
      if (_senhaController.text != _confirmarSenhaController.text) {
        _confirmarSenhaError = "As senhas não coincidem.";
        valid = false;
      }

      if (!_aceitouTermos) {
        // Exibe pop-up se os termos não forem aceitos
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Text("Erro"),
              content: const Text(
                "Você precisa aceitar os Termos e Condições para continuar.",
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(); // Fecha o pop-up
                  },
                  child: const Text("OK"),
                ),
              ],
            );
          },
        );
        valid = false;
      }

      if (valid) {
        // Simulação de cadastro
        setState(() {
          _isLoading = true;
        });

        // Adicione aqui a lógica de cadastro

        Future.delayed(const Duration(seconds: 3), () {
          setState(() {
            _isLoading = false;
          });

          // Após o cadastro, volta para a tela de login
          Navigator.pop(context); // Volta para a tela de Login
        });
      } else {
        // Caso os dados estejam errados, o loading dura apenas 3 segundos
        Future.delayed(const Duration(seconds: 3), () {
          setState(() {
            _isLoading = false;
          });
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Pegando as dimensões da tela para garantir a responsividade
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: [
          // Fundo com imagem
          SizedBox(
            width: screenWidth, // Ajuste para a largura da tela
            height: screenHeight, // Ajuste para a altura da tela
            child: Image.asset(
              'assets/images/login1.jpg', // Substitua pelo caminho da sua imagem
              fit: BoxFit.cover,
            ),
          ),

          // Conteúdo central
          Center(
            child: SingleChildScrollView(
              child: Container(
                padding: const EdgeInsets.all(24),
                width: 450, // A largura foi aumentada para garantir espaçamento
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Botão de Voltar ao lado do título
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back),
                          onPressed: () {
                            Navigator.pop(
                              context,
                            ); // Volta para a tela de login
                          },
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // Título centralizado
                    const Align(
                      alignment: Alignment.center,
                      child: Text(
                        'Crie sua conta',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Campo Nome
                    TextField(
                      controller: _nomeController,
                      decoration: InputDecoration(
                        labelText: 'Nome',
                        hintText:
                            'Exemplo: João Silva', // Exemplo dentro do campo
                        prefixIcon: const Icon(Icons.person),
                        errorText: _nomeError.isNotEmpty ? _nomeError : null,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Campo Matrícula
                    TextField(
                      controller: _matriculaController,
                      decoration: InputDecoration(
                        labelText: 'Matrícula',
                        hintText: 'Exemplo: 12345', // Exemplo dentro do campo
                        prefixIcon: const Icon(Icons.card_membership),
                        errorText: _matriculaError.isNotEmpty
                            ? _matriculaError
                            : null,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Campo Telefone
                    TextField(
                      controller: _telefoneController,
                      decoration: InputDecoration(
                        labelText: 'Telefone',
                        hintText:
                            'Exemplo: (11) 91234-5678', // Exemplo dentro do campo
                        prefixIcon: const Icon(Icons.phone),
                        errorText: _telefoneError.isNotEmpty
                            ? _telefoneError
                            : null,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Campo E-mail
                    TextField(
                      controller: _emailController,
                      decoration: InputDecoration(
                        labelText: 'E-mail AGT',
                        hintText:
                            'exemplo@dominio.com', // Exemplo dentro do campo
                        prefixIcon: const Icon(Icons.email),
                        errorText: _emailError.isNotEmpty ? _emailError : null,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Campo Senha
                    TextField(
                      controller: _senhaController,
                      obscureText: !_isPasswordVisible,
                      decoration: InputDecoration(
                        labelText: 'Senha AGT',
                        hintText:
                            'Exemplo: ********', // Exemplo dentro do campo
                        prefixIcon: const Icon(Icons.lock),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          onPressed: () {
                            setState(() {
                              _isPasswordVisible = !_isPasswordVisible;
                            });
                          },
                        ),
                        errorText: _senhaError.isNotEmpty ? _senhaError : null,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Confirmar Senha
                    TextField(
                      controller: _confirmarSenhaController,
                      obscureText: !_isConfirmPasswordVisible,
                      decoration: InputDecoration(
                        labelText: 'Confirmar Senha AGT',
                        hintText:
                            'Exemplo: ********', // Exemplo dentro do campo
                        prefixIcon: const Icon(Icons.lock),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isConfirmPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          onPressed: () {
                            setState(() {
                              _isConfirmPasswordVisible =
                                  !_isConfirmPasswordVisible;
                            });
                          },
                        ),
                        errorText: _confirmarSenhaError.isNotEmpty
                            ? _confirmarSenhaError
                            : null,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Termos e Condições
                    Row(
                      children: [
                        Checkbox(
                          value: _aceitouTermos,
                          onChanged: (bool? value) {
                            setState(() {
                              _aceitouTermos = value!;
                            });
                          },
                        ),
                        const Text('Li e aceito os Termos e Condições'),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Botão Criar Conta
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _cadastrar,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          backgroundColor: Colors.green[700],
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: _isLoading
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : const Text('Criar conta'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
