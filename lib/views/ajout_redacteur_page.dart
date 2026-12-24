import 'package:flutter/material.dart';

import '../controllers/redacteur_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/champ_redacteur.dart';
import '../widgets/navigation_magazine.dart';
import 'redacteur_info_page.dart';

class AjoutRedacteurPage extends StatefulWidget {
  final RedacteurController controller;

  const AjoutRedacteurPage({super.key, required this.controller});

  @override
  State<AjoutRedacteurPage> createState() => _AjoutRedacteurPageState();
}

class _AjoutRedacteurPageState extends State<AjoutRedacteurPage> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _specialiteController = TextEditingController();
  bool _enCours = false;

  static const _suggestions = [
    'Culture',
    'Politique',
    'Sport',
    'Économie',
    'Société',
    'Technologie',
  ];

  @override
  void dispose() {
    _nomController.dispose();
    _specialiteController.dispose();
    super.dispose();
  }

  Future<void> _ajouter() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _enCours = true);
    try {
      await widget.controller.ajouterRedacteur(
        _nomController.text.trim(),
        _specialiteController.text.trim(),
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Rédacteur ajouté avec succès.')),
      );
      Navigator.pop(context);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Impossible d’ajouter le rédacteur : $error')),
      );
    } finally {
      if (mounted) setState(() => _enCours = false);
    }
  }

  void _navigation(BuildContext context, int index) {
    if (index == 0) {
      Navigator.of(context).popUntil((route) => route.isFirst);
    } else if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => RedacteurInfoPage(controller: widget.controller),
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
          'Nouvelle fiche',
          style: texte.titleLarge?.copyWith(color: couleurs.primary),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'NOUVEAU PROFIL',
              style: texte.labelMedium?.copyWith(
                color: couleurs.secondary,
                letterSpacing: 1.4,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Ajouter un rédacteur',
              style: texte.headlineMedium?.copyWith(color: couleurs.primary),
            ),
            const SizedBox(height: 8),
            Text(
              'Complétez les informations du membre de votre équipe éditoriale.',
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ChampRedacteur(
                        controleur: _nomController,
                        libelle: 'Nom complet',
                        exemple: 'Ex. : Marie Dupont',
                        icone: Icons.person_outline,
                        validator: (valeur) {
                          if (valeur == null || valeur.trim().isEmpty) {
                            return 'Veuillez saisir le nom du rédacteur.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 18),
                      ChampRedacteur(
                        controleur: _specialiteController,
                        libelle: 'Spécialité',
                        exemple: 'Ex. : Culture',
                        aide:
                            'Choisissez une suggestion ou saisissez la vôtre.',
                        icone: Icons.category_outlined,
                        validator: (valeur) {
                          if (valeur == null || valeur.trim().isEmpty) {
                            return 'Veuillez saisir une spécialité.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: _suggestions
                            .map(
                              (specialite) => ActionChip(
                                label: Text(specialite),
                                onPressed: () {
                                  _specialiteController.text = specialite;
                                  setState(() {});
                                },
                              ),
                            )
                            .toList(),
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: _enCours ? null : _ajouter,
                          icon: _enCours
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.person_add_alt_1),
                          label: Text(
                            _enCours ? 'Enregistrement…' : 'Créer le profil',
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
            const SizedBox(height: 14),
            Row(
              children: [
                Icon(
                  Icons.cloud_done_outlined,
                  size: 18,
                  color: CouleursApp.succes,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Les informations seront enregistrées dans la collection redacteurs.',
                    style: texte.bodySmall?.copyWith(
                      color: couleurs.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationMagazine(
        selectedIndex: 2,
        onDestinationSelected: (index) => _navigation(context, index),
      ),
    );
  }
}
