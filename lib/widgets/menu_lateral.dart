import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class MenuLateral extends StatelessWidget {
  final VoidCallback onAccueil;
  final VoidCallback onAjouter;
  final VoidCallback onInformations;

  const MenuLateral({
    super.key,
    required this.onAccueil,
    required this.onAjouter,
    required this.onInformations,
  });

  Widget _entree(
    BuildContext context,
    IconData icone,
    String libelle,
    VoidCallback onTap,
  ) {
    return ListTile(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14),
      leading: Icon(icone, color: CouleursApp.texteMenu),
      title: Text(
        libelle,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: CouleursApp.texteMenu,
        ),
      ),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 310,
      backgroundColor: Theme.of(context).colorScheme.primary,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.secondary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      Icons.auto_stories,
                      color: CouleursApp.accent,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Magazine Infos',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Fermer le menu',
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close, size: 20),
                    color: CouleursApp.texteMenu,
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: CouleursApp.accent,
                      foregroundColor: Theme.of(context).colorScheme.primary,
                      child: const Icon(Icons.edit_note),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Espace rédaction',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(color: Colors.white),
                          ),
                          Text(
                            'Gestion de l’équipe éditoriale',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: CouleursApp.texteMenu),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _entree(
                context,
                Icons.dashboard,
                'Tableau de bord',
                onAccueil,
              ),
              _entree(
                context,
                Icons.groups,
                'Liste des rédacteurs',
                onInformations,
              ),
              _entree(
                context,
                Icons.person_add_alt_1,
                'Ajouter un rédacteur',
                onAjouter,
              ),
              const Spacer(),
              Divider(color: Colors.white.withValues(alpha: 0.18)),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(Icons.cloud_done, size: 16, color: Colors.white70),
                  const SizedBox(width: 8),
                  Text(
                    'Cloud Firestore · temps réel',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: CouleursApp.texteMenu,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'Flutter · Architecture MVC',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: CouleursApp.texteMenu.withValues(alpha: 0.8),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
