
import 'package:flutter/material.dart';

import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';
import 'ajout_redacteur_page.dart';
import 'redacteur_info_page.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  final RedacteurController _controller = RedacteurController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      appBar: AppBar(
        title: const Text(
          'MAGAZINE INFOS',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.red.shade700,
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      drawer: Drawer(
  child: Column(
    children: [
      // EN-TÊTE DU MENU
      UserAccountsDrawerHeader(
        decoration: BoxDecoration(
          color: Colors.red.shade700,
        ),
        accountName: const Text(
          'MAGAZINE INFOS',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        accountEmail: const Text(
          'Gestion des rédacteurs',
        ),
        currentAccountPicture: const CircleAvatar(
          backgroundColor: Colors.white,
          child: Icon(
            Icons.newspaper,
            color: Colors.red,
            size: 35,
          ),
        ),
      ),

      // ACCUEIL
      ListTile(
        leading: Icon(
          Icons.home_outlined,
          color: Colors.red.shade700,
        ),
        title: const Text('Accueil'),
        onTap: () {
          Navigator.pop(context);
        },
      ),

      // AJOUTER UN REDACTEUR
      ListTile(
        leading: Icon(
          Icons.person_add_alt_1,
          color: Colors.red.shade700,
        ),
        title: const Text('Ajouter un rédacteur'),
        onTap: () {
          Navigator.pop(context);

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AjoutRedacteurPage(),
            ),
          );
        },
      ),

      // LISTE DES REDACTEURS
      ListTile(
        leading: Icon(
          Icons.groups_outlined,
          color: Colors.red.shade700,
        ),
        title: const Text('Liste des rédacteurs'),
        onTap: () {
          Navigator.pop(context);
        },
      ),

      const Divider(),

      // INFORMATIONS
      ListTile(
        leading: Icon(
          Icons.info_outline,
          color: Colors.red.shade700,
        ),
        title: const Text('À propos'),
        subtitle: const Text('Magazine Infos'),
        onTap: () {
          Navigator.pop(context);

          showAboutDialog(
            context: context,
            applicationName: 'Magazine Infos',
            applicationVersion: '1.0.0',
            applicationIcon: const Icon(
              Icons.newspaper,
              color: Colors.red,
              size: 35,
            ),
            children: const [
              Text(
                'Application de gestion des rédacteurs '
                'développée avec Flutter et Firebase Firestore.',
              ),
            ],
          );
        },
      ),

      const Spacer(),

      const Divider(),

      const Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          'Magazine Infos © 2026',
          style: TextStyle(
            color: Colors.grey,
            fontSize: 12,
          ),
        ),
      ),
    ],
  ),
),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.red.shade700,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.person_add),
        label: const Text('Ajouter'),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AjoutRedacteurPage(),
            ),
          );
        },
      ),

      body: StreamBuilder<List<Redacteur>>(
        stream: _controller.getRedacteurs(),

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      color: Colors.red,
                      size: 55,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Erreur de chargement des données',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${snapshot.error}',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          }

          final redacteurs = snapshot.data ?? [];

          return Column(
            children: [
              // BANNIERE
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.red.shade700,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(25),
                    bottomRight: Radius.circular(25),
                  ),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Bienvenue !',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Gérez les rédacteurs de votre magazine '
                      'en toute simplicité.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              // STATISTIQUE
              Padding(
                padding: const EdgeInsets.all(16),
                child: Card(
                  elevation: 2,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.red.shade50,
                      child: Icon(
                        Icons.people,
                        color: Colors.red.shade700,
                      ),
                    ),
                    title: const Text(
                      'Nombre de rédacteurs',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: Text(
                      '${redacteurs.length}',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.red.shade700,
                      ),
                    ),
                  ),
                ),
              ),

              // TITRE DE LA LISTE
              const Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 5,
                ),
                child: Row(
                  children: [
                    Icon(Icons.people_alt_outlined),
                    SizedBox(width: 8),
                    Text(
                      'Liste des rédacteurs',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              // LISTE FIRESTORE
              Expanded(
                child: redacteurs.isEmpty
                    ? const Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.person_off_outlined,
                              size: 65,
                              color: Colors.grey,
                            ),
                            SizedBox(height: 12),
                            Text(
                              'Aucun rédacteur enregistré',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 16,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Appuyez sur Ajouter pour commencer.',
                              style: TextStyle(
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(
                          16, 5, 16, 90,
                        ),
                        itemCount: redacteurs.length,
                        itemBuilder: (context, index) {
                          final redacteur = redacteurs[index];

                          return Card(
                            elevation: 1,
                            margin: const EdgeInsets.only(bottom: 10),
                            child: ListTile(
                              contentPadding: const EdgeInsets.all(12),

                              leading: CircleAvatar(
                                radius: 25,
                                backgroundColor: Colors.red.shade50,
                                child: Icon(
                                  Icons.person,
                                  color: Colors.red.shade700,
                                ),
                              ),

                              title: Text(
                                redacteur.nom,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              subtitle: Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: Text(
                                  redacteur.specialite,
                                ),
                              ),

                              trailing: const Icon(
                                Icons.arrow_forward_ios,
                                size: 16,
                              ),

                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        RedacteurInfoPage(
                                      redacteur: redacteur,
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
