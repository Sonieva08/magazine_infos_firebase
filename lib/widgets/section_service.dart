import 'package:flutter/material.dart';

class SectionService extends StatelessWidget {
  const SectionService({super.key});

  Widget _carte(
    BuildContext context,
    String image,
    String titre,
    String sousTitre,
  ) {
    final couleurs = Theme.of(context).colorScheme;
    final texte = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            image,
            height: 112,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(titre, style: texte.titleMedium),
                const SizedBox(height: 4),
                Text(
                  sousTitre,
                  style: texte.bodySmall?.copyWith(
                    color: couleurs.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final couleurs = Theme.of(context).colorScheme;
    final texte = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 32, 20, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text('Rubriques à la une', style: texte.titleLarge),
              Text(
                'Découvrir',
                style: texte.labelMedium?.copyWith(color: couleurs.primary),
              ),
            ],
          ),
          const SizedBox(height: 16),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _carte(
                    context,
                    'assets/images/service1.png',
                    'Actualités',
                    'Décryptages & société',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _carte(
                    context,
                    'assets/images/service2.png',
                    'Mode & Style',
                    'Tendances de saison',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
