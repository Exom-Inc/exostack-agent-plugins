# Known traps

| Situation | What to do |
|---|---|
| An import fails ("job stalled") after an ExoStack restart | the covered weeks are kept; call `exostack_mail_import` again to resume |
| The period asked goes beyond `complete_period` | answer with what is indexed, say it is partial, propose importing the rest |
| 403 `mailbox_not_in_scope` or `missing_permission` | final answer: do not retry another way; tell the person which access is missing |
| 409 `connected_account_required` (SharePoint) | the person must connect their Microsoft account in ExoStack |
| A department is missing to create a role | the connector does not create departments: ask the person to create it in ExoStack |
| `_get` does not show a field | an empty field is not returned: treat it as to be filled if a source shows it |
| A memory entry refused (400) on `kind` | `kind`: fact, exception, decision or story only |
| An entry's body is cut in `_search` | to replace it, rewrite the full body from your notes |
| Two records with close names ("CodeTwo" / "Code Two sp. z o.o.") | search by domain AND by name with and without spaces; ask when ambiguous |
| `exostack_files_analyze` answers 429 `run_limit_reached` | the organisation's daily limit is reached: say so, resume tomorrow |
