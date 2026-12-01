# Figma Feng Shui

Arrange the canvas so anyone gets it at a glance.

A Claude skill for Figma MCP work: interview first, a Figma spec before screens, header strips, codes and captions on canvas, 2-3 options, an 8/10 visual bar.

The skill itself lives in [`skills/figma-feng-shui/SKILL.md`](skills/figma-feng-shui/SKILL.md).

## Sync

The source of truth is the skill in Azmy's Claude account. A daily scheduled task copies any changes into this repo (`scripts/sync.sh`). Edits made directly here are overwritten on the next sync, so change the skill in Claude.

## Install

**Claude Code**

```
/plugin marketplace add azmyhanifa/figma-feng-shui
/plugin install figma-feng-shui@figma-feng-shui
```

Run `/plugin marketplace update figma-feng-shui` to pull the latest version.

**Claude app**

Zip the `skills/figma-feng-shui` folder and upload it under Settings > Capabilities > Skills.

## Depends on

- The Figma MCP connector and its skills: `figma:figma-use`, `figma:figma-generate-design`, `figma:figma-spec`
- `azmys-writing-style` for spec copy

The "Personal (Azmy only, drop for team use)" section is meant for Azmy. Teammates can ignore it.
