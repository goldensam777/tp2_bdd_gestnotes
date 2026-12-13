
Fonctionnalité: Modifier la note d'un EC
  En tant qu'enseignant
  Je veux modifier la note d'un EC déjà saisi
  Afin que la moyenne, la mention et la décision soient mises à jour

  Contexte:
    Étant donné que je suis connecté en tant qu'enseignant
    Et que j'ai ajouté l'EC "Analyse" avec le coefficient 2 et la note 14

  Scénario: Modification valide d'une note
    Quand je modifie la note de l'EC "Analyse" en "12"
    Alors la note de l'EC "Analyse" est "12"
    Et la moyenne de l'UE est "12,00"
    Et la mention est "Assez bien"
    Et la décision est "UE validée"

  Scénario: Modification avec une virgule décimale
    Quand je modifie la note de l'EC "Analyse" en "12,5"
    Alors la note de l'EC "Analyse" est "12,5"
    Et la moyenne de l'UE est "12,50"

  Scénario: Une modification qui rend l'UE non validée
    Quand je modifie la note de l'EC "Analyse" en "4"
    Alors la moyenne de l'UE est "4,00"
    Et la mention est "Ajourné"
    Et la décision est "UE non validée"

  Scénario: Modification refusée avec une note invalide
    Quand je modifie la note de l'EC "Analyse" en "abc"
    Alors le message d'erreur est "Note invalide"
    Et la note de l'EC "Analyse" est "14"