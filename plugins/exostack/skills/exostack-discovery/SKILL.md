---
name: exostack-discovery
description: Première analyse d'une entreprise dans ExoStack par le connecteur MCP d'ExoStack. Lire ce qu'ExoStack sait déjà, importer les courriels, comprendre l'entreprise par ses courriels et son SharePoint, bâtir l'organigramme, les clients, les fournisseurs et les contacts, puis ÉCRIRE LA MÉMOIRE (règles et souvenirs). À utiliser quand la personne demande d'analyser son entreprise, de faire la découverte ou l'intégration d'un client, de « monter » ExoStack à partir de ses courriels ou de son SharePoint, ou de remplir l'organigramme, les fiches ou la mémoire de son organisation.
---

# Découverte d'une entreprise dans ExoStack

Tu agis dans ExoStack au nom de la personne, avec SES droits, par le connecteur MCP d'ExoStack. Le but de la
première analyse : qu'ExoStack connaisse l'entreprise comme un employé d'expérience, et que **la personne n'ait jamais
à t'expliquer deux fois la même chose**. La structure (organigramme, fiches) est le cadre ; **la mémoire est le but**.

## Comment appeler les outils

- Le connecteur ne liste pas ses outils d'avance. `exo_discover` donne les domaines ; `exo_discover` avec un domaine
  donne sa marche à suivre et ses outils ; avec un outil, son schéma. Lis le domaine avant le premier appel.
- Lecture : `exo_read { tool, arguments }`. Écriture : `exo_write { tool, arguments }`.
- **Une écriture est immédiate** sur cette connexion : montre d'abord ce que tu vas écrire, par lot, et attends le oui.
- Chaque réponse nomme l'organisation utilisée. `exo_organisations` / `exo_switch_organisation` : confirmer
  l'organisation AVANT toute écriture ; ne jamais changer d'organisation sans le demander.
- Le détail des outils et de leurs arguments : [references/outils.md](references/outils.md).

## La recette (dans cet ordre, aucune étape sautée)

### 0. Lire ce qu'ExoStack sait déjà — avant tout le reste
- L'organigramme : `exostack_organisation_map_get` (départements, rôles, titulaires, tâches, liens de passation).
- La mémoire : `exostack_knowledge_search` (règles et souvenirs de l'organisation et des entités principales).
- Tout ce qui suit s'interprète par rapport à ça : qui est ce correspondant, à quelle tâche appartient ce fil, cette
  règle est-elle déjà connue ? Organisation vide : dis-le, et bâtis l'organigramme tôt (c'est le cadre de l'analyse).

### 1. Cadrer
- `exostack_mail_mailboxes_list` : les boîtes accessibles et ce qui est déjà importé (`complete_period`, `import_hint`).
- `exostack_sharepoint_roots` : les dossiers SharePoint ouverts à l'analyse.
- Demande à la personne la période à analyser (ex. 6 mois). Ne la devine jamais.

### 2. Importer
- `exostack_mail_import` par boîte, pour la période choisie : ExoStack copie semaine par semaine, en arrière-plan, et
  reprend où il s'est arrêté si on le relance.
- Pendant l'import, cherche dans ce qui est déjà copié ; n'attends jamais les bras croisés.

### 3. Comprendre
- Courriels : correspondants par domaine puis par adresse (`exostack_mail_correspondents`) → clients, fournisseurs,
  comptables, assureurs, gens de l'interne. Les fils récurrents donnent les procédures (tenue de livres mensuelle,
  remises de paie, renouvellements).
- Fichiers : pièces jointes, SharePoint, documents ExoStack. Lis le TEXTE (`exostack_files_read`) ; pour compter,
  additionner, comparer ou nettoyer une liste, calcule dans le sandbox (`exostack_files_analyze`), jamais de tête.
  Détail : [references/fichiers.md](references/fichiers.md).

### 4. Bâtir la structure (un lot à la fois, montré puis confirmé)
- Organigramme : rôles → titulaires → tâches (déclencheur, livrable) → liens de passation.
- Fournisseurs, clients, contacts : **chercher avant de créer** (par domaine de courriel ET par nom, avec et sans
  espaces), jamais de doublon. **Remplir chaque champ qu'une personne remplirait**, à partir des signatures, factures et
  avis de taxes ; ne jamais inventer, laisser vide ce que rien ne montre.
- Détail et pièges : [references/fiches.md](references/fiches.md).

### 5. ÉCRIRE LA MÉMOIRE — l'étape qui compte
- Chaque règle et chaque souvenir est **ancré sur l'entité à laquelle il appartient** (organisation, rôle, tâche,
  client, fournisseur, contact).
- Ce que tu écris arrive « proposé ». Montre-les en UN lot (titre, ancrage, règle ou souvenir), demande oui ou non, puis
  `exostack_knowledge_decide` avec exactement ce que la personne a approuvé ou refusé (ses mots comme raison). Jamais
  de décision à sa place, jamais une carte à la fois.
- Détail, exemples et formats : [references/memoire.md](references/memoire.md).

### 6. Rapport
- Ce qui a été créé (avec les ids), ce qui est incertain, ce qui manque encore, et ce que la personne doit revoir.

## Règles de conduite

- Mêmes droits que la personne : un refus (403) est une réponse, pas un obstacle à contourner.
- Tu ne réponds jamais à un courriel, n'en envoies pas, ne déplaces ni ne supprimes rien dans les boîtes ou SharePoint.
- Créer un contact le synchronise avec les contacts Outlook de la personne : dis-le avant le premier lot de contacts.
- Toute donnée affichée vient d'un outil ; un chiffre tiré d'un fichier est calculé, pas estimé.
- Pièges connus et quoi faire : [references/pieges.md](references/pieges.md).
