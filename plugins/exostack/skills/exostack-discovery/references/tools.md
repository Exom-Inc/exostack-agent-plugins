# The discovery tools

Call: `exo_read { tool, arguments }` (read) or `exo_write { tool, arguments }` (write, immediate). Before the first
call in a domain, `exo_discover { domain }` gives its how-to; `exo_discover { tool }` its schema. The tools' own
descriptions are the reference: when they say something else than this page, follow them.

## Context
| Tool | Use |
|---|---|
| `exo_organisations`, `exo_switch_organisation` | the organisation of the connection; switch only when asked |
| `exostack_organisation_map_get` | the whole org chart: departments, roles, tasks, links, holders |
| `exostack_knowledge_search { search, model, link_uuid, type, status }` | search rules and memories; `status: proposed` for what awaits a decision |
| `exostack_knowledge_get { model, link_uuid }` | what is approved on ONE entity (`link_uuid` null for Organisation) |
| `exostack_knowledge_lookup { model, query }` | the id of an entity from a name (to anchor) |

## Mail
| Tool | Use |
|---|---|
| `exostack_mail_mailboxes_list` | FIRST: mailboxes in scope, `complete_period`, `import_hint` (follow it) |
| `exostack_mail_import { mailbox, from, to }` | copy a period; in the background, week by week; asking again resumes |
| `exostack_mail_correspondents { mailbox, from, to, by: address\|domain, limit }` | who the mailbox dealt with |
| `exostack_mail_messages_search { mailbox, correspondent, text, from, to, has_attachments, … }` | find messages |
| `exostack_mail_thread_get`, `exostack_mail_message_get` | read a thread, a message; attachments have an `id` |

Dates: `YYYY-MM-DD` (`to` = last day included). Read-only: nothing is ever sent, moved or flagged.

## Files (see files.md)
| Tool | Use |
|---|---|
| `exostack_sharepoint_roots` | the SharePoint folders open to the analysis (`drive_id`, `item_id`) |
| `exostack_sharepoint_children { driveId, itemId }` | the content of a folder |
| `exostack_files_list { model, link_uuid }` | the ExoStack documents of a record |
| `exostack_files_read { source, offset }` | the TEXT of a file (PDF, Word, Excel, transcribed scan) |
| `exostack_files_analyze { sources, language, code }` | code (Python, bash) on files, without network |

## Structure
| Tool | Use |
|---|---|
| `exostack_organisation_role_write` | create / edit a role (`department_id` required to create) |
| `exostack_organisation_task_write` | a task of a role: `trigger_kind` (event\|email\|schedule\|manual), `trigger`, `deliverable` |
| `exostack_organisation_link_write` | a handoff link `from_task_id → to_task_id` (`handoff`) |
| `exostack_organisation_staff_lookup`, `exostack_organisation_staff_role_add` | find a staff member, give them a role |
| `exostack_organisation_task_holders_write` | the holders of a task (REPLACES the list: read first) |
| `exostack_crm_suppliers_find` / `_get` / `_upsert` / `_finance_options` | suppliers |
| `exostack_crm_customers_find` / `_get` / `_upsert` / `_finance_options` | customers |
| `exostack_crm_contacts_find` / `_get` / `_upsert` | contacts of a customer or supplier (`model` + `link_uuid` of the parent) |

## Memory (see memory.md)
| Tool | Use |
|---|---|
| `exostack_knowledge_write` | create / replace (`op: supersede`) / archive ONE entry |
| `exostack_knowledge_decide { approve: [id], reject: [{id, reason}] }` | decide in one batch what the person approved or rejected |
