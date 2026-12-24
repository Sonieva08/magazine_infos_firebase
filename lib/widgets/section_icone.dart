import 'package:flutter/material.dart';

class SectionIcone extends StatelessWidget {
  const SectionIcone({super.key});

  Widget _action(
    BuildContext context,
    IconData icone,
    String libelle,
    Color fond,
    Color couleurIcone,
  ) {
    final texte = Theme.of(context).textTheme;
    return Column(
      children: [
        CircleAvatar(
          radius: 24,
          backgroundColor: fond,
          child: Icon(icone, size: 22, color: couleurIcone),
        ),
        const SizedBox(height: 8),
        Text(libelle, style: texte.labelMedium),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 32, 20, 0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: c.surfaceContainerLow,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _action(
              context,
              Icons.call,
              'Tel',
              c.primaryContainer,
              c.onPrimaryContainer,
            ),
            _action(
              context,
              Icons.mail,
              'Mail',
              c.secondaryContainer,
              c.onSecondaryContainer,
            ),
            _action(
              context,
              Icons.share,
              'Partage',
              c.surfaceContainerHighest,
              c.onSurface,
            ),
          ],
        ),
      ),
    );
  }
}
