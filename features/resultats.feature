# language: fr
Fonctionnalité: Résultats de l'UE
  En tant qu'enseignant
  Je veux voir la moyenne, la mention et la décision
  Afin de connaître le résultat de l'UE

  Contexte:
    Étant donné que je suis connecté en tant qu'enseignant

  Scénario: Moyenne pondérée de trois EC
    Quand j'ajoute les EC suivants :
      | nom          | coefficient | note |
      | Analyse      | 2           | 14   |
      | Algèbre      | 1           | 10   |
      | Probabilités | 1           | 8    |
    Alors la moyenne affichée est "11,50"
    Et la mention affichée est "Passable"
    Et la décision affichée est "UE validée"

  Plan du scénario: Mention aux valeurs limites (<note>)
    Quand j'ajoute les EC suivants :
      | nom     | coefficient | note   |
      | Analyse | 1           | <note> |
    Alors la moyenne affichée est "<moyenne>"
    Et la mention affichée est "<mention>"

    Exemples:
      | note  | moyenne | mention    |
      | 9.99  | 9,99    | Ajourné    |
      | 10    | 10,00   | Passable   |
      | 11.99 | 11,99   | Passable   |
      | 12    | 12,00   | Assez bien |
      | 13.99 | 13,99   | Assez bien |
      | 14    | 14,00   | Bien       |
      | 15.99 | 15,99   | Bien       |
      | 16    | 16,00   | Très bien  |

  Scénario: Note éliminatoire malgré une moyenne suffisante
    Quand j'ajoute les EC suivants :
      | nom     | coefficient | note |
      | Analyse | 3           | 16   |
      | Algèbre | 1           | 4    |
    Alors la moyenne affichée est "13,00"
    Et la décision affichée est "UE non validée"

  Scénario: Une note de 5 n'est pas éliminatoire
    Quand j'ajoute les EC suivants :
      | nom     | coefficient | note |
      | Analyse | 3           | 16   |
      | Algèbre | 1           | 5    |
    Alors la moyenne affichée est "13,25"
    Et la décision affichée est "UE validée"

  Scénario: Suppression d'un EC
    Quand j'ajoute les EC suivants :
      | nom          | coefficient | note |
      | Analyse      | 2           | 14   |
      | Algèbre      | 1           | 10   |
      | Probabilités | 1           | 8    |
    Et je supprime l'EC "Probabilités"
    Alors le tableau contient les EC suivants :
      | nom     | coefficient | note |
      | Analyse | 2           | 14   |
      | Algèbre | 1           | 10   |
    Et la moyenne affichée est "12,67"
    Et la mention affichée est "Assez bien"
    Et la décision affichée est "UE validée"
