import 'package:cloud_firestore/cloud_firestore.dart' show QuerySnapshot;
import 'package:flutter/material.dart';

import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';
import '../widgets/menu_lateral.dart';
import '../widgets/navigation_magazine.dart';
import 'ajout_redacteur_page.dart';
import 'modifier_redacteur_page.dart';
import 'supprimer_redacteur_page.dart';

class RedacteurInfoPage extends StatefulWidget {
  final RedacteurController controller;

  const RedacteurInfoPage({super.key, required this.controller});

  @override
  State<RedacteurInfoPage> createState() => _RedacteurInfoPageState();
}

class _RedacteurInfoPageState extends State<RedacteurInfoPage> {
  late final TextEditingController _rechercheController;
  String _filtreActif = 'Tous';

  @override
  void initState() {
    super.initState();
    _rechercheController = TextEditingController();
  }

  @override
  void dispose() {
    _rechercheController.dispose();
    super.dispose();
  }

  void _ouvrir(BuildContext context, Widget page) {
    Navigator.pop(context);
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  void _navigation(BuildContext context, int index) {
    if (index == 0) {
      Navigator.of(context).popUntil((route) => route.isFirst);
    } else if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => AjoutRedacteurPage(controller: widget.controller),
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
        onAccueil: () =>
            Navigator.of(context).popUntil((route) => route.isFirst),
        onAjouter: () =>
            _ouvrir(context, AjoutRedacteurPage(controller: widget.controller)),
        onInformations: () => Navigator.pop(context),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: widget.controller.redacteursStream,
        builder: (context, snapshot) {
          final redacteurs = snapshot.hasData
              ? snapshot.data!.docs.map(Redacteur.fromFirestore).toList()
              : <Redacteur>[];
          final specialites =
              redacteurs
                  .map((redacteur) => redacteur.specialite.trim())
                  .where((specialite) => specialite.isNotEmpty)
                  .toSet()
                  .toList()
                ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
          final filtres = ['Tous', ...specialites];
          final filtre = filtres.contains(_filtreActif) ? _filtreActif : 'Tous';
          final recherche = _rechercheController.text.trim().toLowerCase();
          final visibles = redacteurs.where((redacteur) {
            final correspondAuFiltre =
                filtre == 'Tous' || redacteur.specialite.trim() == filtre;
            final correspondALaRecherche =
                recherche.isEmpty ||
                redacteur.nom.toLowerCase().contains(recherche) ||
                redacteur.specialite.toLowerCase().contains(recherche);
            return correspondAuFiltre && correspondALaRecherche;
          }).toList();

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Nos rédacteurs',
                            style: texte.headlineLarge?.copyWith(
                              color: couleurs.primary,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'Équipe éditoriale en temps réel',
                            style: texte.bodySmall?.copyWith(
                              color: couleurs.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: couleurs.primaryContainer,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Text(
                        '${visibles.length} / ${redacteurs.length}',
                        style: texte.labelMedium?.copyWith(
                          color: couleurs.onPrimaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
                child: TextField(
                  controller: _rechercheController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Rechercher par nom ou spécialité…',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _rechercheController.text.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Effacer la recherche',
                            onPressed: () {
                              _rechercheController.clear();
                              setState(() {});
                            },
                            icon: const Icon(Icons.close),
                          ),
                    filled: true,
                    fillColor: couleurs.surfaceContainer,
                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(28),
                      borderSide: BorderSide(color: couleurs.outlineVariant),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(28),
                      borderSide: BorderSide(color: couleurs.outlineVariant),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 58,
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
                  scrollDirection: Axis.horizontal,
                  itemCount: filtres.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final choix = filtres[index];
                    final selectionne = choix == filtre;
                    return ChoiceChip(
                      label: Text(choix),
                      selected: selectionne,
                      onSelected: (_) => setState(() => _filtreActif = choix),
                      selectedColor: couleurs.primary,
                      backgroundColor: couleurs.surfaceContainer,
                      side: BorderSide(
                        color: selectionne
                            ? couleurs.primary
                            : couleurs.outlineVariant,
                      ),
                      labelStyle: texte.labelMedium?.copyWith(
                        color: selectionne
                            ? couleurs.onPrimary
                            : couleurs.onSurfaceVariant,
                      ),
                      showCheckmark: false,
                    );
                  },
                ),
              ),
              Expanded(
                child: snapshot.hasError
                    ? _EtatListe(
                        icone: Icons.cloud_off,
                        titre: 'Erreur de chargement',
                        message: '${snapshot.error}',
                      )
                    : snapshot.connectionState == ConnectionState.waiting
                    ? const Center(child: CircularProgressIndicator())
                    : visibles.isEmpty
                    ? _EtatVide(
                        aucunRedacteur: redacteurs.isEmpty,
                        onReinitialiser: () {
                          _rechercheController.clear();
                          setState(() => _filtreActif = 'Tous');
                        },
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 92),
                        itemCount: visibles.length,
                        itemBuilder: (context, index) => _CarteRedacteur(
                          redacteur: visibles[index],
                          controller: widget.controller,
                        ),
                      ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AjoutRedacteurPage(controller: widget.controller),
          ),
        ),
        icon: const Icon(Icons.add),
        label: const Text('Ajouter'),
      ),
      bottomNavigationBar: NavigationMagazine(
        selectedIndex: 1,
        onDestinationSelected: (index) => _navigation(context, index),
      ),
    );
  }
}

class _CarteRedacteur extends StatelessWidget {
  final Redacteur redacteur;
  final RedacteurController controller;

  const _CarteRedacteur({required this.redacteur, required this.controller});

  String get _initiales {
    final parties = redacteur.nom.trim().split(RegExp(r'\s+'));
    if (parties.isEmpty || parties.first.isEmpty) return '?';
    final premiere = parties.first.substring(0, 1);
    return parties.length == 1
        ? premiere.toUpperCase()
        : '$premiere${parties.last.substring(0, 1)}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final couleurs = Theme.of(context).colorScheme;
    final texte = Theme.of(context).textTheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: couleurs.primaryContainer,
              foregroundColor: couleurs.onPrimaryContainer,
              child: Text(
                _initiales,
                style: texte.titleMedium?.copyWith(
                  color: couleurs.onPrimaryContainer,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    redacteur.nom,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: texte.titleMedium?.copyWith(color: couleurs.primary),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: couleurs.secondaryContainer,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Text(
                      redacteur.specialite,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: texte.labelSmall?.copyWith(
                        color: couleurs.onSecondaryContainer,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Modifier ${redacteur.nom}',
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ModifierRedacteurPage(
                    redacteur: redacteur,
                    controller: controller,
                  ),
                ),
              ),
              icon: const Icon(Icons.edit_outlined),
              color: couleurs.secondary,
              visualDensity: VisualDensity.compact,
            ),
            IconButton(
              tooltip: 'Supprimer ${redacteur.nom}',
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SupprimerRedacteurPage(
                    redacteur: redacteur,
                    controller: controller,
                  ),
                ),
              ),
              icon: const Icon(Icons.delete_outline),
              color: couleurs.error,
              visualDensity: VisualDensity.compact,
            ),
          ],
        ),
      ),
    );
  }
}

class _EtatVide extends StatelessWidget {
  final bool aucunRedacteur;
  final VoidCallback onReinitialiser;

  const _EtatVide({
    required this.aucunRedacteur,
    required this.onReinitialiser,
  });

  @override
  Widget build(BuildContext context) {
    final couleurs = Theme.of(context).colorScheme;
    final texte = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: couleurs.surfaceContainerHigh,
              child: Icon(
                Icons.person_search,
                color: couleurs.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              aucunRedacteur ? 'Aucun rédacteur trouvé' : 'Aucun résultat',
              style: texte.titleLarge?.copyWith(color: couleurs.primary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              aucunRedacteur
                  ? 'Ajoutez un premier profil à votre équipe éditoriale.'
                  : 'Aucun profil ne correspond à la recherche actuelle.',
              style: texte.bodyMedium?.copyWith(
                color: couleurs.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            if (!aucunRedacteur) ...[
              const SizedBox(height: 12),
              TextButton(
                onPressed: onReinitialiser,
                child: const Text('Réinitialiser les filtres'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _EtatListe extends StatelessWidget {
  final IconData icone;
  final String titre;
  final String message;

  const _EtatListe({
    required this.icone,
    required this.titre,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    final couleurs = Theme.of(context).colorScheme;
    final texte = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icone, size: 40, color: couleurs.error),
            const SizedBox(height: 12),
            Text(titre, style: texte.titleLarge),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: texte.bodySmall?.copyWith(
                color: couleurs.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
