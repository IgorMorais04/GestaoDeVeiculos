import 'package:flutter/material.dart';
import 'cadastro_funcionario.dart';
import 'principal.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Login IMT',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String _emailError = "";
  String _passwordError = "";
  bool _isPasswordVisible = false; // Controla a visibilidade da senha
  bool _isLoading = false;
  bool _showErrorPopUp = false; // Controla a visibilidade do pop-up de erro
  bool _showPasswordResetPopUp =
      false; // Controla a visibilidade do pop-up de recuperação de senha

  void _login() {
    // Resetando os erros
    setState(() {
      _emailError = "";
      _passwordError = "";
      _isLoading = true;
      _showErrorPopUp = false;
    });

    // Validando se os campos estão vazios
    if (_emailController.text.isEmpty) {
      setState(() {
        _emailError = "Por favor, insira o e-mail.";
      });
    }

    // Validando o e-mail e senha
    if (_emailController.text != 'igor.morais@empresa.com' &&
        _emailError.isEmpty) {
      setState(() {
        _emailError = "E-mail inválido.";
      });
    }

    if (_passwordController.text.isEmpty) {
      setState(() {
        _passwordError = "Por favor, insira a senha.";
      });
    } else if (_passwordController.text != 'senha123' &&
        _passwordError.isEmpty) {
      setState(() {
        _passwordError = "Senha inválida.";
      });
    }

    // Se houver erro
    if (_emailError.isNotEmpty || _passwordError.isNotEmpty) {
      _emailController.clear();
      _passwordController.clear();
      setState(() {
        _showErrorPopUp = true;
        _isLoading = false;
      });

      // Faz o pop-up desaparecer após 3 segundos
      Future.delayed(const Duration(seconds: 3), () {
        setState(() {
          _showErrorPopUp = false;
        });
      });

      return; // Cancela o login
    }

    // Se não houver erro, redireciona
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PrincipalPage()),
    );
  }

  void _showPasswordResetDialog() {
    setState(() {
      _showPasswordResetPopUp = true;
    });
  }

  void _sendPasswordResetEmail() {
    // Lógica para envio de e-mail de recuperação
    String email = _emailController.text;
    // Aqui você implementaria a chamada para a API de envio de e-mail, por exemplo, Firebase Auth
    print("Enviando email para $email para redefinir a senha.");

    // Após o envio, fecha o pop-up
    setState(() {
      _showPasswordResetPopUp = false;
      _emailController.clear();
    });
  }

  void _cancelPasswordResect() {
    // Fecha o pop-up de recuperação de senha sem enviar o e-mail
    setState(() {
      _showPasswordResetPopUp = false;
      _emailController.clear();
    });
  }

  void _clearEmail() {
    _emailController.clear(); // Limpa o campo de e-mail
  }

  void _showForgotPasswordDialog() {
    final TextEditingController emailController = TextEditingController();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: const Text(
            'Esqueci minha senha',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          content: SizedBox(
            width: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Se o email inserido abaixo for válido, você receberá um email contendo instruções para resetar sua senha.',
                  style: TextStyle(fontSize: 14),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    labelText: 'Email de recuperação',
                    labelStyle: const TextStyle(color: Colors.green),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actionsPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 10,
          ),
          actions: [
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[700],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () {
                      // lógica para envio do email aqui
                      print("Enviar email para: ${emailController.text}");
                      Navigator.of(context).pop();
                    },
                    child: const Text(
                      'Enviar email',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text(
                  'Cancelar',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Fundo com imagem
          SizedBox.expand(
            child: Image.asset(
              'assets/images/login1.jpg', // Substitua pelo caminho da sua imagem
              fit: BoxFit.cover,
            ),
          ),

          // Conteúdo central
          Center(
            child: Container(
              padding: const EdgeInsets.all(24),
              width: 400,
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
                  // Logo
                  Column(
                    children: [
                      Icon(
                        Icons.car_rental,
                        size: 60,
                        color: Colors.green[700],
                      ), // Substitua por logo real
                      const SizedBox(height: 10),
                      Text(
                        'IMT',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.green[700],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Bem-vindo!',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 20),

                  // Campo E-mail
                  TextField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      labelText: 'E-mail',
                      hintText:
                          'exemplo@dominio.com', // Exemplo dentro do campo
                      prefixIcon: const Icon(Icons.email),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed:
                            _clearEmail, // Limpa o e-mail ao clicar no "X"
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      errorText: _emailError.isNotEmpty ? _emailError : null,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Campo Senha
                  TextField(
                    controller: _passwordController,
                    obscureText:
                        !_isPasswordVisible, // Controlando visibilidade
                    decoration: InputDecoration(
                      labelText: 'Senha',
                      hintText: '********', // Exemplo dentro do campo
                      prefixIcon: const Icon(Icons.vpn_key),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed: () {
                          setState(() {
                            _isPasswordVisible =
                                !_isPasswordVisible; // Alterna visibilidade
                          });
                        },
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      errorText: _passwordError.isNotEmpty
                          ? _passwordError
                          : null,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Botão Entrar
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green[700],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      onPressed: _login,
                      child: _isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text('Entrar'),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Botões "Esqueci minha senha" e "Não possui uma conta?" lado a lado
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Esqueci minha senha
                      TextButton(
                        onPressed: _showForgotPasswordDialog,
                        child: const Text(
                          'Esqueci minha senha',
                          style: TextStyle(color: Colors.green),
                        ),
                      ),

                      // Não possui uma conta? - Navegar para a tela de cadastro
                      TextButton(
                        onPressed: () {
                          // Navega para a tela de cadastro
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const CadastroFuncionario(),
                            ),
                          );
                        },
                        child: const Text(
                          'Não possui uma conta?',
                          style: TextStyle(color: Colors.green),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Pop-up de erro
          if (_showErrorPopUp)
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 15,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.redAccent,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Text(
                      'E-mail ou senha incorretos. Tente novamente!',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
