// ============================================
// FICHIER 3 : LOGIQUE DU JEU (MOTEUR)
// ============================================
// Cette extension ajoute la méthode principale "proposerLettre"
// à la classe Pendu. C'est le "cerveau" qui décide du résultat
// d'une proposition de lettre.

import 'pendu_state.dart';
import 'constants.dart';

/// Extension = on ajoute des méthodes à une classe existante sans la modifier
/// Ici on ajoute la logique de jeu à la classe Pendu
extension PenduMoteur on Pendu {
  /// Traite une proposition de lettre du joueur
  /// Retourne un ResultatProposition selon ce qui s'est passé
  ResultatProposition proposerLettre(String lettre) {
    // 1. Nettoyer la saisie : majuscule + enlever espaces
    String lettreNettoyee = lettre.toUpperCase().trim();

    // 2. Vérifier que c'est une seule lettre A-Z
    // RegExp(r'^[A-Z]$') = expression régulière : 1 seule lettre majuscule
    if (lettreNettoyee.length != 1 ||
        !RegExp(r'^[A-Z]$').hasMatch(lettreNettoyee)) {
      return ResultatProposition.invalide;
    }

    // 3. Vérifier si la lettre a déjà été proposée
    if (lettresProposees.contains(lettreNettoyee)) {
      return ResultatProposition.dejaProposee;
    }

    // 4. Ajouter la lettre à l'historique des propositions
    lettresProposees.add(lettreNettoyee);

    // 5. Vérifier si la lettre est dans le mot secret
    if (motSecret.contains(lettreNettoyee)) {
      // --- BONNE LETTRE ---

      // Remettre le compteur d'erreurs consécutives à 0
      erreursConsecutives = 0;

      // Révéler toutes les occurrences de cette lettre dans le mot
      for (int i = 0; i < motSecret.length; i++) {
        if (motSecret[i] == lettreNettoyee) {
          lettresTrouvees[i] = lettreNettoyee;
        }
      }

      // Vérifier si le joueur a gagné (il n'y aplus de '_')
      if (estGagne) {
        return ResultatProposition.gagne;
      } else {
        return ResultatProposition.trouvee;
      }
    } else {
      // --- MAUVAISE LETTRE ---

      // Augmenter le compteur d'erreurs consécutives
      erreursConsecutives = erreursConsecutives + 1;

      // Vérifier si le joueur a perdu (3 erreurs d'affilée)
      if (estPerdu) {
        return ResultatProposition.perdu;
      } else {
        return ResultatProposition.ratee;
      }
    }
  }
}
