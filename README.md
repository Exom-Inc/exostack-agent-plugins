# ExoStack agent plugins

[Français](README.fr.md)

Connect your AI assistant to [ExoStack](https://exostack.cloud) and teach it how to work with your company's data.
This repository holds one plugin per assistant, built around the same skills and the same ExoStack MCP server.

| Assistant | Status |
|---|---|
| Claude (claude.ai, Claude Desktop, Claude Code) | available: plugin `exostack` |
| ChatGPT | planned |

## What the `exostack` plugin contains

| Part | What it does |
|---|---|
| Connector `exostack` | the ExoStack MCP server, `https://mcp.exostack.cloud/mcp`, signed in with your own ExoStack account (OAuth) |
| Skill `exostack-discovery` | the recipe for the first analysis of a company: read what ExoStack already knows, import the mail, understand the company from its mail and SharePoint, build the org chart, customers, suppliers and contacts, then write the company's **memory** (its rules and memories) |

The assistant acts with **your** ExoStack rights: it sees what you see, nothing more. It never replies to, sends,
moves or deletes an email, and never changes anything in SharePoint. Every write is shown to you first.

## Before you start (once per organisation)

1. **Exom enables external AI tools for your organisation.** Ask your Exom contact or support.
2. **An administrator of your organisation, in ExoStack**, sets:
   - the level of external AI tools: `read` (the assistant reads only) or `write` (it can also create and update);
   - who may use them: all users, or selected users (then grant each person in their user record).
3. **For mail and SharePoint**: the mailboxes and SharePoint folders the assistant may analyse are the ones your
   administrator opened to agents in ExoStack (connected resources). SharePoint may ask you to connect your own
   Microsoft account in ExoStack.

Without step 1 or 2, the connection answers `external_tools_disabled` or `external_access_key_missing`.

## Install

### claude.ai and Claude Desktop

One install covers both, and Claude Code sessions signed in with the same account.

1. Open **Customize** (side bar, or claude.ai/customize) › **Plugins** › **Add** › **Add marketplace** › **Add from a
   repository**.
2. Enter `Exom-Inc/exostack-agent-plugins`, then add the plugin **exostack**.
3. Make sure the **exostack** connector is listed and enabled under **Customize › Connectors**. If it is not, add it
   by hand (see "Without the plugin" below, step 1).
4. At the first use, sign in with your ExoStack account.

On Team and Enterprise plans, an owner can also add the plugin for the whole organisation (Organization settings ›
Plugins & skills).

### Claude Code

```
/plugin marketplace add Exom-Inc/exostack-agent-plugins
/plugin install exostack@exostack
```

Then run `/mcp`, choose **exostack** and sign in with your ExoStack account.

### Without the plugin (fallback)

1. **Connector**: Customize › Connectors › add a custom connector:
   - URL: `https://mcp.exostack.cloud/mcp`
   - OAuth client ID (advanced settings): `exostack-mcp`
2. **Skill**: build the zip with `bash scripts/package-skills.sh` (it writes `dist/exostack-discovery.zip`; or ask
   Exom for it), then Customize › Skills › **Upload a skill**.

## Check the connection

Ask the assistant: *"Which ExoStack organisation are you connected to?"* Every answer from ExoStack names the
organisation it used. If you belong to several organisations, ask it to list them and to switch; it asks you to
confirm before switching.

## Use

Ask, for example:

> Run the discovery of my company in ExoStack from my mail of the last 6 months and our SharePoint.

The assistant asks for the period, imports the mail week by week, then shows each batch (org chart, records, memory)
and waits for your yes before writing. It ends with a report of what was created, what is uncertain and what is
missing.

## Organisation settings (ExoStack administrators)

| Setting | Default | Effect |
|---|---|---|
| `files_read_max_chars` | 30000 | characters of text returned per file read |
| `files_read_max_mb` | 15 | largest file read |
| `files_read_transcribe` | true | scans and photos are transcribed (billed to the organisation) |
| `files_read_transcribe_max_pages` | 10 | pages of a scan transcribed at most |
| `files_analyze_max_runs_per_day` | 100 | code runs per user per 24 h |
| `files_analyze_max_mb` | 20 | largest file put in the code sandbox |
| `files_analyze_max_seconds` | 120 | time of one code run |

## Troubleshooting

| Message | Meaning |
|---|---|
| `external_tools_disabled` | external AI tools are not enabled for the organisation (steps 1 and 2) |
| `external_access_key_missing` | the organisation allows selected users only, and you are not one of them |
| `mailbox_not_in_scope` | that mailbox is not open to agents; ask your administrator |
| `connected_account_required` | connect your Microsoft account in ExoStack to read SharePoint |
| `run_limit_reached` | the daily limit of code runs is reached |

## Languages

English by default, French available. The skills answer in the language you write in. Other languages will follow.

## Contributing

See [CLAUDE.md](CLAUDE.md). Check before each commit: `claude plugin validate .` and
`claude plugin validate plugins/exostack`.
