import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class EnteteMagazine extends StatelessWidget implements PreferredSizeWidget {
  const EnteteMagazine({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 1);

  @override
  Widget build(BuildContext context) {
    final couleurs = Theme.of(context).colorScheme;
    final texte = Theme.of(context).textTheme;

    return AppBar(
      leadingWidth: 56,
      leading: Builder(
        builder: (context) => IconButton(
          tooltip: 'Ouvrir le menu de navigation',
          onPressed: () => Scaffold.of(context).openDrawer(),
          style: IconButton.styleFrom(
            fixedSize: const Size(40, 40),
            backgroundColor: couleurs.surfaceContainer,
            foregroundColor: couleurs.primary,
            shape: const CircleBorder(),
          ),
          icon: const Icon(Icons.menu, size: 20),
        ),
      ),
      titleSpacing: 0,
      title: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: couleurs.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.auto_stories, size: 19, color: couleurs.tertiary),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              'Magazine Infos',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: texte.titleMedium?.copyWith(
                color: couleurs.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
      actions: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          decoration: BoxDecoration(
            color: CouleursApp.succesConteneur,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.circle, size: 7, color: CouleursApp.succes),
              const SizedBox(width: 5),
              Text(
                'Sync',
                style: texte.labelSmall?.copyWith(
                  color: CouleursApp.surSuccesConteneur,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Padding(
          padding: const EdgeInsets.only(right: 14),
          child: CircleAvatar(
            radius: 17,
            backgroundColor: couleurs.primaryContainer,
            child: Icon(
              Icons.person_outline,
              size: 20,
              color: couleurs.onPrimaryContainer,
            ),
          ),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Divider(height: 1, color: couleurs.outlineVariant),
      ),
    );
  }
}

class NavigationMagazine extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  const NavigationMagazine({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: selectedIndex,
      onDestinationSelected: onDestinationSelected,
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.dashboard_outlined),
          selectedIcon: Icon(Icons.dashboard),
          label: 'Accueil',
        ),
        NavigationDestination(
          icon: Icon(Icons.groups_outlined),
          selectedIcon: Icon(Icons.groups),
          label: 'Rédacteurs',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_add_alt_1_outlined),
          selectedIcon: Icon(Icons.person_add_alt_1),
          label: 'Ajouter',
        ),
      ],
    );
  }
}
