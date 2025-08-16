import 'package:flutter/material.dart';

class MeuPerfilPage extends StatefulWidget {
  const MeuPerfilPage({super.key});

  @override
  State<MeuPerfilPage> createState() => _MeuPerfilPageState();
}

class _MeuPerfilPageState extends State<MeuPerfilPage> {
  bool isEditing = false;

  // Controllers (valores de exemplo; depois substitui pelo back)
  final nomeController = TextEditingController(text: "Nome do Funcionário");
  final emailController = TextEditingController(
    text: "funcionario@empresa.com",
  ); // bloqueado
  final telefoneController = TextEditingController(text: "(99) 99999-9999");
  final cargoController = TextEditingController(text: "Motorista");
  final placaController = TextEditingController(text: "ABC-1234");
  final matriculaController = TextEditingController(text: "123456");

  @override
  void dispose() {
    nomeController.dispose();
    emailController.dispose();
    telefoneController.dispose();
    cargoController.dispose();
    placaController.dispose();
    matriculaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meu Perfil'),
        backgroundColor: Colors.green,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
          tooltip: 'Voltar',
        ),
        actions: [
          // Atalho de editar no AppBar (opcional)
          TextButton(
            onPressed: _toggleEdit,
            child: Text(
              isEditing ? 'Cancelar' : 'Editar',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          SizedBox.expand(
            child: Image.asset('assets/images/login1.jpg', fit: BoxFit.cover),
          ),
          Center(
            child: SingleChildScrollView(
              child: Container(
                padding: const EdgeInsets.all(24),
                width: 500,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.95),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      backgroundImage: AssetImage(
                        'assets/images/user_placeholder.png',
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Nome (título) refletindo o controller
                    Text(
                      nomeController.text,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    const SizedBox(height: 8),

                    // Email fixo (read-only)
                    Text(
                      emailController.text,
                      style: const TextStyle(color: Colors.grey, fontSize: 16),
                    ),

                    const Divider(height: 32),

                    // Quando NÃO está editando: ListTiles (seu layout original)
                    if (!isEditing) ...[
                      _infoTile(
                        Icons.badge,
                        'Matrícula',
                        matriculaController.text,
                      ),
                      _infoTile(
                        Icons.phone,
                        'Telefone',
                        telefoneController.text,
                      ),
                      _infoTile(
                        Icons.badge_outlined,
                        'Cargo',
                        cargoController.text,
                      ),
                      _infoTile(
                        Icons.directions_car,
                        'Placa do Veículo',
                        placaController.text,
                      ),
                    ],

                    // Quando está editando: TextFields
                    if (isEditing) ...[
                      _editField(
                        label: 'Nome',
                        controller: nomeController,
                        icon: Icons.person,
                      ),
                      const SizedBox(height: 12),
                      _editField(
                        label: 'Matrícula',
                        controller: matriculaController,
                        icon: Icons.badge,
                      ),
                      const SizedBox(height: 12),
                      _editField(
                        label: 'Telefone',
                        controller: telefoneController,
                        icon: Icons.phone,
                        keyboard: TextInputType.phone,
                      ),
                      const SizedBox(height: 12),
                      _editField(
                        label: 'Cargo',
                        controller: cargoController,
                        icon: Icons.badge_outlined,
                      ),
                      const SizedBox(height: 12),
                      _editField(
                        label: 'Placa do Veículo',
                        controller: placaController,
                        icon: Icons.directions_car,
                        textCap: TextCapitalization.characters,
                      ),
                      const SizedBox(height: 12),
                      // E-mail sempre bloqueado
                      _editField(
                        label: 'E-mail',
                        controller: emailController,
                        icon: Icons.email,
                        enabled: false,
                      ),
                    ],

                    const SizedBox(height: 24),

                    // Botões (mantém estilo simples)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ElevatedButton(
                          onPressed: _toggleEdit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green[600],
                          ),
                          child: Text(isEditing ? 'Cancelar' : 'Editar'),
                        ),
                        if (isEditing)
                          ElevatedButton(
                            onPressed: _save,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue[700],
                            ),
                            child: const Text('Salvar'),
                          ),
                      ],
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

  // ---- helpers ----

  void _toggleEdit() {
    setState(() {
      isEditing = !isEditing;
      // Atualiza o título com o nome caso tenha mudado
      // (o Text acima lê nomeController.text no build)
    });
  }

  void _save() {
    setState(() {
      isEditing = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Dados atualizados com sucesso!')),
    );
  }

  Widget _infoTile(IconData icon, String title, String subtitle) {
    return ListTile(
      leading: Icon(icon, color: Colors.green),
      title: Text(title),
      subtitle: Text(subtitle),
    );
  }

  Widget _editField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    bool enabled = true,
    TextInputType keyboard = TextInputType.text,
    TextCapitalization textCap = TextCapitalization.none,
  }) {
    return TextField(
      controller: controller,
      enabled: enabled,
      keyboardType: keyboard,
      textCapitalization: textCap,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: enabled ? Colors.white : Colors.grey.shade100,
        border: const OutlineInputBorder(),
      ),
      onChanged: (v) {
        // reflete alteração no título do card (nome)
        if (label == 'Nome') setState(() {});
      },
    );
  }
}
