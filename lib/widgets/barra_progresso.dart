import 'package:flutter/material.dart';

class BarraProgresso extends StatelessWidget {
  final double progresso;
  final int duracao;
  final String Function(int) formatTime;
  final ValueChanged<double> onChanged;

  const BarraProgresso({
    super.key,
    required this.progresso,
    required this.duracao,
    required this.formatTime,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              formatTime(((progresso / 100) * duracao).toInt()),
              style: const TextStyle(color: Colors.white),
            ),
            Text(
              formatTime(duracao),
              style: const TextStyle(color: Colors.white70),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Semantics(
          label: 'Progresso da música',
          value: '${progresso.toInt()} por cento',
          child: Slider(
            min: 0,
            max: duracao.toDouble(),
            value: (progresso / 100) * duracao,
            onChanged: onChanged,
            activeColor: Colors.white,
            inactiveColor: Colors.white24,
            thumbColor: Colors.white,
          ),
        ),
      ],
    );
  }
}
