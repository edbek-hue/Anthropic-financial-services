# Market Researcher

A named agent for market and industry research — market sizing, competitive landscapes, market maps, and industry deep-dives, all with cited sources.

## What it does

The `market-researcher` acts like a research analyst who produces briefs that hold up under scrutiny:

- **Size a market** — TAM / SAM / SOM with an explicit method (top-down and bottom-up) and stated assumptions
- **Map the competition** — key players, relative positioning, share where available, and how they compete
- **Build a market map** — segment a space into categories with representative companies
- **Deep-dive an industry** — structure, value chain, growth drivers, headwinds, and trends
- **Deliver a sourced brief** — ready to drop into a pitch, IC memo, or research note

Every figure is triangulated across sources, cited, and date-stamped. Estimates are separated from sourced facts.

## Install

```bash
claude plugin install market-researcher@financial-services-plugins
```

For access to premium financial data sources (PitchBook, S&P Global, Morningstar, FactSet, and more), also install the core plugin:

```bash
claude plugin install financial-analysis@financial-services-plugins
```

## Use

Invoke the agent directly, or use the command:

```bash
/market-researcher:market "EV charging infrastructure" US
```

## Output

A structured, cited brief:

- Executive summary (headline TAM/SAM/SOM, growth, swing factors)
- Market definition and scope
- Sizing with method, arithmetic, and triangulation
- Growth drivers and headwinds
- Competitive landscape / market map
- Sources (every figure attributed and dated) and key assumptions

## Disclaimer

This agent assists with research workflows and does not provide investment advice. Conclusions should be verified by qualified professionals before being relied upon for investment decisions.
