import 'package:flutter/material.dart';

class SectionIcone extends StatelessWidget {
  final IconData icone;
  final Color? couleur;
  final double taille;

  const SectionIcone({
    super.key,
    required this.icone,
    this.couleur,
    this.taille = 28,
  });

  @override
  Widget build(BuildContext context) {
    return Icon(
      icone,
      size: taille,
      color: couleur ?? Theme.of(context).colorScheme.primary,
    );
  }
}