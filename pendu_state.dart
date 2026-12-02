// ============================================
// FICHIER 2 : GESTION DE L'ÉTAT DU JEU
// ============================================
// Cette classe stocke toutes les informations d'une partie en cours
// et fournit des méthodes pour lire cet état.

import 'constants.dart';
import 'dart:math'; // Pour la classe Random

class Pendu {
  // --- VARIABLES D'INSTANCE (l'état de la partie) ---
  
  // Le mot secret à deviner
  String motSecret = '';
  
  // Liste des lettres trouvées (ex: ['_', 'A', '_', 'T'] pour "CHAT")
  List<String> lettresTrouvees = [];
  
  // Ensemble des lettres déjà proposées par le joueur
  // Un Set ne garde qu'une seule fois chaque valeur (pas de doublons)
  Set<String> lettresProposees = {};
  
  // Compteur d'erreurs consécutives (remis à 0 après une bonne lettre)
  int erreursConsecutives = 0;

  // --- CONSTRUCTEUR ---
  // Appelé automatiquement quand on fait: Pendu()
  Pendu() {
    demarrerNouvellePartie();
  }

  // --- MÉTHODES INTERNES (commencent par _ = privé) ---

  /// Initialise une nouvelle partie : choisit un mot, prépare les listes
  void demarrerNouvellePartie() {
    // 1. Créer un générateur de nombres aléatoires
    final random = Random();
    
    // 2. Filtrer la liste des mots pour garder ceux de la bonne longueur
    // .where() garde seulement les éléments qui respectent la condition
    // .toList() convertit le résultat en List
    List<String> motsFiltres = ConstantesJeu.LISTE_MOTS.where((mot) {
      return mot.length >= ConstantesJeu.LONGUEUR_MIN && 
             mot.length <= ConstantesJeu.LONGUEUR_MAX;
    }).toList();
    
    // 3. Choisir un mot au hasard dans la liste filtrée
    // nextInt(n) donne un nombre entre 0 et n-1
    int indexAleatoire = random.nextInt(motsFiltres.length);
    motSecret = motsFiltres[indexAleatoire];
    
    // 4. Préparer la liste des lettres trouvées (tout en '_' au début)
    // List.filled(taille, valeur) crée une liste de cette taille
    lettresTrouvees = List.filled(motSecret.length, '_');
    
    // 5. Vider les lettres proposées et remettre le compteur à 0
    lettresProposees.clear();
    erreursConsecutives = 0;
  }

  /// Permet de recommencer une partie (appelé depuis l'extérieur)
  void recommencer() {
    demarrerNouvellePartie();
  }

  // --- MÉTHODES POUR LIRE L'ÉTAT (getters) ---
  // Ces méthodes permettent de lire les valeurs sans les modifier

  /// Retourne le mot masqué avec des espaces (ex: "_ A _ T")
  String get motMasque {
    return lettresTrouvees.join(' ');
  }

  /// Nombre max d'erreurs consécutives autorisées
  int get maxErreursConsecutives {
    return ConstantesJeu.MAX_ERREURS_CONSECUTIVES;
  }

  /// Vrai si le joueur a trouvé toutes les lettres
  bool get estGagne {
    // contains('_') cherche s'il reste des lettres non trouvées
    // ! devant inverse le résultat (vrai si PAS de '_')
    return !lettresTrouvees.contains('_');
  }

  /// Vrai si le joueur a fait trop d'erreurs d'affilée
  bool get estPerdu {
    return erreursConsecutives >= maxErreursConsecutives;
  }

  /// Vrai si la partie est terminée (gagnée ou perdue)
  bool get estTermine {
    return estGagne || estPerdu;
  }

  /// Retourne une copie des lettres proposées (pour l'affichage)
  /// On utilise Set.unmodifiable pour empêcher la modification depuis l'extérieur
  Set<String> get lettresProposeesPourAffichage {
    return Set.unmodifiable(lettresProposees);
  }
}