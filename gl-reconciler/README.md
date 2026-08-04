# GL Reconciler

A named agent that reconciles general ledger accounts during financial close — tying balances to independent sources, investigating variances, and producing audit-ready workpapers.

## What it does

The `gl-reconciler` acts like a meticulous close accountant:

- **Reconcile an account** — tie a GL balance to a subledger, bank statement, or supporting schedule
- **Investigate variances** — identify, classify, and document each reconciling item (timing, in-transit, unrecorded, posting error, FX)
- **Produce a workpaper** — a clean, sourced document showing the GL balance, source balance, reconciling items, and a zero unexplained difference
- **Flag exceptions** — surface items it cannot resolve for controller review

It never plugs a number to force a tie. A nonzero unexplained difference is always documented as an exception.

## Install

```bash
claude plugin install gl-reconciler@financial-services-plugins
```

## Use

Invoke the agent directly, or use the command:

```bash
/gl-reconciler:reconcile "1010 — Operating Cash"
```

Attach the GL export and the supporting source (subledger, bank statement, or schedule) you want the account reconciled against.

## Output

An audit-ready reconciliation workpaper containing:

- Header block (entity, account, period, preparer)
- Tie-out summary (GL balance ± reconciling items = source balance)
- Reconciling-items schedule with categories and proposed resolutions
- Exceptions section for unresolved items

## Disclaimer

This agent assists with accounting workflows and does not replace professional judgment. A qualified accountant should review reconciliations before they are relied upon for financial reporting.
