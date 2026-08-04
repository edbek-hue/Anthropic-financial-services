# Pitch Agent

A named agent that builds, populates, and QCs investment banking pitch materials end to end — pitch decks, teasers, and one-pagers.

## What it does

The `pitch-agent` acts like a senior IB associate who owns a deck from blank page to distribution-ready:

- **Build a deck** from source data (Excel/CSV/PDF) or populate a branded PowerPoint template
- **Draft teasers and one-pagers** for buy-side outreach and quick company profiles
- **Refresh** existing decks with new numbers while preserving formatting
- **QC** pitch materials — flagging data, formatting, and cross-slide consistency issues before distribution

It verifies every figure against the sources you provide, matches your template exactly, and runs a validate → fix → re-validate loop before handing back the file.

## Install

```bash
claude plugin install pitch-agent@financial-services-plugins
```

For best results, also install the core plugin (shared formatting skills and data connectors):

```bash
claude plugin install financial-analysis@financial-services-plugins
```

## Use

Invoke the agent directly, or use the command:

```bash
/pitch-agent:pitch deck Acme Corp        # build a pitch deck
/pitch-agent:pitch teaser Project Falcon  # draft an anonymized teaser
/pitch-agent:pitch qc                     # QC an existing deck
```

Attach your source data and, if you have one, your firm's branded PowerPoint template.

## Related skills

The agent draws on skills shipped in other plugins in this marketplace:

- `pitch-deck` — template population and IB formatting standards
- `check-deck` — deck quality-control review
- `teaser` / `one-pager` — investment-banking formats

## Disclaimer

These materials assist with financial workflows but do not provide financial or investing advice. AI-generated analysis should be reviewed by qualified financial professionals before being relied upon.
