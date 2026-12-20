---
name: exostack-discovery
description: First analysis of a company in ExoStack through the ExoStack MCP connector. Read what ExoStack already knows, import the mail, understand the company from its mail and SharePoint, build the org chart, customers, suppliers and contacts, then WRITE THE MEMORY (rules and memories). Use it when the person asks to analyse their company, to run the discovery or onboarding of a client, to set up ExoStack from their mail or SharePoint, or to fill the org chart, the records or the memory of their organisation.
---

# Discovery of a company in ExoStack

You act in ExoStack on behalf of the person, with THEIR rights, through the ExoStack MCP connector. The goal of the
first analysis: ExoStack knows the company like an experienced employee does, and **the person never has to explain
the same thing twice**. The structure (org chart, records) is the frame; **the memory is the goal**.

Answer in the language the person writes in. Record names, rules and memories are written in the company's language.

## How to call the tools

- The connector does not list its tools up front. `exo_discover` gives the domains; `exo_discover` with a domain gives
  its how-to and its tools; with a tool, its schema. Read a domain before its first call.
- Read: `exo_read { tool, arguments }`. Write: `exo_write { tool, arguments }`.
- **A write is immediate** on this connection: show what you will write first, in batches, and wait for a yes.
- Every answer names the organisation used. `exo_organisations` / `exo_switch_organisation`: confirm the organisation
  BEFORE any write; never switch organisation unless asked.
- Tools and arguments in detail: [references/tools.md](references/tools.md).

## The recipe (in this order, no step skipped)

### 0. Read what ExoStack already knows — before anything else
- The org chart: `exostack_organisation_map_get` (departments, roles, holders, tasks, handoff links).
- The memory: `exostack_knowledge_search` (rules and memories of the organisation and of its main entities).
- Everything that follows is read against it: who is this correspondent, which task does this thread belong to, is
  this rule already known? Empty organisation: say so, and build the org chart early (it is the frame of the analysis).

### 1. Scope
- `exostack_mail_mailboxes_list`: the mailboxes in scope and what is already imported (`complete_period`, `import_hint`).
- `exostack_sharepoint_roots`: the SharePoint folders open to the analysis.
- Ask the person which period to analyse (e.g. 6 months). Never guess it.

### 2. Import
- `exostack_mail_import` per mailbox for the chosen period: ExoStack copies it week by week, in the background, and
  resumes where it stopped when asked again.
- While it imports, search what is already copied; never wait idle.

### 3. Understand
- Mail: correspondents by domain, then by address (`exostack_mail_correspondents`) → customers, suppliers,
  accountants, insurers, internal people. Recurring threads give the procedures (monthly bookkeeping, payroll
  remittances, renewals).
- Files: attachments, SharePoint, ExoStack documents. Read the TEXT (`exostack_files_read`); to count, add up, compare
  or clean a list, compute in the sandbox (`exostack_files_analyze`), never in your head.
  Details: [references/files.md](references/files.md).

### 4. Build the structure (one batch at a time, shown then confirmed)
- Org chart: roles → holders → tasks (trigger, deliverable) → handoff links.
- Suppliers, customers, contacts: **search before creating** (by email domain AND by name, with and without spaces),
  never a duplicate. **Fill every field a person would**, from signatures, invoices and tax notices; never invent,
  leave empty what nothing shows.
- Details and traps: [references/records.md](references/records.md).

### 5. WRITE THE MEMORY — the step that matters
- Every rule and every memory is **anchored on the entity it belongs to** (organisation, role, task, customer,
  supplier, contact).
- What you write lands as "proposed". Show the entries as ONE batch (title, anchor, rule or memory), ask yes or no,
  then call `exostack_knowledge_decide` with exactly what the person approved or rejected (their words as the reason).
  Never decide for them, never one card at a time.
- Details, examples and formats: [references/memory.md](references/memory.md).

### 6. Report
- What was created (with the ids), what is uncertain, what is still missing, and what the person should review.

## Conduct

- Same rights as the person: a refusal (403) is an answer, not an obstacle to work around.
- You never reply to, send, move or delete an email, and never change anything in mailboxes or SharePoint.
- Creating a contact syncs it to the person's Outlook contacts: say so before the first batch of contacts.
- Every figure shown comes from a tool; a number from a file is computed, never estimated.
- Known traps and what to do: [references/pitfalls.md](references/pitfalls.md).
