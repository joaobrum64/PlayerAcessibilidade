import 'package:flutter/material.dart';
import '../widgets/capa_album.dart';
import '../widgets/info_musica.dart';
import '../widgets/barra_progresso.dart';
import '../widgets/controles_player.dart';

class PlayerScreen extends StatefulWidget {
  const PlayerScreen({super.key});

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  bool tocando = false;
  bool curtida = false;
  double progresso = 0;
  int duracao = 225;

  String formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString();
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$secs';
  }

  @override
  Widget build(BuildContext context) {
    const double espacoBotoes = 40;
    const Color backgroundColor = Color(0xFF121C11);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CapaAlbum(
                      url:
                          'https://upload.wikimedia.org/wikipedia/en/4/42/Beatles_-_Abbey_Road.jpg',
                      descricao: 'Capa do álbum Abbey Road dos Beatles',
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const InfoMusica(
                            titulo: 'Come Together',
                            artista: 'The Beatles',
                          ),
                          const SizedBox(height: 16),
                          BarraProgresso(
                            progresso: progresso,
                            duracao: duracao,
                            formatTime: formatTime,
                            onChanged: (value) {
                              setState(() {
                                progresso = (value / duracao) * 100;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),
                ControlesPlayer(
                  tocando: tocando,
                  curtida: curtida,
                  espacoBotoes: espacoBotoes,
                  onPlayPause: () {
                    setState(() {
                      tocando = !tocando;
                    });
                  },
                  onCurtida: () {
                    setState(() {
                      curtida = !curtida;
                    });
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
