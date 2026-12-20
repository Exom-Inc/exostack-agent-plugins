# Plugins d'agents ExoStack

[English](README.md)

Connectez votre assistant IA à [ExoStack](https://exostack.cloud) et apprenez-lui à travailler avec les données de
votre entreprise. Ce dépôt contient un plugin par assistant, bâtis autour des mêmes skills et du même serveur MCP
d'ExoStack.

| Assistant | État |
|---|---|
| Claude (claude.ai, Claude Desktop, Claude Code) | disponible : plugin `exostack` |
| ChatGPT | prévu |

## Ce que contient le plugin `exostack`

| Élément | Rôle |
|---|---|
| Connecteur `exostack` | le serveur MCP d'ExoStack, `https://mcp.exostack.cloud/mcp`, connecté avec votre propre compte ExoStack (OAuth) |
| Skill `exostack-discovery` | la recette de la première analyse d'une entreprise : lire ce qu'ExoStack sait déjà, importer les courriels, comprendre l'entreprise par ses courriels et son SharePoint, bâtir l'organigramme, les clients, les fournisseurs et les contacts, puis écrire la **mémoire** de l'entreprise (ses règles et ses souvenirs) |

L'assistant agit avec **vos** droits ExoStack : il voit ce que vous voyez, rien de plus. Il ne répond à aucun
courriel, n'en envoie pas, n'en déplace ni n'en supprime, et ne change rien dans SharePoint. Chaque écriture vous est
montrée d'abord.

## Avant de commencer (une fois par organisation)

1. **Exom active les outils d'IA externes pour votre organisation.** Demandez à votre contact chez Exom ou au soutien.
2. **Un administrateur de votre organisation, dans ExoStack**, règle :
   - le niveau des outils d'IA externes : `read` (l'assistant lit seulement) ou `write` (il peut aussi créer et
     modifier) ;
   - qui peut s'en servir : tous les usagers, ou des usagers choisis (on les autorise alors un par un dans leur fiche).
3. **Courriels et SharePoint** : l'assistant analyse les boîtes et les dossiers SharePoint que votre administrateur a
   ouverts aux agents dans ExoStack (ressources connectées). SharePoint peut vous demander de connecter votre propre
   compte Microsoft dans ExoStack.

Sans l'étape 1 ou 2, la connexion répond `external_tools_disabled` ou `external_access_key_missing`.

## Installer

### claude.ai et Claude Desktop

Une seule installation sert aux deux, et aux sessions Claude Code ouvertes avec le même compte.

1. Ouvrir **Customize** (barre latérale, ou claude.ai/customize) › **Plugins** › **Add** › **Add marketplace** ›
   **Add from a repository**.
2. Entrer `Exom-Inc/exostack-agent-plugins`, puis ajouter le plugin **exostack**.
3. Vérifier que le connecteur **exostack** est présent et activé dans **Customize › Connectors**. Sinon, l'ajouter à
   la main (voir « Sans le plugin », étape 1).
4. À la première utilisation, se connecter avec son compte ExoStack.

Sur les forfaits Team et Enterprise, un propriétaire peut aussi ajouter le plugin pour toute l'organisation
(Organization settings › Plugins & skills).

### Claude Code

```
/plugin marketplace add Exom-Inc/exostack-agent-plugins
/plugin install exostack@exostack
```

Ensuite `/mcp`, choisir **exostack** et se connecter avec son compte ExoStack.

### Sans le plugin (repli)

1. **Connecteur** : Customize › Connectors › ajouter un connecteur personnalisé :
   - URL : `https://mcp.exostack.cloud/mcp`
   - identifiant client OAuth (réglages avancés) : `exostack-mcp`
2. **Skill** : construire le zip avec `bash scripts/package-skills.sh` (il écrit `dist/exostack-discovery.zip` ; ou
   le demander à Exom), puis Customize › Skills › **Upload a skill**.

## Vérifier la connexion

Demander à l'assistant : *« À quelle organisation ExoStack es-tu connecté ? »* Chaque réponse d'ExoStack nomme
l'organisation utilisée. Si vous êtes membre de plusieurs organisations, demandez-lui de les lister et de changer ; il
vous demande de confirmer avant de changer.

## Utiliser

Demander par exemple :

> Fais la découverte de mon entreprise dans ExoStack à partir de mes courriels des 6 derniers mois et de notre
> SharePoint.

L'assistant demande la période, importe les courriels semaine par semaine, puis montre chaque lot (organigramme,
fiches, mémoire) et attend votre oui avant d'écrire. Il finit par un rapport : ce qui a été créé, ce qui est incertain,
ce qui manque.

## Réglages de l'organisation (administrateurs ExoStack)

| Réglage | Défaut | Effet |
|---|---|---|
| `files_read_max_chars` | 30000 | caractères de texte renvoyés par lecture de fichier |
| `files_read_max_mb` | 15 | plus gros fichier lu |
| `files_read_transcribe` | true | les scans et les photos sont transcrits (facturé à l'organisation) |
| `files_read_transcribe_max_pages` | 10 | pages d'un scan transcrites au plus |
| `files_analyze_max_runs_per_day` | 100 | exécutions de code par usager sur 24 h |
| `files_analyze_max_mb` | 20 | plus gros fichier déposé dans le sandbox |
| `files_analyze_max_seconds` | 120 | durée d'une exécution de code |

## Dépannage

| Message | Sens |
|---|---|
| `external_tools_disabled` | les outils d'IA externes ne sont pas activés pour l'organisation (étapes 1 et 2) |
| `external_access_key_missing` | l'organisation ne permet que des usagers choisis, et vous n'en êtes pas |
| `mailbox_not_in_scope` | cette boîte n'est pas ouverte aux agents ; voir votre administrateur |
| `connected_account_required` | connecter votre compte Microsoft dans ExoStack pour lire SharePoint |
| `run_limit_reached` | la limite quotidienne d'exécutions de code est atteinte |

## Langues

Anglais par défaut, français disponible. Les skills répondent dans la langue de la personne. D'autres langues
suivront.

## Contribuer

Voir [CLAUDE.md](CLAUDE.md). Avant chaque commit : `claude plugin validate .` et
`claude plugin validate plugins/exostack`.
