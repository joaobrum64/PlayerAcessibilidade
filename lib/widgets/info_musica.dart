import 'package:flutter/material.dart';

class InfoMusica extends StatelessWidget {
  final String titulo;
  final String artista;

  const InfoMusica({
    super.key,
    required this.titulo,
    required this.artista,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titulo,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          artista,
          style: const TextStyle(
            fontSize: 22,
            color: Colors.white70,
          ),
        ),
      ],
    );
  }
}
