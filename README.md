# 📱 Facturo AI - Gestion Intelligente des Factures

[![Flutter](https://img.shields.io/badge/Flutter-3.35.4-02569B?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.9.2-0175C2?logo=dart)](https://dart.dev)
[![License](https://img.shields.io/badge/License-Proprietary-red.svg)](LICENSE)

Application mobile de gestion automatisée des factures et notes de frais, conçue pour les entreprises françaises dans le cadre de la nouvelle réglementation de septembre 2026.

## 🌟 Fonctionnalités

- 🏠 **Tableau de bord** - Statistiques en temps réel (4 350€, 540€ TVA, 12 notes)
- 🧾 **Récapitulatif TVA** - Détail par facture avec filtres et exports
- 🤖 **Création facture IA** - Workflow intelligent en 4 étapes
- 🎮 **Notes de frais gamifiées** - Système de points et badges
- 💰 **Simulateur d'impôts** - Calcul IR + charges en temps réel
- 📑 **Gestion factures** - 47 factures avec recherche avancée
- 📸 **Scanner OCR** - Extraction automatique des données

## 🚀 Démarrage rapide

### Prérequis

- Flutter 3.35.4+
- Dart 3.9.2+
- Android Studio / Xcode

### Installation

```bash
# Cloner le repository
git clone https://github.com/keitam-lab/Projet-1.git
cd Projet-1

# Installer les dépendances
flutter pub get

# Lancer l'application
flutter run
```

## 📊 Statistiques

| Métrique | Valeur |
|----------|--------|
| **Lignes de code** | ~6000 (Dart) |
| **Écrans** | 10+ screens |
| **Widgets custom** | 15+ composants |
| **Architecture** | MVVM avec Provider |

## 🎨 Design

- **Material Design 3**
- **Palette** : Purple #8B5CF6, Blue #1D4ED8, Orange #F97316
- **Effets** : Glassmorphism, gradients animés

## 🔧 Technologies

- Flutter 3.35.4
- Dart 3.9.2
- Provider (State Management)
- FL Chart (Graphiques)
- Hive (Storage local)

## 📱 Plateformes

- ✅ Android 6.0+ (API 23)
- ⏳ iOS 12.0+ (à venir)
- ⏳ Web (preview disponible)

## 🛠️ Build

```bash
# APK Android
flutter build apk --release

# iOS (macOS uniquement)
flutter build ios --release

# Web
flutter build web --release
```

## 📖 Documentation

- [Guide d'installation](documentation/INSTALLATION.md)
- [Fonctionnalités détaillées](documentation/FONCTIONNALITES.md)
- [Guide développeur](documentation/DEVELOPPEMENT.md)

## 🗺️ Roadmap

### v1.0.0 (Actuelle) ✅
- Application mobile complète
- 7 fonctionnalités principales
- Mode démo fonctionnel

### v1.1.0 (Q2 2026) ⏳
- Intégration Firebase
- OCR réelle (Google Cloud Vision)
- Publication Play Store

### v2.0.0 (Q3 2026) 📋
- Application iOS
- Dashboard web admin
- IA GPT-4

## 🔐 Sécurité

⚠️ **Fichiers sensibles exclus du repository :**
- `android/release-key.jks` (keystore)
- `android/key.properties` (mots de passe)
- `google-services.json` (Firebase config)

## 📄 Licence

© 2026 Facturo AI. Tous droits réservés.

## 👥 Auteurs

- **keitam-lab** - Développement initial

## 🤝 Contributing

Les contributions sont bienvenues ! Veuillez ouvrir une issue ou soumettre une pull request.

---

**Facturo AI v1.0.0** - *Révolutionnez votre gestion comptable* 🚀
