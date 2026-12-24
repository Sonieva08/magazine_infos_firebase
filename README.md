# Magazine Infos — Gestion des rédacteurs

Application Flutter de gestion des rédacteurs avec Cloud Firestore. L’interface
permet de consulter, rechercher, ajouter, modifier et supprimer des profils.

## Prérequis

- Flutter et Dart compatibles avec les versions indiquées dans `pubspec.yaml`
- Un projet Firebase avec Cloud Firestore activé
- Un appareil Android ou un émulateur

## Configuration Firebase Android

1. Dans Firebase Console, ajoutez une application Android avec l’identifiant
   `com.example.magazine_infos_redacteurs`.
2. Téléchargez son fichier `google-services.json` et placez-le dans
   `android/app/google-services.json`.
3. Dans Firestore Database, créez la collection `redacteurs`. Chaque document
   utilise les champs texte `nom` et `specialite`.

Le fichier `google-services.json` est exclu de Git : chaque développeur doit
ajouter la configuration de son propre projet Firebase.

## Lancer l’application

Depuis la racine du projet :

```bash
flutter pub get
flutter run
```

## Vérifier le code

```bash
flutter analyze
```

La configuration Firebase Web n’est pas incluse. Pour lancer l’application
dans Chrome, il faudra ajouter et initialiser les options Firebase Web.
