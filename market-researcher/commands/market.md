---
description: Research a market or industry — size it (TAM/SAM/SOM), map the competitive landscape, and deliver a cited brief
argument-hint: "[market/industry] [geography] — e.g. \"EV charging infrastructure, US\""
---

# Market

Hand this task to the **market-researcher** subagent.

## Parse the request

Determine:
- **Market / industry** to research.
- **Geography** and any **segment boundaries** (what's in scope, what's out).
- **Purpose** — pitch, IC memo, research note, or screen — since it shapes depth and framing.

If the scope is ambiguous (e.g., "the AI market"), ask one or two narrowing questions before proceeding — vague scope produces meaningless sizing.

## Delegate

Invoke the `market-researcher` agent and instruct it to:
1. Load the `market-sizing` skill.
2. Gather from multiple sources, preferring primary sources and any connected financial data providers.
3. Size the market top-down and bottom-up, and triangulate; present a range where estimates diverge.
4. Map the competitive landscape and key players.
5. Cite every figure with a source and date; separate facts from estimates.
6. Deliver a structured brief with an executive summary and the two or three factors that most move the numbers.

## Deliver

Return the cited brief plus a short executive summary. Note that conclusions should be verified by a qualified professional before being relied upon for investment decisions.
