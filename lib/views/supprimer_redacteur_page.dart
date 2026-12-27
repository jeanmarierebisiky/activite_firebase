import 'package:flutter/material.dart';

import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';

class SupprimerRedacteurPage extends StatefulWidget {
  final Redacteur redacteur;

  const SupprimerRedacteurPage({
    super.key,
    required this.redacteur,
  });

  @override
  State<SupprimerRedacteurPage> createState() =>
      _SupprimerRedacteurPageState();
}

class _SupprimerRedacteurPageState
    extends State<SupprimerRedacteurPage> {
  final RedacteurController controller = RedacteurController();

  bool chargement = false;

  Future<void> _supprimer() async {
    setState(() => chargement = true);

    try {
      await controller.supprimerRedacteur(widget.redacteur.id);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Rédacteur supprimé avec succès.'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur : $e')),
      );
    } finally {
      if (mounted) setState(() => chargement = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Supprimer un rédacteur')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.warning_amber_rounded,
              size: 85,
              color: Colors.red,
            ),
            const SizedBox(height: 20),
            const Text(
              'Confirmation de suppression',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              'Voulez-vous vraiment supprimer '
              '${widget.redacteur.nom} ?',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
                onPressed: chargement ? null : _supprimer,
                icon: const Icon(Icons.delete),
                label: Text(
                  chargement ? 'Suppression...' : 'Confirmer la suppression',
                ),
              ),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: chargement
                  ? null
                  : () => Navigator.pop(context, false),
              child: const Text('Annuler'),
            ),
          ],
        ),
      ),
    );
  }
}