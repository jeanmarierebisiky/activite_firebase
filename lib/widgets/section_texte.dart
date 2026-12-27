import 'package:flutter/material.dart';

class SectionTexte extends StatelessWidget {
  final String titre;
  final String valeur;
  final IconData icone;

  const SectionTexte({
    super.key,
    required this.titre,
    required this.valeur,
    required this.icone,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icone, color: Theme.of(context).colorScheme.primary),
        title: Text(titre),
        subtitle: Text(
          valeur,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}