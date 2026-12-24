import 'package:flutter/material.dart';

Future<void> afficherSucces(
  BuildContext context,
  String titre,
  String message,
) {
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) => AlertDialog(
      title: Text(titre),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: const Text('OK'),
        ),
      ],
    ),
  );
}

void afficherErreur(BuildContext context, Object erreur) {
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text('Erreur : $erreur')));
}
