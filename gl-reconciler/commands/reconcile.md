---
description: Reconcile a general ledger account to a supporting source and produce an audit-ready workpaper
argument-hint: "[account name/number] — attach the GL export and the supporting source (subledger, bank statement, schedule)"
---

# Reconcile

Hand this task to the **gl-reconciler** subagent.

## Parse the request

Determine:
- **Account** and **period** to reconcile.
- **GL export** provided.
- **Supporting source** to reconcile against (AP/AR subledger, bank statement, fixed-asset register, payroll schedule, etc.).

If either the GL side or the supporting source is missing, ask for it before proceeding — a reconciliation needs both.

## Delegate

Invoke the `gl-reconciler` agent and instruct it to:
1. Establish the GL and source ending balances (with currency and as-of date).
2. Match transactions on amount, date, and reference.
3. Itemize and categorize every reconciling item.
4. Compute the unexplained difference — it must be zero or documented as an exception. Never plug a figure.
5. Assemble the reconciliation workpaper using the `gl-reconciliation` skill's template.
6. Summarize reconciliation status, open items, and anything needing controller review.

## Deliver

Return the workpaper plus a short status summary: reconciled or not, count and total of open items, and any exceptions requiring judgment. Recommend controller/accountant review before the reconciliation is relied upon for reporting.
