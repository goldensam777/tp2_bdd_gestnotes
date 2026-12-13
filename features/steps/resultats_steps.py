"""Étapes de la fonctionnalité « Résultats de l'UE » (exercice 4).

Les étapes de connexion, de moyenne, de mention et de décision
sont réutilisées depuis notes_steps.py.
"""
from behave import when, then


@when("j'ajoute les EC suivants :")
def etape_ajouter_ecs(context):
    for ligne in context.table:
        context.page_notes.ajouter_ec(
            ligne["nom"], ligne["coefficient"], ligne["note"])


@when('je supprime l\'EC "{nom}"')
def etape_supprimer(context, nom):
    context.page_notes.supprimer_ec(nom)


@then("le tableau contient les EC suivants :")
def etape_tableau(context):
    attendu = [{"nom": l["nom"], "coef": l["coefficient"], "note": l["note"]}
               for l in context.table]
    obtenu = context.page_notes.lignes()
    assert obtenu == attendu, f"Tableau attendu {attendu}, obtenu {obtenu}"
