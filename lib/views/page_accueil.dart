import 'package:cloud_firestore/cloud_firestore.dart' show QuerySnapshot;
import 'package:flutter/material.dart';

import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';
import '../theme/app_theme.dart';
import '../widgets/menu_lateral.dart';
import '../widgets/navigation_magazine.dart';
import 'ajout_redacteur_page.dart';
import 'redacteur_info_page.dart';

class PageAccueil extends StatelessWidget {
  final RedacteurController controller = RedacteurController();

  PageAccueil({super.key});

  void _ouvrir(BuildContext context, Widget page) {
    Navigator.pop(context);
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  void _navigation(BuildContext context, int index) {
    if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => RedacteurInfoPage(controller: controller),
        ),
      );
    } else if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => AjoutRedacteurPage(controller: controller),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final couleurs = Theme.of(context).colorScheme;
    final texte = Theme.of(context).textTheme;

    return Scaffold(
      appBar: const EnteteMagazine(),
      drawer: MenuLateral(
        onAccueil: () => Navigator.pop(context),
        onAjouter: () =>
            _ouvrir(context, AjoutRedacteurPage(controller: controller)),
        onInformations: () =>
            _ouvrir(context, RedacteurInfoPage(controller: controller)),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: controller.redacteursStream,
        builder: (context, snapshot) {
          final redacteurs = snapshot.hasData
              ? snapshot.data!.docs.map(Redacteur.fromFirestore).toList()
              : <Redacteur>[];
          final specialites = redacteurs
              .map((redacteur) => redacteur.specialite.trim())
              .where((specialite) => specialite.isNotEmpty)
              .toSet();

          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            children: [
              Text(
                'Rédacteur en chef • Édition numérique',
                style: texte.labelMedium?.copyWith(color: couleurs.secondary),
              ),
              const SizedBox(height: 4),
              Text(
                'Bonjour, équipe',
                style: texte.displaySmall?.copyWith(color: couleurs.primary),
              ),
              const SizedBox(height: 6),
              Text(
                'Pilotez votre équipe éditoriale et vos spécialités en temps réel.',
                style: texte.bodyMedium?.copyWith(
                  color: couleurs.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 22),
              _BanniereEditoriale(
                loading: snapshot.connectionState == ConnectionState.waiting,
              ),
              const SizedBox(height: 26),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Vue d’ensemble', style: texte.titleLarge),
                  Text(
                    'Temps réel',
                    style: texte.labelSmall?.copyWith(
                      color: couleurs.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: _CarteStatistique(
                        icone: Icons.groups,
                        valeur: snapshot.hasError
                            ? '!'
                            : snapshot.hasData
                            ? '${redacteurs.length}'
                            : '—',
                        libelle: 'Rédacteurs',
                        fondIcone: couleurs.secondaryContainer,
                        couleurIcone: couleurs.secondary,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _CarteStatistique(
                        icone: Icons.category,
                        valeur: snapshot.hasError
                            ? '!'
                            : snapshot.hasData
                            ? '${specialites.length}'
                            : '—',
                        libelle: 'Spécialités',
                        fondIcone: CouleursApp.accentConteneur,
                        couleurIcone: CouleursApp.surAccentConteneur,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _CarteStatistique(
                        icone: snapshot.hasError ? Icons.cloud_off : Icons.bolt,
                        valeur: snapshot.hasError
                            ? 'Erreur'
                            : snapshot.connectionState == ConnectionState.active
                            ? 'Live'
                            : '…',
                        libelle: 'Connexion',
                        fondIcone: CouleursApp.succesConteneur,
                        couleurIcone: CouleursApp.succes,
                        valeurTextStyle: texte.titleMedium?.copyWith(
                          color: snapshot.hasError
                              ? couleurs.error
                              : CouleursApp.succes,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 26),
              Text('Accès rapides', style: texte.titleLarge),
              const SizedBox(height: 12),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: _CarteAccesRapide(
                        icone: Icons.person_add_alt_1,
                        titre: 'Ajouter un rédacteur',
                        sousTitre: 'Nouveau profil',
                        primary: true,
                        onTap: () => _ouvrir(
                          context,
                          AjoutRedacteurPage(controller: controller),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _CarteAccesRapide(
                        icone: Icons.groups,
                        titre: 'Consulter les rédacteurs',
                        sousTitre: snapshot.hasData
                            ? '${redacteurs.length} profils'
                            : 'Voir les profils',
                        onTap: () => _ouvrir(
                          context,
                          RedacteurInfoPage(controller: controller),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 26),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Aperçu de l’équipe', style: texte.titleLarge),
                  TextButton(
                    onPressed: () => _ouvrir(
                      context,
                      RedacteurInfoPage(controller: controller),
                    ),
                    child: const Text('Tout voir'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (snapshot.hasError)
                _EtatDonnees(
                  icone: Icons.cloud_off,
                  message: 'Impossible de charger les rédacteurs.',
                  detail: '${snapshot.error}',
                )
              else if (snapshot.connectionState == ConnectionState.waiting)
                const Padding(
                  padding: EdgeInsets.all(28),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (redacteurs.isEmpty)
                const _EtatDonnees(
                  icone: Icons.person_search,
                  message: 'Aucun rédacteur pour le moment.',
                  detail: 'Ajoutez un profil pour commencer.',
                )
              else
                Card(
                  child: Column(
                    children: [
                      for (final redacteur in redacteurs.take(3))
                        _ApercuRedacteur(
                          redacteur: redacteur,
                          isLast: redacteur == redacteurs.take(3).last,
                        ),
                    ],
                  ),
                ),
            ],
          );
        },
      ),
      bottomNavigationBar: NavigationMagazine(
        selectedIndex: 0,
        onDestinationSelected: (index) => _navigation(context, index),
      ),
    );
  }
}

class _BanniereEditoriale extends StatelessWidget {
  final bool loading;

  const _BanniereEditoriale({required this.loading});

  @override
  Widget build(BuildContext context) {
    final couleurs = Theme.of(context).colorScheme;
    final texte = Theme.of(context).textTheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: SizedBox(
        height: 184,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/editorial_room.png',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => ColoredBox(
                color: couleurs.primary,
                child: Icon(
                  Icons.auto_stories,
                  size: 72,
                  color: couleurs.primaryContainer,
                ),
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Color(0xF214213D),
                    Color(0x9914213D),
                    Color(0x2414213D),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: CouleursApp.accent,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.newspaper, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          'ÉDITION 2026',
                          style: texte.labelSmall?.copyWith(
                            color: couleurs.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Salle de rédaction connectée',
                        style: texte.headlineSmall?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        loading
                            ? 'Connexion à Cloud Firestore…'
                            : 'Synchronisation instantanée avec Cloud Firestore.',
                        style: texte.bodySmall?.copyWith(
                          color: couleurs.primaryContainer,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CarteStatistique extends StatelessWidget {
  final IconData icone;
  final String valeur;
  final String libelle;
  final Color fondIcone;
  final Color couleurIcone;
  final TextStyle? valeurTextStyle;

  const _CarteStatistique({
    required this.icone,
    required this.valeur,
    required this.libelle,
    required this.fondIcone,
    required this.couleurIcone,
    this.valeurTextStyle,
  });

  @override
  Widget build(BuildContext context) {
    final couleurs = Theme.of(context).colorScheme;
    final texte = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: fondIcone,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Icon(icone, size: 18, color: couleurIcone),
            ),
            const SizedBox(height: 12),
            Text(
              valeur,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style:
                  valeurTextStyle ??
                  texte.headlineSmall?.copyWith(color: couleurs.primary),
            ),
            const SizedBox(height: 2),
            Text(
              libelle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: texte.labelSmall?.copyWith(
                color: couleurs.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CarteAccesRapide extends StatelessWidget {
  final IconData icone;
  final String titre;
  final String sousTitre;
  final bool primary;
  final VoidCallback onTap;

  const _CarteAccesRapide({
    required this.icone,
    required this.titre,
    required this.sousTitre,
    required this.onTap,
    this.primary = false,
  });

  @override
  Widget build(BuildContext context) {
    final couleurs = Theme.of(context).colorScheme;
    final texte = Theme.of(context).textTheme;
    final foreground = primary ? couleurs.onPrimary : couleurs.primary;

    return Card(
      color: primary ? couleurs.primary : couleurs.surfaceContainer,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: primary
                      ? Colors.white.withValues(alpha: 0.12)
                      : couleurs.secondaryContainer,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icone,
                  color: primary ? CouleursApp.accent : couleurs.secondary,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                titre,
                style: texte.titleMedium?.copyWith(color: foreground),
              ),
              const SizedBox(height: 4),
              Text(
                sousTitre,
                style: texte.labelSmall?.copyWith(
                  color: primary
                      ? couleurs.primaryContainer
                      : couleurs.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EtatDonnees extends StatelessWidget {
  final IconData icone;
  final String message;
  final String detail;

  const _EtatDonnees({
    required this.icone,
    required this.message,
    required this.detail,
  });

  @override
  Widget build(BuildContext context) {
    final couleurs = Theme.of(context).colorScheme;
    final texte = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Icon(icone, color: couleurs.onSurfaceVariant),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(message, style: texte.titleMedium),
                  const SizedBox(height: 4),
                  Text(
                    detail,
                    style: texte.bodySmall?.copyWith(
                      color: couleurs.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ApercuRedacteur extends StatelessWidget {
  final Redacteur redacteur;
  final bool isLast;

  const _ApercuRedacteur({required this.redacteur, required this.isLast});

  String get _initiales {
    final mots = redacteur.nom.trim().split(RegExp(r'\s+'));
    if (mots.isEmpty || mots.first.isEmpty) return '?';
    return mots.length == 1
        ? mots.first.characters.first.toUpperCase()
        : '${mots.first.characters.first}${mots.last.characters.first}'
              .toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final couleurs = Theme.of(context).colorScheme;
    final texte = Theme.of(context).textTheme;

    return Column(
      children: [
        ListTile(
          leading: CircleAvatar(
            backgroundColor: couleurs.primaryContainer,
            foregroundColor: couleurs.onPrimaryContainer,
            child: Text(_initiales),
          ),
          title: Text(
            redacteur.nom,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: texte.titleMedium?.copyWith(color: couleurs.primary),
          ),
          subtitle: Text(
            redacteur.specialite,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          trailing: Icon(Icons.chevron_right, color: couleurs.onSurfaceVariant),
        ),
        if (!isLast)
          Divider(
            height: 1,
            indent: 72,
            color: couleurs.outlineVariant.withValues(alpha: 0.6),
          ),
      ],
    );
  }
}
