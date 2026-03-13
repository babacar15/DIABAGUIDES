# DIABA GUIDES — Code Flutter Complet

## Structure du projet

```
diaba_guides/
├── pubspec.yaml                    ← Dépendances
├── lib/
│   ├── main.dart                   ← Point d'entrée + navigation
│   ├── theme/
│   │   └── app_theme.dart          ← Thème bleu complet + couleurs
│   ├── models/
│   │   └── models.dart             ← Modèles de données + données demo
│   ├── widgets/
│   │   └── common_widgets.dart     ← Composants réutilisables
│   └── screens/
│       ├── splash_screen.dart      ← Écran de chargement
│       ├── onboarding_screen.dart  ← 3 écrans d'introduction
│       ├── login_screen.dart       ← Connexion + Inscription
│       ├── home_screen.dart        ← Accueil avec filtres
│       ├── detail_screen.dart      ← Fiche complète d'un lieu
│       └── other_screens.dart      ← Carte, IA, Favoris, Profil
```

## Couleurs principales (Bleu)

| Nom           | Hex       | Usage                    |
|---------------|-----------|--------------------------|
| primary       | #1756B8   | Boutons, AppBar, accents |
| primaryDark   | #0D3D8A   | Hover, ombres            |
| primaryLight  | #E6F1FB   | Fonds clairs             |
| gold          | #D4952A   | Accent doré              |
| dark          | #1A1614   | Texte principal          |
| surface       | #FAFAF9   | Fond de page             |
| muted         | #7A746F   | Texte secondaire         |

## Import dans FlutterFlow

### Méthode 1 — Import GitHub (recommandée)

1. Créez un dépôt GitHub privé
2. Uploadez tous les fichiers de ce ZIP
3. Dans FlutterFlow : **Settings → GitHub → Connect Repository**
4. Sélectionnez votre dépôt → **Import**

### Méthode 2 — Configuration manuelle du thème

1. FlutterFlow → **Theme Settings**
2. **Primary Color** → `#1756B8`
3. **Secondary Color** → `#D4952A`
4. **Background** → `#FAFAF9`
5. **Typography** → Police **Sora** (Google Fonts)
6. Recréez les écrans en utilisant les couleurs ci-dessus

### Méthode 3 — Utiliser le code Flutter directement

```bash
# 1. Installer Flutter (https://flutter.dev)
flutter --version

# 2. Aller dans le dossier
cd diaba_guides

# 3. Installer les dépendances
flutter pub get

# 4. Lancer sur Android (avec émulateur démarré)
flutter run

# 5. Lancer sur iOS (Mac requis)
flutter run -d ios

# 6. Compiler APK Android
flutter build apk --release
```

## Prochaines étapes de développement

1. **Firebase** — Configurer Authentication + Firestore
2. **Google Maps** — Ajouter la vraie carte avec `google_maps_flutter`
3. **API Backend** — Connecter au backend PostgreSQL (schéma SQL fourni)
4. **Notifications** — Configurer Firebase Messaging
5. **Multilingue** — Ajouter les fichiers de traduction (FR/EN/ZH)

## Contact & Support

Application DIABA GUIDES — Guide du commerçant africain en Chine
