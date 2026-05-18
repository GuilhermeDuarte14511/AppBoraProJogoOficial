import 'package:flutter/material.dart';
import '../../domain/entities/partida_publica.dart';

class PartidaPublicaCard extends StatelessWidget {
  final PartidaPublica partida;
  const PartidaPublicaCard({super.key, required this.partida});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF192238),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(partida.titulo, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
              Text(partida.textoDistancia, style: const TextStyle(color: Color(0xFFB7FF00))),
            ],
          ),
          const SizedBox(height: 8),
          Text(partida.local.enderecoCompleto, style: const TextStyle(color: Colors.white54, fontSize: 12)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(' • ', style: const TextStyle(color: Colors.white70, fontSize: 14)),
              Text(partida.textoValor, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            ],
          )
        ],
      ),
    );
  }
}