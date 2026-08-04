---
name: gl-reconciliation
description: "Reconcile a general ledger account to an independent supporting source (subledger, bank statement, or schedule). Use when a user provides a GL export and a supporting source and needs the balance substantiated, when reconciling accounts during month-end or quarter-end close, or when investigating a variance between the GL and a subledger/bank statement. Produces an audit-ready reconciliation workpaper."
---

# General Ledger Reconciliation

Prove that a GL account balance is correct by tying it to an independent source, explaining every difference, and documenting the result.

## The reconciliation identity

Every reconciliation must satisfy and display this identity:

```
GL ending balance
  ± Reconciling items (each itemized, dated, sourced)
  = Supporting-source ending balance

Unexplained difference = GL balance − Source balance − Σ(reconciling items)   → must be 0
```

Never plug a number to force a tie. A nonzero unexplained difference is an exception to document, not to hide.

## Workflow

Copy and track progress:

```
GL Reconciliation Progress:
- [ ] Step 1: Confirm account, period, and both data sources
- [ ] Step 2: Establish GL and source ending balances (currency + as-of date)
- [ ] Step 3: Match transactions (amount + date + reference)
- [ ] Step 4: Itemize and categorize reconciling items
- [ ] Step 5: Compute unexplained difference (must be 0 or documented)
- [ ] Step 6: Assemble workpaper
- [ ] Step 7: Summarize status and exceptions
```

### Step 1 — Inputs
Identify the GL account and accounting period, the GL export, and the independent source (AP/AR subledger, bank statement, fixed-asset register, payroll schedule, etc.). If either side is missing, stop and ask.

### Step 2 — Balances
Read the ending GL balance and the ending source balance. Record currency and as-of date for each. If dates differ, note the cutoff gap — it usually explains timing items.

### Step 3 — Matching
Match GL entries to source items on amount, date, and reference. Track matched items so they are not double-counted. Handle split/aggregate relationships (one GL entry to many source lines, or vice versa) explicitly.

### Step 4 — Reconciling items
For each unmatched item capture: amount, date, description, category, and proposed resolution.

Common categories:

| Category | Typical cause |
|----------|---------------|
| Deposit / item in transit | Recorded in GL, not yet on statement (or vice versa) |
| Outstanding payment | Issued but not yet cleared |
| Timing / cutoff | Recorded in different periods |
| Unrecorded transaction | On source, missing from GL (or vice versa) |
| Posting error | Wrong amount, account, or sign |
| FX difference | Revaluation or rate difference on multi-currency balances |

### Step 5 — Unexplained difference
Show the arithmetic. If nonzero, keep investigating: check sign errors, transposed digits, duplicated entries, and cutoff. Only classify as an exception once genuinely unresolved.

### Step 6 — Workpaper
See [`references/workpaper-template.md`](references/workpaper-template.md) for the layout: header block, tie-out table, reconciling-items schedule, exceptions section, and preparer sign-off line.

### Step 7 — Summary
State whether the account reconciles, the count and total of open items, the largest items, and anything needing controller judgment.

## Quality checklist

- [ ] GL and source balances each show currency and as-of date
- [ ] Every reconciling item has amount, date, description, category, and resolution
- [ ] Unexplained difference is zero, or documented as an exception with rationale
- [ ] No plugged figures
- [ ] Original source files untouched (worked from copies)
- [ ] Workpaper header identifies entity, account, period, and preparer
