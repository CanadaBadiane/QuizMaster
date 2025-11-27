import '../models/category.dart';
import '../models/question.dart';

class QuestionRepository {
  const QuestionRepository();

  List<Category> getCategories() {
    return const [
      Category(id: 'cyber', name: 'Cybersécurité'),
      Category(id: 'reseau', name: 'Réseaux'),
      Category(id: 'aws', name: 'AWS / Cloud'),
    ];
  }

  List<Question> getQuestionsByCategory(String categoryId) {
    return _allQuestions
        .where((q) => q.categoryId == categoryId)
        .toList();
  }

  // TODO: complète pour avoir au moins 20 questions
  static const List<Question> _allQuestions = [
    Question(
      id: 'q1',
      categoryId: 'cyber',
      text: 'Quel protocole est utilisé pour sécuriser HTTP ?',
      options: ['SSL', 'TLS', 'FTP', 'SSH'],
      correctIndex: 1,
    ),
    Question(
      id: 'q2',
      categoryId: 'cyber',
      text: 'Quel est le but principal du chiffrement ?',
      options: [
        'Accélérer le réseau',
        'Réduire la taille des données',
        'Assurer la confidentialité',
        'Bloquer le trafic'
      ],
      correctIndex: 2,
    ),
    Question(
      id: 'q3',
      categoryId: 'reseau',
      text: 'Quel protocole gère l’acheminement des paquets ?',
      options: ['TCP', 'UDP', 'IP', 'HTTP'],
      correctIndex: 2,
    ),
    Question(
      id: 'q4',
      categoryId: 'reseau',
      text: 'Quel appareil sépare les réseaux en sous-réseaux ?',
      options: ['Switch', 'Routeur', 'Hub', 'AP Wi-Fi'],
      correctIndex: 1,
    ),
    Question(
      id: 'q5',
      categoryId: 'aws',
      text: 'Quel service AWS sert à stocker des objets ?',
      options: ['EC2', 'S3', 'RDS', 'VPC'],
      correctIndex: 1,
    ),
    Question(
      id: 'q6',
      categoryId: 'aws',
      text: 'Quel service est un serveur de base de données managé ?',
      options: ['Lambda', 'S3', 'RDS', 'CloudFront'],
      correctIndex: 2,
    ),
    // Ajoute d'autres questions ici...
  ];
}
