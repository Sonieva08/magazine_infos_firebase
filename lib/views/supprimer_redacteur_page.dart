import 'package:flutter/material.dart';

import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';
import '../widgets/dialogues.dart';
import '../widgets/navigation_magazine.dart';
import 'ajout_redacteur_page.dart';

class SupprimerRedacteurPage extends StatefulWidget {
  final Redacteur redacteur;
  final RedacteurController controller;

  const SupprimerRedacteurPage({
    super.key,
    required this.redacteur,
    required this.controller,
  });

  @override
  State<SupprimerRedacteurPage> createState() => _SupprimerRedacteurPageState();
}

class _SupprimerRedacteurPageState extends State<SupprimerRedacteurPage> {
  bool _enCours = false;

  Future<void> _supprimer() async {
    setState(() => _enCours = true);
    try {
      await widget.controller.supprimerRedacteur(widget.redacteur.id);
      if (!mounted) return;
      await afficherSucces(
        context,
        'Suppression réussie',
        'Le rédacteur « ${widget.redacteur.nom} » a été supprimé.',
      );
      if (mounted) Navigator.pop(context);
    } catch (error) {
      if (mounted) afficherErreur(context, error);
    } finally {
      if (mounted) setState(() => _enCours = false);
    }
  }

  void _navigation(BuildContext context, int index) {
    if (index == 0) {
      Navigator.of(context).popUntil((route) => route.isFirst);
    } else if (index == 1) {
      Navigator.pop(context);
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
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Retour',
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text(
          'Supprimer la fiche',
          style: texte.titleLarge?.copyWith(color: couleurs.primary),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 28, 22, 22),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 34,
                    backgroundColor: couleurs.errorContainer,
                    child: Icon(
                      Icons.delete_outline,
                      size: 34,
                      color: couleurs.error,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Confirmer la suppression',
                    style: texte.headlineSmall?.copyWith(
                      color: couleurs.primary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Cette action supprimera définitivement cette fiche de votre équipe.',
                    style: texte.bodyMedium?.copyWith(
                      color: couleurs.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: couleurs.surfaceContainer,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: couleurs.primaryContainer,
                          foregroundColor: couleurs.onPrimaryContainer,
                          child: Text(_initiales(widget.redacteur.nom)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.redacteur.nom,
                                style: texte.titleMedium?.copyWith(
                                  color: couleurs.primary,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                widget.redacteur.specialite,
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
                  const SizedBox(height: 22),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: _enCours ? null : _supprimer,
                      style: FilledButton.styleFrom(
                        backgroundColor: couleurs.error,
                        foregroundColor: couleurs.onError,
                      ),
                      icon: _enCours
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.delete_forever_outlined),
                      label: Text(
                        _enCours ? 'Suppression…' : 'Supprimer définitivement',
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: _enCours ? null : () => Navigator.pop(context),
                      child: const Text('Conserver la fiche'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: NavigationMagazine(
        selectedIndex: 1,
        onDestinationSelected: (index) => _navigation(context, index),
      ),
    );
  }

  String _initiales(String nom) {
    final parties = nom.trim().split(RegExp(r'\s+'));
    if (parties.isEmpty || parties.first.isEmpty) return '?';
    return parties.length == 1
        ? parties.first.characters.first.toUpperCase()
        : '${parties.first.characters.first}${parties.last.characters.first}'
              .toUpperCase();
  }
}
