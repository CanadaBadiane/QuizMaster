import 'package:cloud_firestore/cloud_firestore.dart';
import '../features/quiz/models/question.dart';

final _db = FirebaseFirestore.instance;

/// 1. Catégories à créer
final categories = [
  {'id': 'cyber', 'name': 'Cybersécurité'},
  {'id': 'reseaux', 'name': 'Réseaux'},
  {'id': 'aws', 'name': 'AWS / Cloud'},
  {'id': 'culture', 'name': 'Culture générale'},
  {'id': 'tech', 'name': 'Technologie'},
];

Future<void> seedCategories() async {
  for (final cat in categories) {
    await _db.collection('categories').doc(cat['id']).set({
      'name': cat['name'],
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}

/// 2. Quelques questions d’exemple pour CHAQUE TYPE

final List<Question> sampleQuestions = [
  // QCM – cybersécurité
  Question(
    id: 'cyber_q1',
    categoryId: 'cyber',
    question: 'Quel est le rôle principal d\'un pare-feu ?',
    options: [
      'Filtrer le trafic réseau',
      'Augmenter la vitesse Internet',
      'Sauvegarder les données',
      'Tester les performances du CPU',
    ],
    correctIndex: 0,
    correctBool: null,
    correctText: null,
    explanation:
        'Un pare-feu filtre le trafic entrant et sortant selon des règles de sécurité.',
    difficulty: 'easy',
    type: QuestionType.mcq,
  ),

  // Vrai / Faux – réseaux
  Question(
    id: 'net_q1',
    categoryId: 'reseaux',
    question: 'Le protocole TCP garantit la livraison des paquets.',
    options: ['Vrai', 'Faux'],
    correctIndex: null,
    correctBool: true,
    correctText: null,
    explanation:
        'TCP est un protocole orienté connexion qui garantit la livraison ou signale une erreur.',
    difficulty: 'easy',
    type: QuestionType.trueFalse,
  ),

  // Réponse courte – AWS
  Question(
    id: 'aws_q1',
    categoryId: 'aws',
    question:
        'Quel service AWS est principalement utilisé pour stocker des objets (fichiers) ?',
    options: const [],
    correctIndex: null,
    correctBool: null,
    correctText: 'S3',
    explanation:
        'Amazon S3 (Simple Storage Service) est utilisé pour le stockage d’objets.',
    difficulty: 'easy',
    type: QuestionType.short,
  ),

  // Question avec image – technologie (exemple d’URL)
  Question(
    id: 'tech_q1',
    categoryId: 'tech',
    question: 'Quel logo correspond à ce système d’exploitation ?',
    options: [
      'Windows',
      'Linux',
      'macOS',
      'Android',
    ],
    correctIndex: 1,
    correctBool: null,
    correctText: null,
    explanation: 'Le pingouin Tux est le logo de Linux.',
    difficulty: 'easy',
    type: QuestionType.imageMcq,
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/3/35/Tux.svg', // juste un exemple
  ),
];

Future<void> seedQuestions() async {
  for (final q in sampleQuestions) {
    await _db
        .collection('categories')
        .doc(q.categoryId)
        .collection('questions')
        .doc(q.id)
        .set(q.toFirestore());
  }
}

/// 3. Fonction globale à appeler UNE FOIS
Future<void> seedAll() async {
  await seedCategories();
  await seedQuestions();
}
