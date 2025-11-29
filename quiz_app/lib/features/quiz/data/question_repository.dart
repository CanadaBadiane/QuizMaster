import '../models/category.dart';
import '../models/question.dart';

/// Repository responsable de fournir les catégories et les questions du quiz.
class QuestionRepository {
  const QuestionRepository();

  // ---------------------------------------------------------------------------
  // CATEGORIES
  // ---------------------------------------------------------------------------

  List<Category> getCategories() {
    return const [
      Category(id: 'culture', name: 'Culture générale'),
      Category(id: 'reseau', name: 'Réseaux'),
      Category(id: 'sport', name: 'Sport'),
      Category(id: 'sciences', name: 'Sciences'),
      Category(id: 'informatique', name: 'developpement de logiciel'),
      Category(id: 'geo', name: 'Géographie'),
      Category(id: 'aws', name: 'AWS / Cloud'),
      
    ];
  }

  // ---------------------------------------------------------------------------
  // QUESTIONS
  // ---------------------------------------------------------------------------

  List<Question> getQuestionsByCategory(String categoryId) {
    return _allQuestions.where((q) => q.categoryId == categoryId).toList();
  }

  /// Banque de questions :
  /// - 20 vraies questions pour "Culture générale"
  /// - 20 questions générées automatiquement pour chaque autre catégorie
  static final List<Question> _allQuestions = [
    // =========================================================================
    // CATEGORIE : CULTURE GENERALE (20 questions réelles)
    // =========================================================================
    Question(
      id: 'culture_q1',
      categoryId: 'culture',
      text: 'Combien de continents compte-t-on généralement sur Terre ?',
      options: ['5', '6', '7', '8'],
      correctIndex: 2, // 7
    ),
    Question(
      id: 'culture_q2',
      categoryId: 'culture',
      text: 'Quelle est la capitale de l’Italie ?',
      options: ['Milan', 'Rome', 'Naples', 'Florence'],
      correctIndex: 1,
    ),
    Question(
      id: 'culture_q3',
      categoryId: 'culture',
      text: 'Qui a peint la Joconde (Mona Lisa) ?',
      options: [
        'Pablo Picasso',
        'Claude Monet',
        'Vincent van Gogh',
        'Léonard de Vinci',
      ],
      correctIndex: 3,
    ),
    Question(
      id: 'culture_q4',
      categoryId: 'culture',
      text: 'Dans quel pays se trouve la pyramide de Khéops ?',
      options: ['Mexique', 'Égypte', 'Chine', 'Grèce'],
      correctIndex: 1,
    ),
    Question(
      id: 'culture_q5',
      categoryId: 'culture',
      text: 'Quel est le plus grand océan du monde ?',
      options: [
        'Océan Atlantique',
        'Océan Pacifique',
        'Océan Indien',
        'Océan Arctique',
      ],
      correctIndex: 1,
    ),
    Question(
      id: 'culture_q6',
      categoryId: 'culture',
      text: 'Quel est l’organe principal du système nerveux humain ?',
      options: ['Le cœur', 'Le cerveau', 'Le foie', 'Les poumons'],
      correctIndex: 1,
    ),
    Question(
      id: 'culture_q7',
      categoryId: 'culture',
      text: 'Combien de minutes y a-t-il dans une heure ?',
      options: ['30', '45', '60', '90'],
      correctIndex: 2,
    ),
    Question(
      id: 'culture_q8',
      categoryId: 'culture',
      text: 'Quel est le symbole chimique de l’eau ?',
      options: ['O2', 'CO2', 'H2O', 'HO2'],
      correctIndex: 2,
    ),
    Question(
      id: 'culture_q9',
      categoryId: 'culture',
      text: 'Quelle langue est la plus parlée dans le monde (en natifs) ?',
      options: ['Anglais', 'Espagnol', 'Mandarin (chinois)', 'Hindi'],
      correctIndex: 2,
    ),
    Question(
      id: 'culture_q10',
      categoryId: 'culture',
      text:
          'Quel est le plus long fleuve du monde selon la plupart des sources ?',
      options: ['Nil', 'Amazone', 'Yangzi Jiang', 'Mississippi'],
      correctIndex: 0,
    ),
    Question(
      id: 'culture_q11',
      categoryId: 'culture',
      text: 'Quel pays est surnommé “le pays du Soleil-Levant” ?',
      options: ['Chine', 'Corée du Sud', 'Japon', 'Thaïlande'],
      correctIndex: 2,
    ),
    Question(
      id: 'culture_q12',
      categoryId: 'culture',
      text: 'En quelle unité mesure-t-on la fréquence (ex: du son) ?',
      options: ['Hertz (Hz)', 'Volt (V)', 'Watt (W)', 'Ohm (Ω)'],
      correctIndex: 0,
    ),
    Question(
      id: 'culture_q13',
      categoryId: 'culture',
      text: 'Quel est le plus grand désert chaud du monde ?',
      options: ['Gobi', 'Kalahari', 'Sahara', 'Atacama'],
      correctIndex: 2,
    ),
    Question(
      id: 'culture_q14',
      categoryId: 'culture',
      text: 'Quel mathématicien a donné son nom au théorème a² + b² = c² ?',
      options: ['Euclide', 'Pythagore', 'Thalès', 'Newton'],
      correctIndex: 1,
    ),
    Question(
      id: 'culture_q15',
      categoryId: 'culture',
      text: 'Dans quel domaine Elon Musk est-il principalement connu ?',
      options: [
        'Cinéma',
        'Technologie et entrepreneuriat',
        'Peinture',
        'Biologie',
      ],
      correctIndex: 1,
    ),
    Question(
      id: 'culture_q16',
      categoryId: 'culture',
      text: 'Quel pays a remporté la Coupe du Monde de football 2018 ?',
      options: ['Brésil', 'Allemagne', 'France', 'Argentine'],
      correctIndex: 2,
    ),
    Question(
      id: 'culture_q17',
      categoryId: 'culture',
      text: 'Combien de jours compte une année bissextile ?',
      options: ['365', '366', '364', '360'],
      correctIndex: 1,
    ),
    Question(
      id: 'culture_q18',
      categoryId: 'culture',
      text: 'Dans quel pays se trouve la Tour Eiffel ?',
      options: ['Italie', 'Belgique', 'France', 'Suisse'],
      correctIndex: 2,
    ),
    Question(
      id: 'culture_q19',
      categoryId: 'culture',
      text: 'Quel instrument possède généralement 88 touches ?',
      options: ['Guitare', 'Piano', 'Violon', 'Flûte'],
      correctIndex: 1,
    ),
    Question(
      id: 'culture_q20',
      categoryId: 'culture',
      text: 'Quel est le métal principal des canettes de soda ?',
      options: ['Cuivre', 'Fer', 'Aluminium', 'Zinc'],
      correctIndex: 2,
    ),
    // =========================================================================
    // AUTRES CATEGORIES : AWS
    // =========================================================================
    // =================== CATEGORIE : AWS / CLOUD (20 questions) ===================

Question(
  id: 'aws_q1',
  categoryId: 'aws',
  text: 'Quel service AWS permet de lancer des serveurs virtuels (machines EC2) ?',
  options: ['S3', 'CloudFront', 'EC2', 'RDS'],
  correctIndex: 2,
),
Question(
  id: 'aws_q2',
  categoryId: 'aws',
  text: 'Quel service AWS est utilisé pour stocker des fichiers (images, vidéos, backups) ?',
  options: ['S3', 'Lambda', 'IAM', 'SNS'],
  correctIndex: 1,
),
Question(
  id: 'aws_q3',
  categoryId: 'aws',
  text: 'Quel service AWS gère l’authentification, les permissions et les rôles ?',
  options: ['S3', 'IAM', 'EC2', 'CloudWatch'],
  correctIndex: 1,
),
Question(
  id: 'aws_q4',
  categoryId: 'aws',
  text: 'Quel service AWS permet d’exécuter du code sans gérer de serveur ?',
  options: ['EC2', 'Lambda', 'Elastic Beanstalk', 'Route 53'],
  correctIndex: 1,
),
Question(
  id: 'aws_q5',
  categoryId: 'aws',
  text: 'Quel service AWS permet de gérer un réseau privé virtuel (VPC) ?',
  options: ['EBS', 'IAM', 'VPC', 'SQS'],
  correctIndex: 2,
),
Question(
  id: 'aws_q6',
  categoryId: 'aws',
  text: 'Quel service AWS est utilisé pour déployer une base de données relationnelle ?',
  options: ['S3', 'RDS', 'DynamoDB', 'ElastiCache'],
  correctIndex: 1,
),
Question(
  id: 'aws_q7',
  categoryId: 'aws',
  text: 'Quel service AWS distribue du contenu mondialement via un CDN ?',
  options: ['CloudWatch', 'Route 53', 'CloudFront', 'Inspector'],
  correctIndex: 2,
),
Question(
  id: 'aws_q8',
  categoryId: 'aws',
  text: 'Que signifie “IAM Role” dans AWS ?',
  options: [
    'Un utilisateur AWS',
    'Un identifiant réseau',
    'Un ensemble d’autorisations attachées à une entité',
    'Un service de stockage'
  ],
  correctIndex: 2,
),
Question(
  id: 'aws_q9',
  categoryId: 'aws',
  text: 'Quel service AWS surveille les logs, métriques et alarmes ?',
  options: ['CloudTrail', 'CloudFront', 'CloudWatch', 'Inspector'],
  correctIndex: 2,
),
Question(
  id: 'aws_q10',
  categoryId: 'aws',
  text: 'Quel service gère les noms de domaine et le DNS dans AWS ?',
  options: ['EC2', 'Route 53', 'SQS', 'Glue'],
  correctIndex: 1,
),
Question(
  id: 'aws_q11',
  categoryId: 'aws',
  text: 'Quel outil permet d’automatiser la création d’infrastructures via des templates ?',
  options: ['CloudWatch', 'CloudFormation', 'Athena', 'SNS'],
  correctIndex: 1,
),
Question(
  id: 'aws_q12',
  categoryId: 'aws',
  text: 'Quel service AWS est un stockage de type “clé-valeur” NoSQL ?',
  options: ['Aurora', 'RDS', 'DynamoDB', 'Neptune'],
  correctIndex: 2,
),
Question(
  id: 'aws_q13',
  categoryId: 'aws',
  text: 'Quel service AWS permet d’envoyer des notifications push par e-mail ou SMS ?',
  options: ['SES', 'SNS', 'SQS', 'Kinesis'],
  correctIndex: 1,
),
Question(
  id: 'aws_q14',
  categoryId: 'aws',
  text: 'Quel service AWS met en file d’attente des messages pour des systèmes distribués ?',
  options: ['SNS', 'SQS', 'SES', 'CloudTrail'],
  correctIndex: 1,
),
Question(
  id: 'aws_q15',
  categoryId: 'aws',
  text: 'Quel service AWS permet d’auditer les actions effectuées dans un compte AWS ?',
  options: ['CloudTrail', 'CloudWatch', 'Inspector', 'Macie'],
  correctIndex: 0,
),
Question(
  id: 'aws_q16',
  categoryId: 'aws',
  text: 'Quel service AWS fournit un stockage BLOCK pour les instances EC2 ?',
  options: ['EFS', 'EBS', 'S3', 'FSx'],
  correctIndex: 1,
),
Question(
  id: 'aws_q17',
  categoryId: 'aws',
  text: 'Quel service AWS analyse les coûts et prévoit les dépenses ?',
  options: ['Cost Explorer', 'CloudWatch', 'Budgets', 'Inspector'],
  correctIndex: 0,
),
Question(
  id: 'aws_q18',
  categoryId: 'aws',
  text: 'Quel service AWS permet de déployer facilement des applications web sans gérer l’infrastructure ?',
  options: ['Lambda', 'Elastic Beanstalk', 'EC2', 'Amplify'],
  correctIndex: 1,
),
Question(
  id: 'aws_q19',
  categoryId: 'aws',
  text: 'Quel service AWS offre un stockage de fichiers partagé compatible NFS ?',
  options: ['EBS', 'EFS', 'S3', 'CloudFront'],
  correctIndex: 1,
),
Question(
  id: 'aws_q20',
  categoryId: 'aws',
  text: 'Quel service AWS permet de créer des buckets publics ou privés avec chiffrement KMS ?',
  options: ['EBS', 'Lambda', 'S3', 'IAM'],
  correctIndex: 2,
),


    // =================== CATEGORIE : SPORT (20 questions) ===================
    Question(
      id: 'sport_q1',
      categoryId: 'sport',
      text: 'Dans quel sport utilise-t-on une raquette et un volant ?',
      options: ['Tennis', 'Badminton', 'Squash', 'Ping-pong'],
      correctIndex: 1,
    ),
    Question(
      id: 'sport_q2',
      categoryId: 'sport',
      text:
          'Combien de joueurs par équipe sur le terrain au football (soccer) ?',
      options: ['9', '10', '11', '12'],
      correctIndex: 2,
    ),
    Question(
      id: 'sport_q3',
      categoryId: 'sport',
      text: 'Quel pays a remporté la Coupe du Monde de football 2022 ?',
      options: ['Brésil', 'France', 'Argentine', 'Allemagne'],
      correctIndex: 2,
    ),
    Question(
      id: 'sport_q4',
      categoryId: 'sport',
      text:
          'Dans quel sport parle-t-on de “trois points” pour un tir lointain ?',
      options: ['Football', 'Rugby', 'Basket-ball', 'Handball'],
      correctIndex: 2,
    ),
    Question(
      id: 'sport_q5',
      categoryId: 'sport',
      text: 'Quel est le sport principal des Jeux Olympiques d’hiver ?',
      options: ['Natation', 'Ski', 'Athlétisme', 'Cyclisme'],
      correctIndex: 1,
    ),
    Question(
      id: 'sport_q6',
      categoryId: 'sport',
      text:
          'Combien de sets faut-il généralement gagner pour remporter un match en Grand Chelem (simple hommes) au tennis ?',
      options: ['1', '2', '3', '4'],
      correctIndex: 2, // 3 sets gagnants (sur 5)
    ),
    Question(
      id: 'sport_q7',
      categoryId: 'sport',
      text: 'Quel joueur de football est souvent surnommé "CR7" ?',
      options: [
        'Lionel Messi',
        'Cristiano Ronaldo',
        'Neymar Jr',
        'Kylian Mbappé',
      ],
      correctIndex: 1,
    ),
    Question(
      id: 'sport_q8',
      categoryId: 'sport',
      text:
          'Dans quelle discipline utilise-t-on une barre, des poids et on fait du développé couché ?',
      options: ['Haltérophilie', 'CrossFit', 'Musculation', 'Gymnastique'],
      correctIndex: 2,
    ),
    Question(
      id: 'sport_q9',
      categoryId: 'sport',
      text: 'Quel pays est l’origine du sport appelé “sumo” ?',
      options: ['Chine', 'Corée du Sud', 'Japon', 'Thaïlande'],
      correctIndex: 2,
    ),
    Question(
      id: 'sport_q10',
      categoryId: 'sport',
      text:
          'Dans quel sport trouve-t-on les Grands Prix et les écuries comme Ferrari ou Mercedes ?',
      options: ['Rallye', 'MotoGP', 'Formule 1', 'Nascar'],
      correctIndex: 2,
    ),
    Question(
      id: 'sport_q11',
      categoryId: 'sport',
      text: 'Quel sport se pratique dans un ring avec des gants rembourrés ?',
      options: ['Boxe', 'Judo', 'Lutte', 'Karaté'],
      correctIndex: 0,
    ),
    Question(
      id: 'sport_q12',
      categoryId: 'sport',
      text: 'Combien de points vaut un but en football (soccer) ?',
      options: ['1 point', '2 points', '3 points', '6 points'],
      correctIndex: 0,
    ),
    Question(
      id: 'sport_q13',
      categoryId: 'sport',
      text:
          'Quel pays est connu pour son équipe de rugby appelée les "All Blacks" ?',
      options: [
        'Australie',
        'Angleterre',
        'Afrique du Sud',
        'Nouvelle-Zélande',
      ],
      correctIndex: 3,
    ),
    Question(
      id: 'sport_q14',
      categoryId: 'sport',
      text: 'Dans quel sport utilise-t-on un “puck” sur la glace ?',
      options: [
        'Patinage artistique',
        'Hockey sur glace',
        'Curling',
        'Ski alpin',
      ],
      correctIndex: 1,
    ),
    Question(
      id: 'sport_q15',
      categoryId: 'sport',
      text:
          'Quel joueur de basket est souvent associé au numéro 23 et aux Chicago Bulls ?',
      options: [
        'Kobe Bryant',
        'Michael Jordan',
        'LeBron James',
        'Magic Johnson',
      ],
      correctIndex: 1,
    ),
    Question(
      id: 'sport_q16',
      categoryId: 'sport',
      text:
          'Combien de tours de piste fait-on pour courir 400 mètres sur une piste standard (400 m) ?',
      options: ['Un quart de tour', 'Un demi-tour', 'Un tour', 'Deux tours'],
      correctIndex: 2,
    ),
    Question(
      id: 'sport_q17',
      categoryId: 'sport',
      text:
          'Quel sport mêle natation, cyclisme et course à pied dans une même épreuve ?',
      options: ['Pentathlon', 'Decathlon', 'Triathlon', 'CrossFit Games'],
      correctIndex: 2,
    ),
    Question(
      id: 'sport_q18',
      categoryId: 'sport',
      text: 'Dans quel pays sont nés les Jeux Olympiques antiques ?',
      options: ['Italie', 'Grèce', 'Égypte', 'Turquie'],
      correctIndex: 1,
    ),
    Question(
      id: 'sport_q19',
      categoryId: 'sport',
      text:
          'Quel est le nom du championnat de football le plus suivi en Angleterre ?',
      options: ['La Liga', 'Serie A', 'Premier League', 'Bundesliga'],
      correctIndex: 2,
    ),
    Question(
      id: 'sport_q20',
      categoryId: 'sport',
      text:
          'Quel sport se pratique sur un tatami avec des projections et des clés ?',
      options: ['Judo', 'Boxe', 'Escrime', 'Aviron'],
      correctIndex: 0,
    ),

    // =================== CATEGORIE : GEOGRAPHIE (20 questions) ===================
    Question(
      id: 'geo_q1',
      categoryId: 'geo',
      text: 'Quel est le plus grand pays du monde en superficie ?',
      options: ['Chine', 'États-Unis', 'Canada', 'Russie'],
      correctIndex: 3,
    ),
    Question(
      id: 'geo_q2',
      categoryId: 'geo',
      text:
          'Quel est le plus long fleuve du monde selon la majorité des sources ?',
      options: ['Amazone', 'Nil', 'Yangzi Jiang', 'Mississippi'],
      correctIndex: 1,
    ),
    Question(
      id: 'geo_q3',
      categoryId: 'geo',
      text: 'Quel est le plus grand désert chaud du monde ?',
      options: ['Gobi', 'Sahara', 'Atacama', 'Kalahari'],
      correctIndex: 1,
    ),
    Question(
      id: 'geo_q4',
      categoryId: 'geo',
      text: 'Dans quel pays se trouve le Mont Everest ?',
      options: ['Inde', 'Bhoutan', 'Népal', 'Chine'],
      correctIndex: 2,
    ),
    Question(
      id: 'geo_q5',
      categoryId: 'geo',
      text: 'Quel océan est le plus vaste du monde ?',
      options: [
        'Océan Atlantique',
        'Océan Indien',
        'Océan Pacifique',
        'Océan Arctique',
      ],
      correctIndex: 2,
    ),
    Question(
      id: 'geo_q6',
      categoryId: 'geo',
      text: 'Quelle est la capitale de l’Australie ?',
      options: ['Sydney', 'Melbourne', 'Canberra', 'Perth'],
      correctIndex: 2,
    ),
    Question(
      id: 'geo_q7',
      categoryId: 'geo',
      text: 'Quel pays possède le plus grand nombre de lacs au monde ?',
      options: ['Finlande', 'États-Unis', 'Inde', 'Canada'],
      correctIndex: 3,
    ),
    Question(
      id: 'geo_q8',
      categoryId: 'geo',
      text: 'Quel continent est également un pays ?',
      options: ['Asie', 'Afrique', 'Australie', 'Europe'],
      correctIndex: 2,
    ),
    Question(
      id: 'geo_q9',
      categoryId: 'geo',
      text: 'Quel est le plus grand archipel du monde ?',
      options: ['Philippines', 'Indonésie', 'Japon', 'Maldives'],
      correctIndex: 1,
    ),
    Question(
      id: 'geo_q10',
      categoryId: 'geo',
      text:
          'Quel pays est traversé par le plus grand nombre de fuseaux horaires ?',
      options: ['États-Unis', 'Chine', 'Russie', 'Australie'],
      correctIndex: 2,
    ),
    Question(
      id: 'geo_q11',
      categoryId: 'geo',
      text: 'Quelle mer sépare l’Europe et l’Afrique ?',
      options: ['Mer Rouge', 'Mer Noire', 'Mer Adriatique', 'Mer Méditerranée'],
      correctIndex: 3,
    ),
    Question(
      id: 'geo_q12',
      categoryId: 'geo',
      text: 'Quel pays a la plus grande population au monde ?',
      options: ['États-Unis', 'Inde', 'Chine', 'Brésil'],
      correctIndex: 1, // Inde depuis 2023
    ),
    Question(
      id: 'geo_q13',
      categoryId: 'geo',
      text: 'Quel est le plus grand pays d’Afrique ?',
      options: ['Nigeria', 'Égypte', 'Algérie', 'Afrique du Sud'],
      correctIndex: 2,
    ),
    Question(
      id: 'geo_q14',
      categoryId: 'geo',
      text: 'Quelle ville est surnommée "la ville éternelle" ?',
      options: ['Athènes', 'Rome', 'Istanbul', 'Jérusalem'],
      correctIndex: 1,
    ),
    Question(
      id: 'geo_q15',
      categoryId: 'geo',
      text:
          'Quelle chaîne de montagnes traverse la France, l’Italie et la Suisse ?',
      options: ['Himalaya', 'Alpes', 'Pyrénées', 'Caucase'],
      correctIndex: 1,
    ),
    Question(
      id: 'geo_q16',
      categoryId: 'geo',
      text: 'Quel pays possède la plus grande forêt tropicale au monde ?',
      options: ['Indonésie', 'Brésil', 'Congo', 'Australie'],
      correctIndex: 1,
    ),
    Question(
      id: 'geo_q17',
      categoryId: 'geo',
      text: 'Quel pays est le plus petit du monde en superficie ?',
      options: ['Luxembourg', 'Monaco', 'Vatican', 'Malte'],
      correctIndex: 2,
    ),
    Question(
      id: 'geo_q18',
      categoryId: 'geo',
      text: 'Quel pays a Paris comme capitale ?',
      options: ['Italie', 'Espagne', 'France', 'Belgique'],
      correctIndex: 2,
    ),
    Question(
      id: 'geo_q19',
      categoryId: 'geo',
      text: 'Quel est le plus long pays au monde du nord au sud ?',
      options: ['Argentine', 'Canada', 'Chili', 'Russie'],
      correctIndex: 2,
    ),
    Question(
      id: 'geo_q20',
      categoryId: 'geo',
      text: 'Quelle mer trouve-t-on entre l’Arabie Saoudite et l’Afrique ?',
      options: ['Mer Noire', 'Mer Rouge', 'Mer Caspienne', 'Mer des Caraïbes'],
      correctIndex: 1,
    ),

    // =================== CATEGORIE : RESEAUX (20 questions) ===================
    Question(
      id: 'reseau_q1',
      categoryId: 'reseau',
      text:
          'Quel protocole est utilisé pour traduire un nom de domaine en adresse IP ?',
      options: ['FTP', 'DNS', 'DHCP', 'ARP'],
      correctIndex: 1,
    ),
    Question(
      id: 'reseau_q2',
      categoryId: 'reseau',
      text: 'Combien de couches possède le modèle OSI ?',
      options: ['3', '5', '7', '9'],
      correctIndex: 2,
    ),
    Question(
      id: 'reseau_q3',
      categoryId: 'reseau',
      text: 'Quel protocole permet d’obtenir automatiquement une adresse IP ?',
      options: ['DNS', 'DHCP', 'SMTP', 'SSH'],
      correctIndex: 1,
    ),
    Question(
      id: 'reseau_q4',
      categoryId: 'reseau',
      text: 'Quel est le rôle du protocole TCP ?',
      options: [
        'Transfert non fiable',
        'Transfert fiable et connecté',
        'Transfert d’e-mails',
        'Réservation d’adresses IP',
      ],
      correctIndex: 1,
    ),
    Question(
      id: 'reseau_q5',
      categoryId: 'reseau',
      text: 'Quelle adresse IPv4 est privée ?',
      options: ['8.8.8.8', '172.16.0.1', '1.1.1.1', '54.22.10.4'],
      correctIndex: 1,
    ),
    Question(
      id: 'reseau_q6',
      categoryId: 'reseau',
      text: 'Quel protocole chiffré remplace Telnet ?',
      options: ['HTTPS', 'SSH', 'SFTP', 'RDP'],
      correctIndex: 1,
    ),
    Question(
      id: 'reseau_q7',
      categoryId: 'reseau',
      text: 'Quel port utilise HTTPS ?',
      options: ['20', '22', '80', '443'],
      correctIndex: 3,
    ),
    Question(
      id: 'reseau_q8',
      categoryId: 'reseau',
      text: 'Que signifie l’acronyme LAN ?',
      options: [
        'Local Area Network',
        'Large Access Node',
        'Long Area Network',
        'Local Application Network',
      ],
      correctIndex: 0,
    ),
    Question(
      id: 'reseau_q9',
      categoryId: 'reseau',
      text: 'Quel outil permet de tester la connectivité avec un hôte ?',
      options: ['ping', 'curl', 'ssh', 'route'],
      correctIndex: 0,
    ),
    Question(
      id: 'reseau_q10',
      categoryId: 'reseau',
      text: 'Quel protocole est utilisé pour envoyer des e-mails ?',
      options: ['SMTP', 'FTP', 'IMAP', 'HTTP'],
      correctIndex: 0,
    ),
    Question(
      id: 'reseau_q11',
      categoryId: 'reseau',
      text: 'Dans quelle couche OSI se situe le protocole IP ?',
      options: ['Application', 'Transport', 'Réseau', 'Liaison de données'],
      correctIndex: 2,
    ),
    Question(
      id: 'reseau_q12',
      categoryId: 'reseau',
      text: 'Quel protocole permet de sécuriser HTTP ?',
      options: ['SSL/TLS', 'DNS', 'DHCP', 'POP3'],
      correctIndex: 0,
    ),
    Question(
      id: 'reseau_q13',
      categoryId: 'reseau',
      text: 'Quel est le rôle du protocole ARP ?',
      options: [
        'Trouver l’adresse MAC à partir de l’IP',
        'Attribuer des adresses IP',
        'Résoudre les noms de domaine',
        'Transférer des fichiers',
      ],
      correctIndex: 0,
    ),
    Question(
      id: 'reseau_q14',
      categoryId: 'reseau',
      text: 'Quelle commande affiche la table de routage sur Windows ?',
      options: ['ipconfig', 'netstat -r', 'nslookup', 'route print'],
      correctIndex: 3,
    ),
    Question(
      id: 'reseau_q15',
      categoryId: 'reseau',
      text: 'Quel protocole est utilisé par le Web (non sécurisé) ?',
      options: ['HTTPS', 'SSH', 'HTTP', 'FTP'],
      correctIndex: 2,
    ),
    Question(
      id: 'reseau_q16',
      categoryId: 'reseau',
      text: 'Que retourne la commande "traceroute" (ou tracert) ?',
      options: [
        'La vitesse du réseau',
        'Les routeurs traversés jusqu’à une destination',
        'Le nom du propriétaire du domaine',
        'La liste des ports ouverts',
      ],
      correctIndex: 1,
    ),
    Question(
      id: 'reseau_q17',
      categoryId: 'reseau',
      text: 'Quelle adresse IPv6 est l’équivalent du localhost 127.0.0.1 ?',
      options: ['::1', '::0', 'ffff::1', '2001::1'],
      correctIndex: 0,
    ),
    Question(
      id: 'reseau_q18',
      categoryId: 'reseau',
      text:
          'Quelle topologie de réseau ressemble à une roue avec un point central ?',
      options: ['Bus', 'Anneau', 'Étoile', 'Maille'],
      correctIndex: 2,
    ),
    Question(
      id: 'reseau_q19',
      categoryId: 'reseau',
      text: 'Quelle commande Linux permet d’afficher l’IP d’une machine ?',
      options: ['ls', 'ifconfig/ip a', 'ssh', 'pwd'],
      correctIndex: 1,
    ),
    Question(
      id: 'reseau_q20',
      categoryId: 'reseau',
      text:
          'Quel protocole est utilisé pour télécharger des fichiers de manière non sécurisée ?',
      options: ['HTTP', 'FTP', 'IMAP', 'SMTP'],
      correctIndex: 1,
    ),

    // =========== CATEGORIE : DEVELOPPEMENT DE LOGICIEL (20 questions) ===========
    Question(
      id: 'informatique_q1',
      categoryId: 'informatique',
      text: 'Que signifie l’acronyme "API" ?',
      options: [
        'Application Programming Interface',
        'Advanced Program Instruction',
        'Automatic Process Integration',
        'Applied Protocol Interface',
      ],
      correctIndex: 0,
    ),
    Question(
      id: 'informatique_q2',
      categoryId: 'informatique',
      text: 'Quel est le principal rôle d’un algorithme ?',
      options: [
        'Stocker des données',
        'Décrire une suite d’instructions',
        'Dessiner des interfaces',
        'Compiler du code',
      ],
      correctIndex: 1,
    ),
    Question(
      id: 'informatique_q3',
      categoryId: 'informatique',
      text:
          'Dans la programmation orientée objet, que représente une "classe" ?',
      options: [
        'Une variable globale',
        'Un plan ou modèle pour créer des objets',
        'Une fonction spéciale',
        'Un fichier exécutable',
      ],
      correctIndex: 1,
    ),
    Question(
      id: 'informatique_q4',
      categoryId: 'informatique',
      text: 'Que fait une fonction "return" dans un programme ?',
      options: [
        'Arrête le programme',
        'Renvoie une valeur',
        'Efface les variables',
        'Compile le code',
      ],
      correctIndex: 1,
    ),
    Question(
      id: 'informatique_q5',
      categoryId: 'informatique',
      text:
          'Quel langage est principalement utilisé pour développer des applications Flutter ?',
      options: ['Dart', 'Java', 'Python', 'Kotlin'],
      correctIndex: 0,
    ),
    Question(
      id: 'informatique_q6',
      categoryId: 'informatique',
      text: 'Que signifie "HTML" ?',
      options: [
        'HyperText Markup Language',
        'HighText Machine Language',
        'Hyperlink Markdown Language',
        'High Transfer Modulation Logic',
      ],
      correctIndex: 0,
    ),
    Question(
      id: 'informatique_q7',
      categoryId: 'informatique',
      text: 'Quel est le rôle du "Git" dans le développement logiciel ?',
      options: [
        'Créer des interfaces graphiques',
        'Gérer le versionnement du code',
        'Compiler les fichiers',
        'Tester les applications',
      ],
      correctIndex: 1,
    ),
    Question(
      id: 'informatique_q8',
      categoryId: 'informatique',
      text:
          'Quel protocole est principalement utilisé pour communiquer avec des APIs REST ?',
      options: ['FTP', 'SMTP', 'HTTP', 'SSH'],
      correctIndex: 2,
    ),
    Question(
      id: 'informatique_q9',
      categoryId: 'informatique',
      text: 'Quelle structure de données fonctionne selon le principe FIFO ?',
      options: ['Pile (Stack)', 'File (Queue)', 'Arbre', 'Graphe'],
      correctIndex: 1,
    ),
    Question(
      id: 'informatique_q10',
      categoryId: 'informatique',
      text:
          'Quelle est la complexité temporelle moyenne d’une recherche dans un tableau trié avec recherche binaire ?',
      options: ['O(n)', 'O(log n)', 'O(1)', 'O(n²)'],
      correctIndex: 1,
    ),
    Question(
      id: 'informatique_q11',
      categoryId: 'informatique',
      text:
          'Quel design pattern sépare l’UI de la logique métier dans Flutter ?',
      options: ['MVC', 'MVVM', 'Singleton', 'Adapter'],
      correctIndex: 1,
    ),
    Question(
      id: 'informatique_q12',
      categoryId: 'informatique',
      text: 'Quels sont les trois types d’opérations dans un CRUD ?',
      options: [
        'Create, Read, Update, Delete',
        'Check, Run, Upgrade, Download',
        'Compute, Render, Upload, Deploy',
        'Copy, Replace, Undo, Debug',
      ],
      correctIndex: 0,
    ),
    Question(
      id: 'informatique_q13',
      categoryId: 'informatique',
      text: 'Dans une base de données SQL, que représente une "clé primaire" ?',
      options: [
        'Une donnée secrète',
        'Un identifiant unique d’une ligne',
        'Un fichier de configuration',
        'Un index facultatif',
      ],
      correctIndex: 1,
    ),
    Question(
      id: 'informatique_q14',
      categoryId: 'informatique',
      text:
          'Quel langage est principalement utilisé pour écrire des scripts côté serveur avec Node.js ?',
      options: ['Python', 'JavaScript', 'Go', 'Ruby'],
      correctIndex: 1,
    ),
    Question(
      id: 'informatique_q15',
      categoryId: 'informatique',
      text:
          'Quel outil permet de tester des requêtes API comme GET/POST facilement ?',
      options: ['Docker', 'Postman', 'Excel', 'GIMP'],
      correctIndex: 1,
    ),
    Question(
      id: 'informatique_q16',
      categoryId: 'informatique',
      text:
          'Quelle est la différence principale entre une liste et un tableau (array) ?',
      options: [
        'Une liste est dynamique',
        'Un tableau est toujours vide',
        'Un tableau peut contenir uniquement des chiffres',
        'Une liste est stockée sur le disque',
      ],
      correctIndex: 0,
    ),
    Question(
      id: 'informatique_q17',
      categoryId: 'informatique',
      text:
          'En POO, quel concept permet à une classe d’hériter des propriétés d’une autre ?',
      options: ['Polymorphisme', 'Héritage', 'Abstraction', 'Encapsulation'],
      correctIndex: 1,
    ),
    Question(
      id: 'informatique_q18',
      categoryId: 'informatique',
      text: 'Quel outil analyse et formate automatiquement du code Dart ?',
      options: ['dartfmt', 'pip', 'flutterfix', 'npm'],
      correctIndex: 0,
    ),
    Question(
      id: 'informatique_q19',
      categoryId: 'informatique',
      text: 'Quel mot-clé permet de déclarer une fonction asynchrone en Dart ?',
      options: ['future', 'async', 'await', 'then'],
      correctIndex: 1,
    ),
    Question(
      id: 'informatique_q20',
      categoryId: 'informatique',
      text: 'Quel fichier définit les dépendances d’un projet Flutter ?',
      options: ['pubspec.yaml', 'main.dart', 'config.json', 'flutter.lock'],
      correctIndex: 0,
    ),

    // =================== CATEGORIE : SCIENCES (20 questions) ===================
    Question(
      id: 'sciences_q1',
      categoryId: 'sciences',
      text: 'Quel est le symbole chimique du dioxygène ?',
      options: ['O', 'O2', 'O3', 'CO2'],
      correctIndex: 1, // O2
    ),
    Question(
      id: 'sciences_q2',
      categoryId: 'sciences',
      text:
          'Quel est l’organe responsable du pompage du sang dans le corps humain ?',
      options: ['Le cerveau', 'Le foie', 'Le cœur', 'Les poumons'],
      correctIndex: 2, // Le cœur
    ),
    Question(
      id: 'sciences_q3',
      categoryId: 'sciences',
      text: 'Quel est l’état de l’eau à 100 °C au niveau de la mer ?',
      options: ['Solide', 'Liquide', 'Gaz (vapeur)', 'Plasma'],
      correctIndex: 2, // Gaz
    ),
    Question(
      id: 'sciences_q4',
      categoryId: 'sciences',
      text: 'Quel est le centre du système solaire ?',
      options: ['La Terre', 'La Lune', 'Le Soleil', 'Mars'],
      correctIndex: 2, // Le Soleil
    ),
    Question(
      id: 'sciences_q5',
      categoryId: 'sciences',
      text:
          'Combien de planètes compte le système solaire (depuis que Pluton n’est plus une planète) ?',
      options: ['7', '8', '9', '10'],
      correctIndex: 1, // 8
    ),
    Question(
      id: 'sciences_q6',
      categoryId: 'sciences',
      text: 'Quel est l’unité de base de la vie dans tous les êtres vivants ?',
      options: ['L’atome', 'La cellule', 'Le tissu', 'L’organe'],
      correctIndex: 1, // La cellule
    ),
    Question(
      id: 'sciences_q7',
      categoryId: 'sciences',
      text: 'Quel gaz est le plus abondant dans l’atmosphère terrestre ?',
      options: ['Oxygène', 'Dioxyde de carbone', 'Azote', 'Hélium'],
      correctIndex: 2, // Azote
    ),
    Question(
      id: 'sciences_q8',
      categoryId: 'sciences',
      text: 'Quel scientifique a proposé la théorie de la relativité ?',
      options: ['Isaac Newton', 'Albert Einstein', 'Galilée', 'Marie Curie'],
      correctIndex: 1, // Einstein
    ),
    Question(
      id: 'sciences_q9',
      categoryId: 'sciences',
      text:
          'Quelle est la vitesse de la lumière dans le vide (approximation) ?',
      options: ['3 000 km/s', '30 000 km/s', '300 000 km/s', '3 000 000 km/s'],
      correctIndex: 2, // ~300 000 km/s
    ),
    Question(
      id: 'sciences_q10',
      categoryId: 'sciences',
      text:
          'Quel est l’organe principal de la respiration chez l’être humain ?',
      options: ['Les reins', 'Les poumons', 'Le pancréas', 'La rate'],
      correctIndex: 1, // Poumons
    ),
    Question(
      id: 'sciences_q11',
      categoryId: 'sciences',
      text: 'De quel type d’onde fait partie la lumière visible ?',
      options: [
        'Ondes sonores',
        'Ondes électromagnétiques',
        'Ondes mécaniques',
        'Ondes gravitationnelles',
      ],
      correctIndex: 1, // Ondes électromagnétiques
    ),
    Question(
      id: 'sciences_q12',
      categoryId: 'sciences',
      text:
          'Quelle est l’unité de mesure de la force dans le Système International (SI) ?',
      options: ['Joule', 'Newton', 'Watt', 'Pascal'],
      correctIndex: 1, // Newton
    ),
    Question(
      id: 'sciences_q13',
      categoryId: 'sciences',
      text:
          'Quel est le principal gaz responsable de l’effet de serre anthropique ?',
      options: ['Oxygène', 'Azote', 'Dioxyde de carbone (CO2)', 'Argon'],
      correctIndex: 2, // CO2
    ),
    Question(
      id: 'sciences_q14',
      categoryId: 'sciences',
      text:
          'Comment appelle-t-on le changement d’état de l’eau solide vers l’eau liquide ?',
      options: ['Vaporisation', 'Fusion', 'Condensation', 'Sublimation'],
      correctIndex: 1, // Fusion
    ),
    Question(
      id: 'sciences_q15',
      categoryId: 'sciences',
      text: 'Quel est le plus grand organe du corps humain (en surface) ?',
      options: ['Le foie', 'Le cerveau', 'La peau', 'Les intestins'],
      correctIndex: 2, // La peau
    ),
    Question(
      id: 'sciences_q16',
      categoryId: 'sciences',
      text:
          'Quel est l’atome le plus simple, composé d’un proton et d’un électron ?',
      options: ['Hélium', 'Hydrogène', 'Carbone', 'Oxygène'],
      correctIndex: 1, // Hydrogène
    ),
    Question(
      id: 'sciences_q17',
      categoryId: 'sciences',
      text: 'Quel domaine scientifique étudie les êtres vivants ?',
      options: ['Physique', 'Chimie', 'Biologie', 'Géologie'],
      correctIndex: 2, // Biologie
    ),
    Question(
      id: 'sciences_q18',
      categoryId: 'sciences',
      text:
          'Quel phénomène explique pourquoi nous sommes attirés vers le sol ?',
      options: ['L’électricité', 'La gravité', 'Le magnétisme', 'La friction'],
      correctIndex: 1, // Gravité
    ),
    Question(
      id: 'sciences_q19',
      categoryId: 'sciences',
      text: 'Quel élément chimique a pour symbole "Fe" ?',
      options: ['Fer', 'Fluor', 'Francium', 'Phosphore'],
      correctIndex: 0, // Fer
    ),
    Question(
      id: 'sciences_q20',
      categoryId: 'sciences',
      text: 'Que mesure-t-on avec un thermomètre ?',
      options: ['La pression', 'La température', 'La vitesse', 'Le volume'],
      correctIndex: 1, // Température
    ),

    // =================== CATEGORIE : HISTOIRE (20 questions) ===================
    Question(
      id: 'histoire_q1',
      categoryId: 'histoire',
      text: 'En quelle année Christophe Colomb a-t-il découvert l’Amérique ?',
      options: ['1392', '1492', '1592', '1692'],
      correctIndex: 1,
    ),
    Question(
      id: 'histoire_q2',
      categoryId: 'histoire',
      text: 'Qui était le premier empereur de l’Empire romain ?',
      options: ['Néron', 'Jules César', 'Auguste', 'Trajan'],
      correctIndex: 2,
    ),
    Question(
      id: 'histoire_q3',
      categoryId: 'histoire',
      text: 'Quelle guerre a opposé le Nord et le Sud des États-Unis ?',
      options: [
        'Guerre du Vietnam',
        'Guerre d’Indépendance',
        'Guerre Civile Américaine',
        'Guerre du Golfe',
      ],
      correctIndex: 2,
    ),
    Question(
      id: 'histoire_q4',
      categoryId: 'histoire',
      text:
          'Quel mur est tombé en 1989, symbolisant la fin de la Guerre froide ?',
      options: [
        'Mur de Paris',
        'Mur de Chine',
        'Mur de Berlin',
        'Mur des Lamentations',
      ],
      correctIndex: 2,
    ),
    Question(
      id: 'histoire_q5',
      categoryId: 'histoire',
      text: 'Quel peuple était connu pour ses pyramides et ses pharaons ?',
      options: ['Les Grecs', 'Les Romains', 'Les Égyptiens', 'Les Perses'],
      correctIndex: 2,
    ),
    Question(
      id: 'histoire_q6',
      categoryId: 'histoire',
      text: 'Qui a été le premier homme à marcher sur la Lune ?',
      options: [
        'Buzz Aldrin',
        'Neil Armstrong',
        'Youri Gagarine',
        'Michael Collins',
      ],
      correctIndex: 1,
    ),
    Question(
      id: 'histoire_q7',
      categoryId: 'histoire',
      text: 'Quelle civilisation a inventé l’écriture cunéiforme ?',
      options: ['Égyptiens', 'Sumériens', 'Perses', 'Hittites'],
      correctIndex: 1,
    ),
    Question(
      id: 'histoire_q8',
      categoryId: 'histoire',
      text:
          'Quel leader a mené l’Inde vers l’indépendance par la non-violence ?',
      options: ['Nehru', 'Gandhi', 'Mandela', 'Jinnah'],
      correctIndex: 1,
    ),
    Question(
      id: 'histoire_q9',
      categoryId: 'histoire',
      text: 'Quel navire a coulé en 1912 lors de son voyage inaugural ?',
      options: ['Lusitania', 'Queen Mary', 'Titanic', 'Bismarck'],
      correctIndex: 2,
    ),
    Question(
      id: 'histoire_q10',
      categoryId: 'histoire',
      text: 'Quel empire était dirigé par Gengis Khan ?',
      options: [
        'Empire Ottoman',
        'Empire Mongol',
        'Empire Perse',
        'Empire Romain',
      ],
      correctIndex: 1,
    ),
    Question(
      id: 'histoire_q11',
      categoryId: 'histoire',
      text: 'Qui a peint la fresque de la chapelle Sixtine ?',
      options: ['Raphaël', 'Michel-Ange', 'Da Vinci', 'Donatello'],
      correctIndex: 1,
    ),
    Question(
      id: 'histoire_q12',
      categoryId: 'histoire',
      text: 'Quel événement a déclenché la Première Guerre mondiale ?',
      options: [
        'L’invasion de la Pologne',
        'L’assassinat de l’archiduc François-Ferdinand',
        'Le traité de Versailles',
        'La crise économique',
      ],
      correctIndex: 1,
    ),
    Question(
      id: 'histoire_q13',
      categoryId: 'histoire',
      text: 'Quel roi de France est surnommé “Le Roi Soleil” ?',
      options: ['Louis XIII', 'Louis XIV', 'Louis XV', 'Louis XVI'],
      correctIndex: 1,
    ),
    Question(
      id: 'histoire_q14',
      categoryId: 'histoire',
      text: 'Quel pays a construit la Grande Muraille ?',
      options: ['Inde', 'Japon', 'Chine', 'Russie'],
      correctIndex: 2,
    ),
    Question(
      id: 'histoire_q15',
      categoryId: 'histoire',
      text: 'Quel pays a été dirigé par Adolf Hitler ?',
      options: ['Italie', 'France', 'Allemagne', 'Autriche'],
      correctIndex: 2,
    ),
    Question(
      id: 'histoire_q16',
      categoryId: 'histoire',
      text: 'Quel célèbre physicien a développé la loi de la gravitation ?',
      options: ['Einstein', 'Newton', 'Galilée', 'Kepler'],
      correctIndex: 1,
    ),
    Question(
      id: 'histoire_q17',
      categoryId: 'histoire',
      text: 'Qui est considéré comme le fondateur de l’Empire perse ?',
      options: ['Cyrus le Grand', 'Xerxès', 'Darius', 'Artaxerxès'],
      correctIndex: 0,
    ),
    Question(
      id: 'histoire_q18',
      categoryId: 'histoire',
      text: 'Quel pays a inventé la démocratie dans l’Antiquité ?',
      options: ['Rome', 'Athènes', 'Babylone', 'Alexandrie'],
      correctIndex: 1,
    ),
    Question(
      id: 'histoire_q19',
      categoryId: 'histoire',
      text: 'Quel pays a été le premier à utiliser la bombe atomique en 1945 ?',
      options: ['URSS', 'Allemagne', 'États-Unis', 'Japon'],
      correctIndex: 2,
    ),
    Question(
      id: 'histoire_q20',
      categoryId: 'histoire',
      text: 'Comment s’appelaient les guerriers japonais de haut rang ?',
      options: ['Ninjas', 'Samouraïs', 'Shoguns', 'Ronins'],
      correctIndex: 1,
    ),

   
  ];

  // ---------------------------------------------------------------------------
  // HELPERS
  // ---------------------------------------------------------------------------

}