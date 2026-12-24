import 'package:flutter/material.dart';

import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';
import '../widgets/champ_redacteur.dart';
import '../widgets/dialogues.dart';
import '../widgets/navigation_magazine.dart';
import 'ajout_redacteur_page.dart';

class ModifierRedacteurPage extends StatefulWidget {
  final Redacteur redacteur;
  final RedacteurController controller;

  const ModifierRedacteurPage({
    super.key,
    required this.redacteur,
    required this.controller,
  });

  @override
  State<ModifierRedacteurPage> createState() => _ModifierRedacteurPageState();
}

class _ModifierRedacteurPageState extends State<ModifierRedacteurPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nomController;
  late final TextEditingController _specialiteController;
  bool _enCours = false;

  @override
  void initState() {
    super.initState();
    _nomController = TextEditingController(text: widget.redacteur.nom);
    _specialiteController = TextEditingController(
      text: widget.redacteur.specialite,
    );
  }

  @override
  void dispose() {
    _nomController.dispose();
    _specialiteController.dispose();
    super.dispose();
  }

  Future<void> _enregistrerModifications() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _enCours = true);
    try {
      await widget.controller.modifierRedacteur(
        widget.redacteur.id,
        _nomController.text.trim(),
        _specialiteController.text.trim(),
      );
      if (!mounted) return;
      await afficherSucces(
        context,
        'Modifications enregistrées',
        'La fiche de ${_nomController.text.trim()} a été mise à jour.',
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
          'Modifier la fiche',
          style: texte.titleLarge?.copyWith(color: couleurs.primary),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'MISE À JOUR DU PROFIL',
              style: texte.labelMedium?.copyWith(
                color: couleurs.secondary,
                letterSpacing: 1.3,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Modifier un rédacteur',
              style: texte.headlineMedium?.copyWith(color: couleurs.primary),
            ),
            const SizedBox(height: 8),
            Text(
              'Mettez à jour les informations de cette fiche éditoriale.',
              style: texte.bodyMedium?.copyWith(
                color: couleurs.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 22),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      ChampRedacteur(
                        controleur: _nomController,
                        libelle: 'Nom complet',
                        icone: Icons.person_outline,
                      ),
                      ChampRedacteur(
                        controleur: _specialiteController,
                        libelle: 'Spécialité',
                        icone: Icons.category_outlined,
                      ),
                      const SizedBox(height: 6),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: _enCours
                              ? null
                              : _enregistrerModifications,
                          icon: _enCours
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.save_outlined),
                          label: Text(
                            _enCours ? 'Enregistrement…' : 'Enregistrer',
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: _enCours
                              ? null
                              : () => Navigator.pop(context),
                          child: const Text('Annuler'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: couleurs.surfaceContainer,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: couleurs.secondary),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Les modifications sont synchronisées avec Firestore.',
                      style: texte.bodySmall?.copyWith(
                        color: couleurs.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationMagazine(
        selectedIndex: 1,
        onDestinationSelected: (index) => _navigation(context, index),
      ),
    );
  }
}
