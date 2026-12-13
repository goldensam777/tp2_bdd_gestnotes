# language: fr
Fonctionnalité: Connexion d'un enseignant
  En tant qu'enseignant
  Je veux me connecter à GestNotes Web
  Afin de saisir les notes de mes étudiants

  Contexte:
    Étant donné que je suis sur la page de connexion

  Scénario: Mot de passe incorrect
    Quand je me connecte avec l'e-mail "prof@univ.edu" et le mot de passe "MotDePasseIncorrect"
    Alors je vois "Identifiants incorrects"

  Scénario: Connexion réussie avec des identifiants valides
    Quand je me connecte avec l'e-mail "prof@univ.edu" et le mot de passe "Prof2026!"
    Alors la page de saisie des notes est affichée
    Et je vois "Connecté : prof@univ.edu"

  Plan du scénario: Champs obligatoires
    Quand je me connecte avec l'e-mail "<email>" et le mot de passe "<mot_de_passe>"
    Alors je vois "Veuillez remplir tous les champs"

    Exemples:
      | email        | mot_de_passe |
      |              |              |
      | prof@univ.edu |              |
      |              | Prof2026!    |

  Scénario: Blocage après 3 échecs consécutifs
    Quand je me connecte avec l'e-mail "prof@univ.edu" et le mot de passe "MotDePasseIncorrect"
    Quand je me connecte avec l'e-mail "prof@univ.edu" et le mot de passe "MotDePasseIncorrect"
    Quand je me connecte avec l'e-mail "prof@univ.edu" et le mot de passe "MotDePasseIncorrect"
    Alors je vois "Compte bloqué pendant 15 minutes"
    Et le bouton de connexion est désactivé

  Scénario: Deux échecs suivis d'une connexion réussie ne bloquent pas le compte
    Quand je me connecte avec l'e-mail "prof@univ.edu" et le mot de passe "MotDePasseIncorrect"
    Quand je me connecte avec l'e-mail "prof@univ.edu" et le mot de passe "MotDePasseIncorrect"
    Quand je me connecte avec l'e-mail "prof@univ.edu" et le mot de passe "Prof2026!"
    Alors la page de saisie des notes est affichée
    Et le bouton de connexion est actif

  Scénario: Déconnexion
    Quand je me connecte avec l'e-mail "prof@univ.edu" et le mot de passe "Prof2026!"
    Quand je me déconnecte
    Alors la page de connexion est affichée
