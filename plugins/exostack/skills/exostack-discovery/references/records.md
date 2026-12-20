# Building the org chart and the records

## Org chart
- Start from `exostack_organisation_map_get`: complete it, do not redo it.
- Order: roles (in an existing department) → holders (`exostack_organisation_staff_role_add`) → tasks → links.
- A good task states its **trigger** (`trigger_kind` + `trigger`: "on the 1st of the month", "when the invoice
  arrives") and its **deliverable** ("transaction list sent to the accountant").
- A handoff link states what passes from one task to the next (`handoff`) and the expected delay.
- Recurring mail threads give the tasks: monthly bookkeeping, payroll remittances, insurance renewals, customer
  follow-ups.
- Read the map again after a batch of writes to confirm what was created.

## Suppliers and customers
1. **Search before creating**: `_find` by email domain (`email` or `domain`) AND by name, with and without spaces
   ("CodeTwo" and "Code Two"). `ambiguous` → ask which one. Public domains (gmail, outlook…): never a company.
2. **Mine before writing**: signatures, invoices (currency, taxes, address), tax notices. Keep the evidence of each
   field (message, date, quote) to show it.
3. **Fill like a person**: address (`region` = name as written, `country` = ISO-2 code), phones, website,
   `language_code`, `currency_code` (the currency of the INVOICE: a US supplier often bills in USD), `tax_number`
   ("TPS … / TVQ …", both), `business_number` (NEQ or BN), `rbq_number`, type, terms (`_finance_options` for the ids).
   Never invent; leave empty what nothing shows.
4. **Show the batch** (a table: record, field, value, evidence; flag the doubtful fields: an amount in "$" without a
   currency, a signature from another legal name), wait for the yes, write once.
5. `account_number`: omitted, the server generates one from the name. For a long legal name, give one taken from the
   common name.
6. A record you create is a DRAFT the office validates.

## Contacts
- Always on a customer or a supplier (`model` + `link_uuid` of the parent).
- Personal details (mobile, personal email) go on the CONTACT, never on the company.
- **Creating a contact syncs it to the person's Outlook contacts**: say so before the first batch.
- `_find` before creating; no contact for an automated address (noreply, notifications).
