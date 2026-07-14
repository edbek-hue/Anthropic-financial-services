---
description: Build or refine an investment banking pitch deck, teaser, or one-pager with the pitch-agent
argument-hint: "[deck | teaser | one-pager | qc] [company or deal] — plus attach source data / template"
---

# Pitch

Hand this task to the **pitch-agent** subagent, which owns pitch materials end to end.

## Parse the request

From the arguments and any attached files, determine:
- **Deliverable type**: `deck`, `teaser`, `one-pager`, or `qc` (quality-control pass). Default to `deck` if unspecified.
- **Company / deal** the materials are about.
- **Source materials** provided (Excel, CSV, PDF, prior decks).
- **Template**: whether a branded PowerPoint template is attached to populate into.

If the deliverable type or source data is unclear, ask before proceeding.

## Delegate

Invoke the `pitch-agent` agent with the parsed scope. Instruct it to:
1. Confirm scope, audience, and inputs.
2. Load the `pitch-deck` skill (and `check-deck` for QC passes).
3. Gather and verify every figure against the provided sources.
4. Build content first, then apply template formatting; use real table/chart objects.
5. Run the validate → fix → re-validate QC loop.
6. Deliver the file with a summary of sources used and any open items.

## Deliver

Return the finished file plus the pitch-agent's summary. Include the standard note that PowerPoint output validated in LibreOffice should be reviewed in Microsoft PowerPoint before distribution.
