# Pièges connus

| Situation | Quoi faire |
|---|---|
| Un import échoue (« job stalled ») après un redémarrage d'ExoStack | les semaines couvertes sont gardées ; relancer `exostack_mail_import` pour reprendre |
| La période demandée dépasse `complete_period` | répondre avec ce qui est indexé, dire que c'est partiel, proposer l'import du reste |
| 403 `mailbox_not_in_scope` ou `missing_permission` | réponse finale : ne pas réessayer autrement ; dire à la personne quel accès manque |
| 409 `connected_account_required` (SharePoint) | la personne doit connecter son compte Microsoft dans ExoStack |
| Un département manque pour créer un rôle | le connecteur ne crée pas de département : demander à la personne de le créer dans ExoStack |
| `_get` ne montre pas un champ | un champ vide n'est pas renvoyé : considérer qu'il est à remplir si une source le montre |
| Une entrée de mémoire refusée (400) sur `kind` | `kind` : fact, exception, decision ou story seulement |
| Le corps d'une entrée est coupé dans `_search` | pour la remplacer, réécrire le corps complet à partir de tes notes |
| Deux fiches au nom proche (« CodeTwo » / « Code Two sp. z o.o. ») | chercher par domaine ET par nom avec et sans espaces ; demander si ambigu |
| `exostack_files_analyze` répond 429 `run_limit_reached` | la limite quotidienne de l'organisation est atteinte : le dire, reprendre demain |
