# language: fr
Fonctionnalité: Saisie des notes d'une UE
  En tant qu'enseignant
  Je veux saisir les EC d'une UE
  Afin d'obtenir la moyenne, la mention et la décision

  Contexte:
    Étant donné que je suis connecté en tant qu'enseignant

    Scénario: État initial sans aucun EC
    Alors le tableau ne contient aucun EC
    Et la moyenne affichée est "—"
    Et la mention affichée est "—"
    Et la décision affichée est "—"
  Scénario: Ajout d'un EC valide
    Quand j'ajoute l'EC "Analyse" avec le coefficient "2" et la note "14"
    Alors le tableau contient l'EC "Analyse" avec le coefficient "2" et la note "14"


  Scénario: Note décimale saisie avec une virgule
    Quand j'ajoute l'EC "Algèbre" avec le coefficient "1" et la note "12,5"
    Alors le tableau contient l'EC "Algèbre" avec le coefficient "1" et la note "12,5"


  Plan du scénario: Notes refusées
    Quand j'ajoute l'EC "Analyse" avec le coefficient "2" et la note "<note>"
    Alors le message d'erreur est "Note invalide"

    Exemples:
      | note   |
      | -1     |
      | 20,1   |
      | 21     |
      | abc    |
      | 12abc  |
      | 1a2    |

      
  Plan du scénario: Coefficients refusés
    Quand j'ajoute l'EC "Analyse" avec le coefficient "<coef>" et la note "14"
    Alors le message d'erreur est "Coefficient invalide"

    Exemples:
      | coef |
      | 0    |
      | 11   |
      | -1   |
      | 2,5  |
      | abc  |
      
  Scénario: Nom de l'EC obligatoire
    Quand j'ajoute un EC sans nom avec le coefficient "2" et la note "14"
    Alors le message d'erreur est "Le nom de l'EC est obligatoire"
    Et le tableau ne contient aucun EC