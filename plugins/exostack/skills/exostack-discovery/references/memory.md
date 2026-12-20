# Writing the company's memory

The discovery is not done until the memory is written. The records say WHO; the memory says HOW the company works, so
the person never has to repeat it.

## Rule or memory
- **Rule** (`type: rule`): what to do or not to do. `severity`: never | must | should | avoid | prefer.
  E.g. "Source deduction remittances are paid by the 15th" (must).
- **Memory** (`type: memory`): a fact, an exception, a decision, a story. `kind`: fact | exception | decision | story;
  `importance`. E.g. "The insurance policy does not renew automatically: renew it before January 7" (fact).

## Anchor on the right entity
| Anchor (`model`) | What goes there |
|---|---|
| `Organisation` (`link_uuid` null) | who is who, tax situation, general rules |
| `StaffRoleTask` (a task) | the rule of the task: "receipts filed in QBO › Receipts", "remittances by the 15th" |
| `Customer` | the customer's story, their requirements |
| `Supplier` | how we work with them: "the accounting firm sends the monthly transaction list" |
| `Contact`, role, department | what belongs to the person or the position |

The anchor id comes from `exostack_knowledge_lookup` or from a record; never guess it.

## The steps
1. `exostack_knowledge_search` before writing: close to an existing entry → `op: supersede`; a contradiction → report
   it, do not write it.
2. Write each entry (`exostack_knowledge_write`, `op: create`) with `source { said_by, said_at }` (the email or the
   person it comes from). One entry = one idea, a short title, a clear body.
3. What you write lands as **proposed**. List the entries (`exostack_knowledge_search { status: "proposed" }`) and show
   them as ONE batch: title, anchor, rule or memory.
4. Ask yes or no (the person may remove lines).
5. `exostack_knowledge_decide { approve: [ids], reject: [{ id, reason }] }` with EXACTLY what they said, their words as
   the reason. Never decide for them. If they are not a curator, tell them to review the entries in "Rules and memory"
   in ExoStack.

## Examples from a real discovery
- The accounting firm (Supplier): "sends the monthly transaction list; receipts go in QBO › Receipts".
- Task "Government remittances": "source deductions paid by the 15th of the month".
- Organisation: "invoices paid by Swift: send the invoice and the proof of payment to the accountant".
