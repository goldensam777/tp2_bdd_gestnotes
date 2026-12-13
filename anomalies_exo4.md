# Rapport d'anomalies – Exercice 4 (résultats de l'UE)

## ANO-01

- **Titre :** une moyenne de 14 reçoit la mention « Assez bien »
- **Module / fonction :** app/index.html, mention()
- **Règle non respectée :** F3 (de 14 à moins de 16 : « Bien »)
- **Scénario qui échoue :** Mention aux valeurs limites (14)
- **Données d'entrée :** un EC, coefficient 1, note 14
- **Résultat attendu :** « Bien »
- **Résultat obtenu :** « Assez bien »
- **Sévérité :** majeure (mention fausse, mais moyenne et décision correctes)
- **Priorité proposée :** haute
- **Capture :** [Voir la capture de l'ANO-01](captures/Mention_aux_valeurs_limites__14______1_6_.png)

## ANO-02

- **Titre :** les résultats ne sont pas recalculés après la suppression d'un EC
- **Module / fonction :** app/index.html, supprimerEC()
- **Règle non respectée :** F3 (mise à jour après chaque suppression)
- **Scénario qui échoue :** Suppression d'un EC
- **Données d'entrée :** Analyse (2 ; 14), Algèbre (1 ; 10), Probabilités (1 ; 8), puis suppression de Probabilités
- **Résultat attendu :** moyenne 12,67, « Assez bien », « UE validée »
- **Résultat obtenu :** la moyenne reste 11,50
- **Sévérité :** critique (résultats faux affichés à l'enseignant, pouvant fausser la décision)
- **Priorité proposée :** très haute
- **Capture :** [Voir la capture de l'ANO-02](captures/Suppression_d_un_EC.png)