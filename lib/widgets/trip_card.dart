import 'package:flutter/material.dart';

class TripInfo {
  final String fleetNumber;
  final int freeSeats;
  final String origin;
  final String destination;
  final DateTime
  dateTime; // se quiser datas diferentes p/ destino, crie outro campo
  final String? imageAsset; // opcional, não usado agora

  TripInfo({
    required this.fleetNumber,
    required this.freeSeats,
    required this.origin,
    required this.destination,
    required this.dateTime,
    this.imageAsset,
  });
}

class TripCard extends StatelessWidget {
  final TripInfo trip;
  final VoidCallback onTap;

  const TripCard({super.key, required this.trip, required this.onTap});

  String _formatDate(DateTime dt) {
    final d = '${dt.day}/${dt.month}';
    final h =
        '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
    return '$d $h';
  }

  @override
  Widget build(BuildContext context) {
    final green = Colors.green[800];

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12), // respiro no topo
              const Expanded(
                child: SizedBox(),
              ), // área central “vazia” como no print
              // faixa inferior com origem (esq) -> seta -> destino (dir)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // ORIGEM
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            trip.origin,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: green,
                              fontWeight: FontWeight.w800,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _formatDate(trip.dateTime),
                            style: TextStyle(
                              color: Colors.grey.shade700,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 12),
                    const Icon(
                      Icons.arrow_right_alt_rounded,
                      size: 24,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 12),

                    // DESTINO
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            trip.destination,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: green,
                              fontWeight: FontWeight.w800,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 4),
                          // usando mesma data por enquanto
                          Text(
                            _formatDate(trip.dateTime),
                            style: TextStyle(
                              color: Colors.grey.shade700,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // botão
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: SizedBox(
                  height: 46,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.directions_car),
                    label: const Text(
                      'Pegar carona',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 2,
                    ),
                    onPressed: onTap,
                  ),
                ),
              ),
            ],
          ),

          // badges superiores
          Positioned(top: 10, left: 10, child: _Badge(text: trip.fleetNumber)),
          Positioned(
            top: 10,
            right: 10,
            child: _Badge(text: 'Vagas livres: ${trip.freeSeats}'),
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String text;
  const _Badge({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }
}
