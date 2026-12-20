# ExoStack pour Claude

Connecte Claude à [ExoStack](https://exostack.cloud) et lui apprend à faire la **première analyse d'une entreprise** :
importer les courriels, comprendre l'entreprise par ses courriels et son SharePoint, bâtir l'organigramme, les clients,
les fournisseurs et les contacts, puis écrire la **mémoire** de l'entreprise (ses règles et ses souvenirs).

Claude agit avec **vos** droits ExoStack : il voit ce que vous voyez, rien de plus. Il ne répond à aucun courriel et ne
déplace rien dans vos boîtes ni dans SharePoint.

## Contenu

| Élément | Rôle |
|---|---|
| Connecteur `exostack` | le serveur MCP d'ExoStack (`https://mcp.exostack.cloud/mcp`), connexion avec votre compte ExoStack |
| Skill `exostack-discovery` | la recette de la première analyse, de la lecture du contexte jusqu'à la mémoire |

## Installer

### Claude Desktop et claude.ai (une fois pour les deux, et pour Claude Code sur le même compte)
1. Menu **Customize** › onglet **Plugins** › **Add** › **Add marketplace** › **Add from a repository**.
2. Entrer `Exom-Inc/exostack-agent-plugins`, puis ajouter le plugin **exostack**.
3. À la première utilisation, se connecter avec son compte ExoStack.

### Claude Code
```
/plugin marketplace add Exom-Inc/exostack-agent-plugins
/plugin install exostack@exostack
```

### Sans plugin (repli)
1. **Connecteur** : Customize › Connectors › ajouter un connecteur personnalisé, URL `https://mcp.exostack.cloud/mcp`,
   identifiant client OAuth `exostack-mcp`.
2. **Skill** : `scripts/package-skills.sh` produit `dist/exostack-discovery.zip` ; Customize › Skills › Upload a skill.

## Utiliser

Demander à Claude, par exemple : « Fais la découverte de mon entreprise dans ExoStack à partir de mes courriels des
6 derniers mois et de notre SharePoint. » Claude montre chaque lot (fiches, organigramme, mémoire) avant de l'écrire.

## Autres assistants

Le skill suit le format ouvert Agent Skills (`SKILL.md`) : il se réutilise tel quel ailleurs. L'emballage ChatGPT
viendra dans `chatgpt/`, autour des mêmes skills et du même serveur MCP.
