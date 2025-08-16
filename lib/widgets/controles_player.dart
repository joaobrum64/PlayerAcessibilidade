import 'package:flutter/material.dart';

class ControlesPlayer extends StatelessWidget {
  final bool tocando;
  final bool curtida;
  final double espacoBotoes;
  final VoidCallback onPlayPause;
  final VoidCallback onCurtida;

  const ControlesPlayer({
    super.key,
    required this.tocando,
    required this.curtida,
    required this.espacoBotoes,
    required this.onPlayPause,
    required this.onCurtida,
  });

  @override
  Widget build(BuildContext context) {
    const Color playPauseButtonColor = Color(0xFF8DE0F2);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Semantics(
          button: true,
          label: 'Retroceder música',
          child: IconButton(
            iconSize: 64,
            icon: const Icon(Icons.skip_previous, color: Colors.white),
            onPressed: () {},
          ),
        ),
        SizedBox(width: espacoBotoes),
        Semantics(
          button: true,
          label: tocando ? 'Pausar' : 'Reproduzir',
          child: IconButton(
            iconSize: 80,
            icon: Icon(
              tocando ? Icons.pause_circle : Icons.play_circle,
              color: playPauseButtonColor,
            ),
            onPressed: onPlayPause,
          ),
        ),
        SizedBox(width: espacoBotoes),
        Semantics(
          button: true,
          label: 'Próxima faixa',
          child: IconButton(
            iconSize: 64,
            icon: const Icon(Icons.skip_next, color: Colors.white),
            onPressed: () {},
          ),
        ),
        SizedBox(width: espacoBotoes),
        Semantics(
          button: true,
          label: curtida ? 'Gostei' : 'Gostar',
          child: IconButton(
            iconSize: 48,
            icon: Icon(
              curtida ? Icons.favorite : Icons.favorite_border,
              color: playPauseButtonColor,
            ),
            onPressed: onCurtida,
          ),
        ),
      ],
    );
  }
}
