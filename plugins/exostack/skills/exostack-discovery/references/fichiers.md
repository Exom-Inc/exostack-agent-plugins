# Lire et analyser des fichiers

ExoStack lit le fichier sur son serveur et te renvoie son TEXTE : tu ne reçois jamais de lien de téléchargement. Trois
sources, chacune sous ses propres règles d'accès (celles de la personne) :

| Source | Où trouver l'id |
|---|---|
| `{ kind: "mail_attachment", attachment_id }` | `exostack_mail_thread_get` / `_message_get` : `attachments[].id` |
| `{ kind: "sharepoint", drive_id, item_id }` | `exostack_sharepoint_roots` puis `_children` (une ligne avec `file`, pas `folder`) |
| `{ kind: "file", file_id }` | `exostack_files_list { model, link_uuid }`, ou un fichier produit par l'analyse |

## Lire : `exostack_files_read`
- Long document : la réponse s'arrête à `next_offset` ; rappelle avec `offset` pour la suite.
- Scan ou photo : transcrit par la vision d'ExoStack (facturé à l'organisation, plafonné en pages) ; `scan: true`,
  `transcribed: true`.
- Ce qu'on y cherche pendant la découverte : sur une facture, la devise, les taxes, l'adresse, les numéros de TPS/TVQ ;
  sur une procédure, qui fait quoi et quand ; sur un contrat, les échéances et les renouvellements.

## Calculer : `exostack_files_analyze`
- Pour tout ce qui se compte : additionner des factures, comparer des mois, compter des lignes, nettoyer une liste
  avant un import. **Jamais de calcul de tête sur un fichier.**
- Premier appel : passe les `sources` ; elles arrivent sous leur nom dans `/workspace/input/`. La session (variables
  Python, fichiers) reste d'un appel à l'autre : ensuite, seulement du `code`.
- Le premier appel renvoie `skills` : suis-les (ligne d'en-tête d'un Excel, formules sans valeur, etc.).
- Un fichier écrit dans `$OUTPUT_DIR` (`/workspace/output`) est rangé dans la conversation privée de la personne et
  listé dans `delivered` avec son `file_id`. Ce qui est dans `not_delivered` n'a pas été gardé : dis-le.
- Limites (réglages de l'organisation) : exécutions par jour (`runs_left`), taille d'un fichier, durée d'une exécution.
  Sortie coupée à 20 000 caractères : imprime un résumé, pas tout le fichier.
- Si la session est perdue (`notice`), repasse les `sources`.
