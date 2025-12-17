# 📱 QUIZ MASTER – Application de Quiz Flutter

![Quiz Master Screenshot](Doc/assets/screenshots/quiz_master.png)

---

## 📝 Description

### 🎯 À quoi sert l’application ?
**Quiz Master** est une application mobile développée avec **Flutter** permettant de tester ses connaissances via des quiz interactifs et chronométrés.

### ⭐ Fonctionnalités principales
- Questions QCM, Vrai/Faux et Réponses courtes
- Catégories variées
- Modes de jeu : Normal, Rapide, Marathon, Survie, Défi quotidien
- Timer par question
- Système de score avancé :
  - Points par difficulté
  - Bonus de rapidité
  - Bonus de streak
  - Pénalité en cas d’erreur
- Écran de résultats détaillé
- Sauvegarde du meilleur score

### 👥 Public cible
- Étudiants
- Apprenants
- Grand public

---

## 🏗️ Architecture – MVVM

### 📂 Structure
```
lib/
├── core/
│   └── theme/
│       └── theme_provider.dart
│
├── dev/
│   └── seed_firestore.dart
│
├── features/
│   └── quiz/
│       ├── data/
│       │   └── question_repository.dart
│       │
│       ├── models/
│       │   ├── answered_question.dart
│       │   ├── category.dart
│       │   └── question.dart
│       │
│       ├── viewmodels/
│       │   └── quiz_view_model.dart
│       │
│       └── views/
│           ├── screens/
│           │   ├── home_screen.dart
│           │   ├── quiz_screen.dart
│           │   ├── result_screen.dart
│           │   └── review_screen.dart
│           │
│           └── widgets/
│               ├── answer_option.dart
│               └── timer_badge.dart
│
├── firebase_options.dart
└── main.dart

```

### 🧠 Rôles des couches (MVVM)

- **Models** : définissent les structures de données  
  *(questions, catégories, réponses, score par question)*

- **ViewModels** : contiennent la logique métier  
  *(gestion du quiz, modes de jeu, timer, calcul du score, streak, pénalités)*

- **Views** : représentent l’interface utilisateur  
  *(écrans, widgets, navigation)*

- **Data** : gère l’accès aux données  
  *(repository des questions, filtrage, sélection aléatoire)*

### 🔄 Communication
- Provider
- notifyListeners()

---

## 🚀 Installation et lancement

```bash
flutter pub get
flutter run
```

---

## 🎮 Fonctionnement

- Choix du mode de jeu
- Sélection de catégorie
- Quiz avec timer
- Résultats et révision

---

## 👩‍💻 Équipe

- **Sawsen Klai** – Développeuse Flutter  
  *Données, système de score, modes de jeu*

- **Saber Abderafie** – Développeur Flutter  
  *Architecture MVVM, gestion Git*

- **Canada Badiane** – Développeuse Flutter  
  *Design UI, effets visuels (neige), mode sombre et mode clair*

---

## 🛠️ Technologies utilisées

- Flutter 3.x
- Dart 3.x
- provider
- shared_preferences

---

## ⚠️ Défis et solutions

- Gestion du timer → Timer.periodic
- Score dynamique → calcul modulaire
- Synchronisation UI → Provider
