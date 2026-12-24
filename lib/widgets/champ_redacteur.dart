import 'package:flutter/material.dart';

class ChampRedacteur extends StatelessWidget {
  final TextEditingController controleur;
  final String libelle;
  final IconData icone;
  final String? aide;
  final String? exemple;
  final String? Function(String?)? validator;

  const ChampRedacteur({
    super.key,
    required this.controleur,
    required this.libelle,
    required this.icone,
    this.aide,
    this.exemple,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controleur,
        decoration: InputDecoration(
          labelText: libelle,
          hintText: exemple,
          helperText: aide,
          prefixIcon: Icon(icone),
        ),
        validator:
            validator ??
            (valeur) => valeur == null || valeur.trim().isEmpty
                ? 'Ce champ est obligatoire'
                : null,
      ),
    );
  }
}
