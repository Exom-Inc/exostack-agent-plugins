# Reading and analysing files

ExoStack reads the file on its server and returns its TEXT: you never receive a download link. Three sources, each
under its own access rules (the person's):

| Source | Where the id comes from |
|---|---|
| `{ kind: "mail_attachment", attachment_id }` | `exostack_mail_thread_get` / `_message_get`: `attachments[].id` |
| `{ kind: "sharepoint", drive_id, item_id }` | `exostack_sharepoint_roots` then `_children` (a row with `file`, not `folder`) |
| `{ kind: "file", file_id }` | `exostack_files_list { model, link_uuid }`, or a file produced by an analysis |

## Read: `exostack_files_read`
- Long document: the answer stops at `next_offset`; call again with `offset` for the rest.
- Scan or photo: transcribed by ExoStack's vision model (billed to the organisation, capped in pages); `scan: true`,
  `transcribed: true`.
- What to look for during discovery: on an invoice, the currency, the taxes, the address, the GST/QST numbers; on a
  procedure, who does what and when; on a contract, the due dates and renewals.

## Compute: `exostack_files_analyze`
- For everything that is counted: adding up invoices, comparing months, counting rows, cleaning a list before an
  import. **Never compute in your head on a file.**
- First call: pass the `sources`; they arrive under their names in `/workspace/input/`. The session (Python variables,
  files) stays between calls: afterwards, send only `code`.
- The first call returns `skills`: follow them (the header row of a workbook, formulas without value, etc.).
- A file written in `$OUTPUT_DIR` (`/workspace/output`) is stored in the person's private conversation and listed in
  `delivered` with its `file_id`. What is in `not_delivered` was not kept: say so.
- Limits (organisation settings): runs per day (`runs_left`), size of a file, time of a run. Output cut at 20,000
  characters: print a summary, not the whole file.
- If the session was lost (`notice`), pass the `sources` again.
