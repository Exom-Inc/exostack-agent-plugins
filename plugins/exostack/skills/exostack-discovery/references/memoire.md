# Écrire la mémoire de l'entreprise

La découverte n'est pas finie tant que la mémoire n'est pas écrite. Les fiches disent QUI ; la mémoire dit COMMENT
l'entreprise travaille, pour que la personne n'ait jamais à le répéter.

## Règle ou souvenir
- **Règle** (`type: rule`) : ce qu'il faut faire ou ne pas faire. `severity` : never | must | should | avoid | prefer.
  Ex. « Les remises de DAS sont payées au plus tard le 15 » (must).
- **Souvenir** (`type: memory`) : un fait, une exception, une décision, une histoire. `kind` : fact | exception |
  decision | story ; `importance`. Ex. « La police d'assurance ne se renouvelle pas automatiquement : la renouveler
  avant le 7 janvier » (fact).

## Ancrer sur la bonne entité
| Ancrage (`model`) | Ce qui y va |
|---|---|
| `Organisation` (`link_uuid` null) | qui est qui, situation fiscale, règles générales |
| `StaffRoleTask` (une tâche) | la règle de la tâche : « reçus classés dans QBO › Reçus », « DAS au plus tard le 15 » |
| `Customer` | l'histoire du client, ses exigences |
| `Supplier` | comment on travaille avec lui : « hi5 CPA envoie la liste mensuelle des transactions » |
| `Contact`, rôle, département | ce qui est propre à la personne ou au poste |

L'id d'ancrage vient de `exostack_knowledge_lookup` ou d'une fiche ; ne jamais le deviner.

## La marche à suivre
1. `exostack_knowledge_search` avant d'écrire : proche d'une entrée existante → `op: supersede` ; contradiction → la
   signaler, ne pas l'écrire.
2. Écrire chaque entrée (`exostack_knowledge_write`, `op: create`) avec `source { said_by, said_at }` (le courriel ou la
   personne d'où elle vient). Une entrée = une idée, un titre court, un corps clair.
3. Ce que tu écris arrive **proposé**. Liste-les (`exostack_knowledge_search { status: "proposed" }`) et montre-les en
   UN lot : titre, ancrage, règle ou souvenir.
4. Demande oui ou non (la personne peut retirer des lignes).
5. `exostack_knowledge_decide { approve: [ids], reject: [{ id, reason }] }` avec EXACTEMENT ce qu'elle a dit, ses mots
   comme raison. Jamais de décision à sa place. Si elle n'est pas curatrice, dis-lui de les revoir dans « Règles et
   mémoire » d'ExoStack.

## Exemples tirés d'une vraie découverte
- hi5 CPA (Supplier) : « envoie la liste mensuelle des transactions ; les reçus vont dans QBO › Reçus ».
- Tâche « Remises gouvernementales » : « DAS payées au plus tard le 15 du mois ».
- Organisation : « factures payées par Swift : envoyer la facture et la preuve de paiement à hi5 ».
