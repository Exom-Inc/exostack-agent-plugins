# Les outils de la découverte

Appel : `exo_read { tool, arguments }` (lecture) ou `exo_write { tool, arguments }` (écriture, immédiate). Avant le
premier appel d'un domaine, `exo_discover { domain }` donne sa marche à suivre ; `exo_discover { tool }` son schéma.
Les descriptions des outils font foi : si elles disent autre chose que ce tableau, suis-les.

## Contexte
| Outil | Usage |
|---|---|
| `exo_organisations`, `exo_switch_organisation` | l'organisation de la connexion ; changer seulement à la demande |
| `exostack_organisation_map_get` | tout l'organigramme : départements, rôles, tâches, liens, titulaires |
| `exostack_knowledge_search { search, model, link_uuid, type, status }` | chercher règles et souvenirs ; `status: proposed` pour ce qui attend une décision |
| `exostack_knowledge_get { model, link_uuid }` | ce qui est approuvé sur UNE entité (`link_uuid` null pour Organisation) |
| `exostack_knowledge_lookup { model, query }` | l'id d'une entité à partir d'un nom (pour ancrer) |

## Courriels
| Outil | Usage |
|---|---|
| `exostack_mail_mailboxes_list` | EN PREMIER : boîtes accessibles, `complete_period`, `import_hint` (le suivre) |
| `exostack_mail_import { mailbox, from, to }` | copier une période ; en arrière-plan, semaine par semaine ; relancer = reprendre |
| `exostack_mail_correspondents { mailbox, from, to, by: address\|domain, limit }` | avec qui la boîte a fait affaire |
| `exostack_mail_messages_search { mailbox, correspondent, text, from, to, has_attachments, … }` | trouver des messages |
| `exostack_mail_thread_get`, `exostack_mail_message_get` | lire un fil, un message ; les pièces jointes ont un `id` |

Dates : `YYYY-MM-DD` (`to` = dernier jour inclus). Lecture seule : rien n'est jamais envoyé, déplacé ni marqué.

## Fichiers (voir fichiers.md)
| Outil | Usage |
|---|---|
| `exostack_sharepoint_roots` | les dossiers SharePoint ouverts à l'analyse (`drive_id`, `item_id`) |
| `exostack_sharepoint_children { driveId, itemId }` | le contenu d'un dossier |
| `exostack_files_list { model, link_uuid }` | les documents ExoStack d'une fiche |
| `exostack_files_read { source, offset }` | le TEXTE d'un fichier (PDF, Word, Excel, scan transcrit) |
| `exostack_files_analyze { sources, language, code }` | du code (Python, bash) sur des fichiers, sans réseau |

## Structure
| Outil | Usage |
|---|---|
| `exostack_organisation_role_write` | créer / modifier un rôle (`department_id` requis à la création) |
| `exostack_organisation_task_write` | une tâche d'un rôle : `trigger_kind` (event\|email\|schedule\|manual), `trigger`, `deliverable` |
| `exostack_organisation_link_write` | un lien de passation `from_task_id → to_task_id` (`handoff`) |
| `exostack_organisation_staff_lookup`, `exostack_organisation_staff_role_add` | trouver un employé, lui donner un rôle |
| `exostack_organisation_task_holders_write` | les titulaires d'une tâche (REMPLACE la liste : lire avant) |
| `exostack_crm_suppliers_find` / `_get` / `_upsert` / `_finance_options` | fournisseurs |
| `exostack_crm_customers_find` / `_get` / `_upsert` / `_finance_options` | clients |
| `exostack_crm_contacts_find` / `_get` / `_upsert` | contacts d'un client ou d'un fournisseur (`model` + `link_uuid` du parent) |

## Mémoire (voir memoire.md)
| Outil | Usage |
|---|---|
| `exostack_knowledge_write` | créer / remplacer (`op: supersede`) / archiver UNE entrée |
| `exostack_knowledge_decide { approve: [id], reject: [{id, reason}] }` | décider en lot ce que la personne a approuvé ou refusé |
