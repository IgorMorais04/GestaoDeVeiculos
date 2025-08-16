import 'package:flutter/material.dart';
import '/widgets/trip_card.dart';
import 'meu_perfil.dart';

// Página Principal após login
class PrincipalPage extends StatefulWidget {
  const PrincipalPage({super.key});

  @override
  _PrincipalPageState createState() => _PrincipalPageState();
}

class _PrincipalPageState extends State<PrincipalPage> {
  bool isAllTripsSelected = true;

  String? origemSelecionada;
  String? destinoSelecionado;

  // Exemplo de viagens (substitua pelo back depois)
  final List<TripInfo> _trips = [
    TripInfo(
      fleetNumber: '11359',
      freeSeats: 1,
      origin: 'AGT Maracaí',
      destination: 'AGT Santa Cruz do Rio Pardo',
      dateTime: DateTime(2025, 5, 21, 17, 0),
    ),
    TripInfo(
      fleetNumber: '11439',
      freeSeats: 4,
      origin: 'AGT Maracaí',
      destination: 'AGT Paraguaçu Paulista',
      dateTime: DateTime(2025, 5, 21, 12, 0),
    ),
    TripInfo(
      fleetNumber: '11467',
      freeSeats: 4,
      origin: 'AGT Maracaí',
      destination: 'AGT Anaurilândia',
      dateTime: DateTime(2025, 5, 23, 7, 0),
    ),
    TripInfo(
      fleetNumber: '23120',
      freeSeats: 0,
      origin: 'AGT Santa Cruz',
      destination: 'AGT São Pedro',
      dateTime: DateTime(2025, 5, 22, 9, 30),
      // imageAsset: 'assets/images/car_demo.jpg',
    ),
    TripInfo(
      fleetNumber: '11359',
      freeSeats: 1,
      origin: 'AGT Santa Cruz',
      destination: 'AGT Santa Cruz',
      dateTime: DateTime(2025, 5, 21, 7, 1),
    ),
    TripInfo(
      fleetNumber: '11439',
      freeSeats: 4,
      origin: 'AGT Maracaí',
      destination: 'AGT Paraguaçu',
      dateTime: DateTime(2025, 5, 21, 7, 1),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Fundo com imagem
          SizedBox.expand(
            child: Image.asset('assets/images/login1.jpg', fit: BoxFit.cover),
          ),

          // Conteúdo principal (Sidebar + Conteúdo)
          Row(
            children: [
              // SIDEBAR
              Container(
                width: 220,
                color: const Color(0xFFF3F6F9).withOpacity(0.95),
                padding: const EdgeInsets.symmetric(
                  vertical: 30,
                  horizontal: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Icon(
                        Icons.car_rental,
                        size: 60,
                        color: Colors.green[700],
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Center(
                      child: Text(
                        'Nome do Funcionário',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 30),
                    const Text(
                      'Navegação',
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                    const SizedBox(height: 10),
                    SidebarItem(
                      icon: Icons.home,
                      label: 'Início',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Você já está na página inicial."),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 30),
                    const Text(
                      'Configurações',
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                    const SizedBox(height: 10),
                    SidebarItem(
                      icon: Icons.person,
                      label: 'Meu perfil',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MeuPerfilPage(),
                          ),
                        );
                      },
                    ),
                    SidebarItem(
                      icon: Icons.logout,
                      label: 'Logout',
                      onTap: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),

              // CONTEÚDO PRINCIPAL
              Expanded(
                child: Column(
                  children: [
                    // Topo com abas e filtros
                    Container(
                      padding: const EdgeInsets.all(16),
                      alignment: Alignment.centerLeft,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              _TabChip(
                                label: 'Todas as viagens',
                                selected: isAllTripsSelected,
                                onTap: () =>
                                    setState(() => isAllTripsSelected = true),
                              ),
                              const SizedBox(width: 20),
                              _TabChip(
                                label: 'Minhas viagens',
                                selected: !isAllTripsSelected,
                                onTap: () =>
                                    setState(() => isAllTripsSelected = false),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              SizedBox(
                                width: 400,
                                child: DropdownButtonFormField<String>(
                                  decoration: _fieldDecoration(),
                                  hint: const Text("Selecione a origem..."),
                                  value: origemSelecionada,
                                  items: const [
                                    DropdownMenuItem(
                                      value: 'AGT Maracaí',
                                      child: Text('AGT Maracaí'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'AGT Santa Cruz',
                                      child: Text('AGT Santa Cruz'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'AGT São Pedro',
                                      child: Text('AGT São Pedro'),
                                    ),
                                  ],
                                  onChanged: (v) =>
                                      setState(() => origemSelecionada = v),
                                ),
                              ),
                              const SizedBox(width: 10),
                              SizedBox(
                                width: 400,
                                child: DropdownButtonFormField<String>(
                                  decoration: _fieldDecoration(),
                                  hint: const Text("Selecione o destino..."),
                                  value: destinoSelecionado,
                                  items: const [
                                    DropdownMenuItem(
                                      value: 'IMT Paraguaçu Paulista',
                                      child: Text('IMT Paraguaçu Paulista'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'IMT Anaurilândia',
                                      child: Text('IMT Anaurilândia'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'IMT Santa Cruz',
                                      child: Text('IMT Santa Cruz'),
                                    ),
                                  ],
                                  onChanged: (v) =>
                                      setState(() => destinoSelecionado = v),
                                ),
                              ),
                              const SizedBox(width: 10),
                              SizedBox(
                                width: 110,
                                height: 50,
                                child: ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.grey.shade200,
                                    foregroundColor: Colors.black87,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      side: BorderSide(
                                        color: Colors.grey.shade400,
                                      ),
                                    ),
                                  ),
                                  icon: const Icon(
                                    Icons.filter_list,
                                    color: Colors.black54,
                                  ),
                                  label: const Text(
                                    "Filtrar",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  onPressed: () {
                                    // Aqui você filtra _trips de acordo com origem/destino, se quiser
                                    debugPrint("Origem: $origemSelecionada");
                                    debugPrint("Destino: $destinoSelecionado");
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Grade de cards (até 3 por linha)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: LayoutBuilder(
                          builder: (context, c) {
                            int cols = 1;
                            if (c.maxWidth >= 1100) {
                              cols = 3;
                            } else if (c.maxWidth >= 750) {
                              cols = 2;
                            }

                            return GridView.builder(
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: cols,
                                    crossAxisSpacing: 16,
                                    mainAxisSpacing: 16,
                                    childAspectRatio: 1.85,
                                  ),
                              itemCount: _trips.length,
                              itemBuilder: (context, i) {
                                final trip = _trips[i];
                                return TripCard(
                                  trip: trip,
                                  onTap: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Solicitado carona na frota ${trip.fleetNumber}',
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  InputDecoration _fieldDecoration() => InputDecoration(
    filled: true,
    fillColor: Colors.white,
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
  );
}

// Chip de aba customizado
class _TabChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _TabChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? Colors.green : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? Colors.green : Colors.grey,
            width: 2,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : Colors.grey,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

// COMPONENTE SIDEBAR ITEM
class SidebarItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const SidebarItem({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  State<SidebarItem> createState() => _SidebarItemState();
}

class _SidebarItemState extends State<SidebarItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: _isHovered ? Colors.green.shade50 : null,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: widget.onTap,
            child: ListTile(
              leading: Icon(widget.icon, color: Colors.green[700]),
              title: Text(
                // <-- usa o label correto
                widget.label,
                style: const TextStyle(color: Colors.black87),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
