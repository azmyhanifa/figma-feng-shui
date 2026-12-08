# Figma Feng Shui

Arrange the canvas so anyone gets it at a glance.

An agent skill for designing in Figma through the Figma MCP. It specs new or unclear work before building, then lays out the canvas the same way every time, so anyone opening the file can follow it. It only arranges the work it makes. Your existing pages stay as they are.

I built it in Claude and use it there. It follows the open Agent Skills format, so Codex, Cursor and other agents that support skills can load it too.

## Why I made it

AI makes screens cheap. Reading them isn't. We design to cut the customer's cognitive load, so I wanted to cut the designer's too. The thinking happens in chat and in a short spec, and the canvas only shows what someone needs to look at.

## What it does

- **Looks first** - Screenshots the page, then asks one short round of questions: scope, layout or visual, app or web, English or Arabic.
- **Specs when it matters** - New, large or unclear work gets a Figma spec to review before anything is built. Clear asks get built first, then a tidy spec.
- **Builds from your file** - Your real screens, components and tokens, on a new page next to your originals. Anything shared becomes one local component.
- **Same layout every time** - Header strips drawn from code, one flow per row read left to right, fixed spacing, each round stacked under the last.
- **Captions only** - One two-line caption per screen. No annotations or text blocks on the canvas.
- **Codes everywhere** - F1 means the same thing in chat, in the spec and on the canvas, so you can reply with codes.
- **2-3 options** - Each one a different approach, plus the one it would pick and why.
- **8/10 visual bar** - No invented colors or type sizes, contrast checked in code, and a screenshot review of every changed screen before it says done.
- **Phone review page** - A swipeable page of the round, only when you ask for one.

The full method lives in [`skills/figma-feng-shui/SKILL.md`](skills/figma-feng-shui/SKILL.md).

## Install

**Claude Code**

```
/plugin marketplace add azmyhanifa/figma-feng-shui
/plugin install figma-feng-shui@figma-feng-shui
```

**Claude app**

Go to Customize > Plugins, click Add, then Add marketplace > Add from a repository. Enter `azmyhanifa/figma-feng-shui`, then add Figma Feng Shui.

**Codex, Cursor and other agents**

```
npx skills add azmyhanifa/figma-feng-shui
```

**Or ask your agent:** "Install the skill from github.com/azmyhanifa/figma-feng-shui". The steps it needs are at the bottom of this page.

## What you need

- The Figma MCP server connected to your agent, plus Figma's skills: `figma-use`, `figma-generate-design` and `figma-spec`
- Edit access to the file, with real components and tokens in it to build from

## Updates

- Claude Code: run `/plugin marketplace update figma-feng-shui`, or turn on auto-update for this marketplace under Marketplaces in `/plugin`.
- Installed with `npx skills`: run `npx skills update figma-feng-shui`.

## Feedback

Found something off or have an idea? Open an issue.

## License

MIT

<details>
<summary>For agents: how to install this skill</summary>

1. Claude Code: run `claude plugin marketplace add azmyhanifa/figma-feng-shui`, then `claude plugin install figma-feng-shui@figma-feng-shui`.
2. The Claude app: you can't install it yourself. Give the person the Claude app steps above.
3. Any other agent with a shell: run `npx skills add azmyhanifa/figma-feng-shui -g -y`. Add `-a <agent>`, like `-a codex` or `-a cursor`, to install it only for yourself.
4. No npx: copy the `skills/figma-feng-shui` folder into your skills folder. That's `~/.claude/skills/` for Claude Code, `~/.codex/skills/` for Codex and `~/.cursor/skills/` for Cursor. Inside a repo, `.agents/skills/` works for both Codex and Cursor.
5. Reload or restart so the skill shows up.
6. Check that the Figma MCP server is connected. If it isn't, tell the person how to connect it before you use the skill.

</details>
