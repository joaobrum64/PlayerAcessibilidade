import 'package:flutter/material.dart';

class CapaAlbum extends StatelessWidget {
  final String url;
  final String descricao;

  const CapaAlbum({
    super.key,
    required this.url,
    required this.descricao,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: descricao,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.network(
          url,
          height: 200,
          width: 200,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
