# exostack-agent-plugins

Dépôt PUBLIC d'Exom Inc : le plugin que les clients d'ExoStack installent dans leur Claude (Claude Code, Claude
Desktop, claude.ai). Langue de travail : français. **Langue publiée : anglais par défaut** (README.md, skills,
manifestes), français en plus pour le README (`README.fr.md`, tenu à jour en même temps) ; d'autres langues viendront.
Les skills sont en anglais et répondent dans la langue de la personne. Modèle de structure : `claude-plugins-exostack` (privé, outils
internes) ; rien de ce dépôt-là ne vient ici.

## Structure

```
.claude-plugin/marketplace.json                 marketplace « exostack » (un plugin)
plugins/exostack/.claude-plugin/plugin.json     manifeste : nom, version, description
plugins/exostack/.mcp.json                      serveur MCP externe d'ExoStack (HTTP + OAuth, client exostack-mcp)
plugins/exostack/skills/<skill>/SKILL.md        un dossier par skill ; le détail dans references/
scripts/package-skills.sh                       un zip par skill (téléversement dans claude.ai sans plugin)
chatgpt/                                        plus tard : l'emballage ChatGPT, autour des MÊMES skills
```

## Vérifier avant chaque commit

```
claude plugin validate .
claude plugin validate plugins/exostack
bash scripts/package-skills.sh
```

## Règles

- **Public** : aucun secret, aucun nom de client, aucune donnée de client, aucune adresse interne (Tailscale, machines
  de dev). Les exemples sont génériques ou tirés d'Exom.
- **Skills portables** (format ouvert Agent Skills) : un `SKILL.md` ne dépend d'aucun produit (pas de syntaxe propre à
  Claude Code), les outils sont nommés par leur nom MCP ExoStack.
- **Les descriptions des outils du serveur MCP font foi** : un skill qui les contredit est à corriger. Les noms et
  arguments viennent des politiques du MCP (`services/mcp_server/tools/policies/**` du dépôt de l'API).
- **Version** : monter `version` dans `plugin.json` à chaque changement publié.
- Source de la recette : les notes de chaque essai (`docs/superpowers/specs/2026-12-19-exostack-plugin-discovery-recipe.md`
  du dépôt de l'API) ; une leçon d'essai devient une ligne du skill ou de `references/pitfalls.md`.
