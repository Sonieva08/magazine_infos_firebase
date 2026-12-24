import 'package:flutter/material.dart';

class SectionTexte extends StatelessWidget {
  const SectionTexte({super.key});

  @override
  Widget build(BuildContext context) {
    final couleurs = Theme.of(context).colorScheme;
    final texte = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Votre magazine numérique, votre source d’inspiration',
            style: texte.headlineSmall?.copyWith(color: couleurs.primary),
          ),
          const SizedBox(height: 12),
          Text(
            'Retrouvez chaque matin l’essentiel de l’actualité, les tendances '
            'mode, les coulisses culturelles et les analyses de notre rédaction.',
            style: texte.bodyLarge?.copyWith(color: couleurs.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
