# Bâtir l'organigramme et les fiches

## Organigramme
- Partir de `exostack_organisation_map_get` : compléter, ne pas refaire.
- Ordre : rôles (dans un département existant) → titulaires (`exostack_organisation_staff_role_add`) → tâches → liens.
- Une bonne tâche dit son **déclencheur** (`trigger_kind` + `trigger` : « le 1er du mois », « à la réception de la
  facture ») et son **livrable** (« liste des transactions envoyée au comptable »).
- Un lien de passation dit ce qui passe d'une tâche à l'autre (`handoff`) et le délai attendu.
- Les fils récurrents des courriels donnent les tâches : tenue de livres mensuelle, remises de paie, renouvellements
  d'assurance, relances de clients.
- Relire la carte après un lot d'écritures pour confirmer ce qui a été créé.

## Fournisseurs et clients
1. **Chercher avant de créer** : `_find` par domaine de courriel (`email` ou `domain`) ET par nom, avec et sans espaces
   (« CodeTwo » et « Code Two »). `ambiguous` → demander lequel. Domaines publics (gmail, outlook…) : jamais une
   entreprise.
2. **Miner avant d'écrire** : signatures, factures (devise, taxes, adresse), avis de taxes. Garder la preuve de chaque
   champ (message, date, citation) pour la montrer.
3. **Remplir comme une personne** : adresse (`region` = nom écrit, `country` = code ISO-2), téléphones, site,
   `language_code`, `currency_code` (la devise de la FACTURE : un fournisseur américain facture souvent en USD),
   `tax_number` (« TPS … / TVQ … », les deux), `business_number` (NEQ ou BN), `rbq_number`, type, conditions
   (`_finance_options` pour les ids). Ne jamais inventer ; laisser vide ce que rien ne montre.
4. **Montrer le lot** (un tableau : fiche, champ, valeur, preuve ; marquer les champs douteux : montant en « $ » sans
   devise, signature d'une autre raison sociale), attendre le oui, écrire une fois.
5. `account_number` : omis, le serveur en génère un à partir du nom. Pour une raison sociale longue, donne-en un tiré
   du nom usuel.
6. Une fiche créée par toi est un BROUILLON que le bureau valide.

## Contacts
- Toujours sur un client ou un fournisseur (`model` + `link_uuid` du parent).
- Les coordonnées personnelles (cellulaire, courriel personnel) vont sur le CONTACT, jamais sur l'entreprise.
- **Créer un contact le synchronise avec les contacts Outlook de la personne** : le dire avant le premier lot.
- `_find` avant de créer ; pas de contact pour une adresse automatique (noreply, notifications).
