import 'package:flutter/material.dart';

import '../models/redacteur.dart';
import '../widgets/section_texte.dart';
import 'modifier_redacteur_page.dart';
import 'supprimer_redacteur_page.dart';

class RedacteurInfoPage extends StatelessWidget {
  final Redacteur redacteur;

  const RedacteurInfoPage({
    super.key,
    required this.redacteur,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Détails du rédacteur')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const CircleAvatar(
              radius: 45,
              child: Icon(Icons.person, size: 50),
            ),
            const SizedBox(height: 25),
            SectionTexte(
              titre: 'Nom complet',
              valeur: redacteur.nom,
              icone: Icons.person,
            ),
            SectionTexte(
              titre: 'Spécialité',
              valeur: redacteur.specialite,
              icone: Icons.edit_note,
            ),
            const Spacer(),
            FilledButton.icon(
              icon: const Icon(Icons.edit),
              label: const Text('Modifier'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ModifierRedacteurPage(
                      redacteur: redacteur,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              icon: const Icon(Icons.delete, color: Colors.red),
              label: const Text(
                'Supprimer',
                style: TextStyle(color: Colors.red),
              ),
              onPressed: () async {
                final supprime = await Navigator.push<bool>(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SupprimerRedacteurPage(
                      redacteur: redacteur,
                    ),
                  ),
                );

                if (supprime == true && context.mounted) {
                  Navigator.pop(context);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}