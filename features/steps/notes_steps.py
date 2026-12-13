"""Étapes de la fonctionnalité « Saisie des notes »."""
from behave import given, when, then

from pages.page_connexion import PageConnexion
from pages.page_notes import PageNotes


@given("je suis connecté en tant qu'enseignant")
def etape_connecte(context):
    context.page_connexion = PageConnexion(context.driver)
    context.page_connexion.ouvrir(context.url_app)
    context.page_connexion.se_connecter("prof@univ.edu", "Prof2026!")
    context.page_notes = PageNotes(context.driver)


@then('la moyenne affichée est "{valeur}"')
def etape_moyenne(context, valeur):
    assert context.page_notes.moyenne() == valeur
    
@when('j\'ajoute l\'EC "{nom}" avec le coefficient "{coef}" et la note "{note}"')
def etape_ajouter_ec(context, nom, coef, note):
    context.page_notes.ajouter_ec(nom, coef, note)


@then('le tableau contient l\'EC "{nom}" avec le coefficient "{coef}" et la note "{note}"')
def etape_tableau_contient(context, nom, coef, note):
    attendu = {"nom": nom, "coef": coef, "note": note}
    assert attendu in context.page_notes.lignes(), \
        f"EC absent du tableau. Lignes affichées : {context.page_notes.lignes()}"
        
        
@then('le message d\'erreur est "{message}"')
def etape_message_erreur(context, message):
    assert context.page_notes.message_erreur() == message, \
        f"Message affiché : '{context.page_notes.message_erreur()}'"


@when('j\'ajoute un EC sans nom avec le coefficient "{coef}" et la note "{note}"')
def etape_ajoute_ec_sans_nom(context, coef, note):
    context.page_notes.ajouter_ec("", coef, note)


@then("le tableau ne contient aucun EC")
def etape_tableau_vide(context):
    assert context.page_notes.lignes() == [], \
        f"Le tableau devrait être vide. Lignes affichées : {context.page_notes.lignes()}"


@then('la mention affichée est "{valeur}"')
def etape_mention(context, valeur):
    assert context.page_notes.mention() == valeur, \
        f"Mention affichée : '{context.page_notes.mention()}'"


@then('la décision affichée est "{valeur}"')
def etape_decision(context, valeur):
    assert context.page_notes.decision() == valeur, \
        f"Décision affichée : '{context.page_notes.decision()}'"