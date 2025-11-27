### 3. omment répondre si le prof te demande :

    “Explique-moi comment tu as implémenté le ViewModel dans ton projet ?”

Tu peux répondre un truc du genre (mot à mot si tu veux) :

    “J’ai utilisé une architecture de type MVVM avec Provider.

Dans mon projet, j’ai :

- **Les Views** : ce sont mes écrans Flutter (HomeScreen, QuizScreen, ResultScreen, ReviewScreen), ce sont des widgets qui affichent l’interface et écoutent l’état.

- **Un ViewModel** : QuizViewModel (implémenté avec ChangeNotifier et utilisé via Provider), qui contient toute la logique du quiz : gestion de la banque de questions, index de la question actuelle, calcul du score, gestion du Timer.periodic, et sauvegarde du meilleur score avec shared_preferences.

- **Un Repository** : QuestionRepository, qui fournit la liste des questions. Pour l’instant les questions sont en dur dans le code, mais je pourrais plus tard les charger depuis un JSON ou une API sans changer la View.

La View ne fait pas de logique métier : quand l’utilisateur choisit une réponse, elle appelle simplement une méthode du ViewModel (answerQuestion). Le ViewModel met à jour son état, appelle notifyListeners(), et les Views se reconstruisent automatiquement.”