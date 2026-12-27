import 'package:flutter/material.dart';

class SectionTitre extends StatelessWidget {
  final String titre;
  final String? sousTitre;

  const SectionTitre({
    super.key,
    required this.titre,
    this.sousTitre,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titre,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        if (sousTitre != null) ...[
          const SizedBox(height: 5),
          Text(
            sousTitre!,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey.shade600,
                ),
          ),
        ],
      ],
    );
  }
}