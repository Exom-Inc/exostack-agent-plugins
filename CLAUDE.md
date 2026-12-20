# exostack-agent-plugins

Public repository of the ExoStack plugins for AI assistants: one plugin per assistant (Claude now, ChatGPT later),
built around the same skills and the same ExoStack MCP server.

## Neutrality — this repository is public

Everything here is read by anyone. Keep every file neutral:

- **No internal references**: no private repository, internal host, machine name, network, ticket number, internal
  file path or internal process. Describe ExoStack as a product, from the user's side.
- **No secret**, not even a test account: no password, token, key or credential of any kind.
- **No customer**: no client name, person, email address, mailbox, figure or document from a real organisation.
  Examples are generic ("the accounting firm", "a supplier").
- **No opinion on other vendors** and no assistant favoured over another: each assistant gets the same skills and the
  same level of documentation.
- Write for a user or a contributor who knows nothing about how ExoStack is built.

## Structure

```
.claude-plugin/marketplace.json                 marketplace "exostack" (Claude)
plugins/exostack/.claude-plugin/plugin.json     plugin manifest: name, version, description
plugins/exostack/.mcp.json                      the ExoStack MCP server (HTTP + OAuth, client exostack-mcp)
plugins/exostack/skills/<skill>/SKILL.md        one folder per skill; details in references/
scripts/package-skills.sh                       one zip per skill (upload in claude.ai without the plugin)
chatgpt/                                        later: the ChatGPT packaging, around the SAME skills
```

## Check before each commit

```
claude plugin validate .
claude plugin validate plugins/exostack
bash scripts/package-skills.sh
```

## Rules

- **Languages**: English by default (README.md, skills, manifests). `README.fr.md` is kept in sync in the same commit.
  Other languages come later as `README.<lang>.md`. Skills are written in English and answer in the person's
  language.
- **Portable skills** (open Agent Skills format): a `SKILL.md` depends on no product (no syntax specific to one
  assistant); tools are named by their ExoStack MCP name.
- **The MCP server's tool descriptions are the reference**: a skill that contradicts them is the one to fix.
- **Version**: bump `version` in `plugin.json` for every published change. Keep the descriptions of `plugin.json`,
  `marketplace.json` and the README aligned when a skill is added or removed.
