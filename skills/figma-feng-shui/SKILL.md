---
name: "figma-feng-shui"
description: "Use for any Figma MCP work, like building screens, flows or options in a Figma file. Look first, spec new or unclear work before building, header strips, codes and captions on canvas, 2-3 options, an 8/10 visual bar, phone review page only on request."
license: MIT
---

# Figma Feng Shui

Arrange the canvas so anyone gets it at a glance.

AI makes screens cheap. Reading them isn't. We design to cut the customer's cognitive load, so cut the designer's too. The thinking happens in chat and in a short spec. The canvas only shows what someone needs to look at, organized the same way every time.

"The person" below means whoever you're designing with.

Load Figma's skills before you touch the file: figma-use before any use_figma call, figma-generate-design for visible changes and figma-spec for specs. Use the copies from your agent's Figma plugin, or the ones the Figma MCP server serves as resources.

## 1. Look, then ask

- Screenshot the linked page or node and read its structure before asking anything.
- Then ask one short round of questions, only about what the file can't tell you. Use your agent's question tool with options when it has one.
- Usual questions: which cases or states are in scope, the mode (layout or visual, see Options), surface and language (app or web, English, Arabic, RTL), and how strictly to follow the design system for this task.

## 2. The spec

- New feature from scratch, a large initiative, or anything unclear: write a Figma spec first, with levels, states and flows coded. Ask the person to review it, and wait for their go before building, so you build off the right spec.
- Clear ask: build first, then leave a tidy spec that matches what you built. If the feature already has a spec, update it instead.
- The spec holds the logic: levels, states, flows and open questions. No overview or what-changed sections. The file, page and strip names already say what it is.
- Put a header strip above the spec with the feature name, like "Spec - Cancel order".
- Reading the spec is the point, so keep it worth reading. Key bullets, short sentences, no tangents. Written as the person talking to their team.
- One block per state. Each flow is its own coded H2, like "F1 - Cancel order", with numbered steps.
- Lists over tables. A grid of states by flows reads as a maze, so list the flows under each state, even when they repeat.
- When a spec gets long, split it by the question each reader brings: States, Flows, Open Questions.
- No em dashes. If the person has a writing-style skill, use it for spec copy.

## 3. Where work goes

- Never edit the originals. New work goes on a new page next to them. Follow the file's page naming if it has one. If not, call it "💻 Designs : <topic>".
- Build from the file: clone real screens and use its components, text styles and tokens.
- Strip dev annotations from cloned screens (Figma annotations, measurements, redlines, note layers). They come back at dev prep.
- When several screens share a new element (a banner, a sheet, a tile), build it once as a local component with text and toggle properties in a Kit section, then place instances. One change updates every screen.
- Respect the file's template. A common one: Cover, How To Use This File, Goal & Research, Dev Handoff & Flow, Designs, Prototype, Components, Visual Design Testing, Sandbox for messy ideas, Archive for dropped work.
- Keep big areas (flows, kit, copy) in separate sections far apart, so each one copies as a block.

## 4. Canvas structure

- Organize with header strips built on the fly with headerStrip() from the Header Strip spec below. No library component needed. Each strip is wrapped in a group named "Header Strip / <Size> / <Title>" so it stays put. Never draw strips any other way or change the spec values.
- Big strip for a level or major part, like "Level 1 - Open Need Help". Small strip for a sub-group, like "Other cases". Extra Small strip for each flow or option group, like "F1 - Cancel order".
- No status badge and no sub strip unless the person asks for a status or extra context.
- One story per row, read left to right. A flow row starts with the screen the customer comes from, with the tapped element marked in red, then each step.
- When the same options apply to many states, lay them out as a grid: one row per option and one column per state, so each column compares the options.
- Rounds: each round on a page gets a Big strip that names it, like "Round 2 - Sheet and full screen", above its content. Rounds stack top to bottom with 1000 between them, and the newest goes at the bottom. Earlier rounds stay as they were.
- The happy path lives in the main rows. Edge cases go in an "Other cases" group under the same code. Dropped ideas move to a "Cut" group or the Archive page, so the live rows only show what's in play.
- Every flow or option gets a short code and a plain name: flows F1, F2; options A1, A2, B1 by letter group; levels "Level N - plain name". Frame names carry the context ("F1 - Cancel order - 2 Reason"). The same code means the same thing in chat, spec and canvas.
- The only text on the canvas: strip titles, frame names and one caption per frame. No labels above frames, no annotations, no text stacked on text, no explanation blocks. Turn annotations into captions. Explanations go in chat.
- Caption: build it as a group of its two text layers, never a frame or auto-layout frame, so no frame name label shows on the canvas. 24px under the frame, as wide as the frame. Line 1 is a bold label, line 2 is one short sentence. "1 Gives a reason / One tap and optional, so it never blocks a cancel." Start screens: "Starts here - Placed / They tap Cancel order, marked in red." Match the file's caption style. If it has none: Inter Medium 18 label, Inter Regular 16 sentence, light grey on the dark section.
- Spacing: 100 from a strip to what sits under it, content or a smaller strip. 1000 before the next Big or Small strip, so sections stand apart. 400 between Extra Small groups that sit side by side. 200 between rows inside a section, 100 between screens, 24 from screen to caption. Align everything to the strip's left edge.
- Handing work to a designer to rebuild: keep strips and captions, empty the device frames and set them to 30% opacity.

## 5. Options

- Ask the mode first. Layout mode explores structure and patterns. Visual mode goes deep on visual detail and polish. If it's unclear or mixed, do a mix.
- Default to 2-3 options that differ in approach, not in color or wording. More is harder to take in, for the person and for their team.
- In visual mode, push quality to the maximum on fewer options.
- Go broad only when the person asks for breadth. Then group by letter, code every option, and keep each group small.
- Component-level options go in as variants of the component set. Screen-level options go in as coded frames in one row.
- Say which one you'd pick and why, in chat.
- Once they pick, move the rest to Cut.
- When copy matters, also give the copy options as text in chat.

## 6. Visual bar: 8/10

- Use the file's real components, styles, tokens and icons. Never invent colors or type sizes. Strips come only from the Header Strip spec.
- Sample colors from real nodes, then check the value you got. A sampled "late orange" once came back green.
- Check contrast in code: text 4.5:1, icons and other non-text 3:1.
- Size icons to the text: 16px next to 12-14px text, 20px next to 16px text. Scale icons with rescale(), not resize(), so strokes scale too.
- Spacing comes from the component's auto-layout gap, not padding hacks on nested instances.
- Two actions at most on a screen or sheet: a primary and one secondary. Never a third stacked button.
- No tinted cards with grey borders. Don't stack a banner on a card; make the status part of the card's header.
- Screenshot it and judge it honestly before showing anyone. If it's below the bar, fix it first.

## 7. Check before saying done

- Screenshot every frame or component you changed.
- Check in code: overlaps, caption offsets, gaps between strips and rows, and instance overrides that break spacing.

## 8. Reporting in chat

- Short: what changed, where, and anything the person needs to decide. For checks: verdict first, then at most 5 one-line bullets.
- Refer to things by code ("F11 now starts from Shipped"). No recap of steps.
- The chat report is the only summary of a round. Don't publish a review page, a doc or any other summary unless the person asks for it.

## 9. Review page (only on request)

- The review page is a swipeable page the person can open on their phone to check a round and reply with codes.
- Off by default. A round ends with the Figma work and the chat report. Review happens in Figma, and the page costs time and tokens.
- Make one only when the person asks for it in plain words, like "review page" or "send it to my phone". Being away, at lunch or on the go is not an ask. A page from an earlier round is not an ask either.
- One ask covers one round. Later rounds get a page only if they ask again or say to keep it going.
- The rest of this section applies only once they have asked.
- Publish it wherever your agent can host a web page, like a Claude artifact. If it can't, hand over one HTML file with its images.
- One review page per Figma page. If the page already has one, republish it. Never start a new one for the same page.
- Slide 1 is Read me: what changed, what the person needs to decide, your pick and why, and a link to the Figma page.
- Then one slide per frame, in canvas order. Show the screen as large as the phone allows, then the code ("F1 · A2"), the frame label and the caption sentence.
- The page has a group picker on top, previous and next buttons, a count, arrow keys and #id deep links.
- Capture with node.screenshot({scale:1.5}) inside use_figma, not with get_screenshot links. Some sandboxes block figma.com image links, so they can't be downloaded.
  - One frame at a time. Pairs of dark screens are too large and don't come back. Full screens at 2x don't come back either.
  - Only five images come back per use_figma call, so capture five frames per call.
  - Match each image to its frame by the order they came back. In Claude, they save under /tmp/claude-tool-results/<session>/. Save each as WebP at quality 86.
  - For an HTML mock that needs a screen at 2x with no status bar, clone it into a temporary 375 by 406 clipping frame, hide the status bar instance, and capture the top half and the bottom half in separate calls. Delete the temp frame in a later call.
- Build from the last review page when there is one: swap the slides and the Read me, then republish with the new images.
- Feedback comes as comments on the page or as codes in chat. If this Figma page has a review page and your tools can read its comments, read them before the next round.

## 10. Working with the person

- Plain, short sentences and single-level bullets in chat.
- People steer by reacting. When they narrow a direction, drop the unwanted part completely.
- While they're still thinking a problem through, give the reasoning or numbers in chat first and don't touch Figma yet.
- Have it rather than need it: cover every state and case, then cut together. This is about coverage, not more options.
- When they score or critique the work, take it at face value and raise the bar instead of defending it.

## Header Strip spec

Paste headerStrip() into any use_figma call that needs strips.

- Sizes: Big for levels, Small for sub-groups, Extra Small for flows and option groups.
- Statuses and colors: In Progress #FE6F22, Completed #50B848, Review Pending #FED130, Ready For Dev #9013FE, Paused #A7A7AC. No status: #242428 line, no badge.
- Strip: white fill, 2389 wide (grows if the title is longer), hug height, bottom line only, inside stroke, not counted in layout. Heights with no status: Big 448, Small 264, Extra Small 169.
- Title: SF Pro Bold, #212121, 1px letter spacing, line height equals font size.
- Badge: SF Pro Heavy, uppercase, white text (Review Pending uses black at 72%). Big puts the badge above the title. Small and Extra Small put it right of the title, centered.
- Sub strip (optional): full-width bar under the title, SF Pro Bold white text. Big uses the status color, Small and Extra Small use #242428.
- If SF Pro is missing, it falls back to Inter Bold and Inter Extra Bold.

| Size | Title | Padding T/R/B/L | Line | Badge text / pad / radius | Gap | Sub text / pad |
|---|---|---|---|---|---|---|
| Big | 256 | 80/128/112/128 | 32 | 40, 2ls / 12x24 / 5.5 | 24 | 64 / 40 |
| Small | 128 | 64/128/72/128 | 16 | 24.44, 1.22ls / 7.33x14.67 / 3.4 | 40 | 48 / 24 |
| Extra Small | 80 | 40/128/49/128 | 8 | 20, 1ls / 6x12 / 2.8 | 32 | 48 / 24 |

```js
// headerStrip(parent, {title, size:'Big'|'Small'|'Extra Small', status?, sub?, width?, x, y}) -> GroupNode
async function headerStrip(parent, o) {
  const hex=h=>({r:parseInt(h.slice(1,3),16)/255,g:parseInt(h.slice(3,5),16)/255,b:parseInt(h.slice(5,7),16)/255});
  const solid=(h,op=1)=>[{type:'SOLID',color:hex(h),opacity:op}];
  const C={'In Progress':'#FE6F22','Completed':'#50B848','Review Pending':'#FED130','Ready For Dev':'#9013FE','Paused':'#A7A7AC'};
  const S={
    'Big':{fs:256,pad:[80,128,112,128],gap:24,line:32,row:false,b:{fs:40,ls:2,py:12,px:24,r:5.5},sub:{fs:64,py:40}},
    'Small':{fs:128,pad:[64,128,72,128],gap:40,line:16,row:true,b:{fs:24.44,ls:1.22,py:7.33,px:14.67,r:3.4},sub:{fs:48,py:24}},
    'Extra Small':{fs:80,pad:[40,128,49,128],gap:32,line:8,row:true,b:{fs:20,ls:1,py:6,px:12,r:2.8},sub:{fs:48,py:24}}};
  const size=o.size||'Big', s=S[size], col=o.status?C[o.status]:'#242428';
  let bold={family:'SF Pro',style:'Bold'}, heavy={family:'SF Pro',style:'Heavy'};
  try{await figma.loadFontAsync(bold);await figma.loadFontAsync(heavy);}
  catch(e){bold={family:'Inter',style:'Bold'};heavy={family:'Inter',style:'Extra Bold'};await figma.loadFontAsync(bold);await figma.loadFontAsync(heavy);}
  const txt=(chars,font,fs,fill,lh)=>{const t=figma.createText();t.fontName=font;t.fontSize=fs;t.characters=chars;t.fills=fill;if(lh)t.lineHeight={unit:'PIXELS',value:lh};return t;};
  const strip=figma.createAutoLayout('VERTICAL',{name:'Header Strip'});
  strip.fills=solid('#FFFFFF'); strip.strokes=solid(col); strip.strokeAlign='INSIDE'; strip.strokesIncludedInLayout=false;
  strip.strokeTopWeight=0; strip.strokeLeftWeight=0; strip.strokeRightWeight=0; strip.strokeBottomWeight=s.line;
  strip.resize(o.width||2389,100); strip.counterAxisSizingMode='FIXED'; strip.primaryAxisSizingMode='AUTO';
  const box=figma.createAutoLayout(o.status&&s.row?'HORIZONTAL':'VERTICAL',{name:'Text Container',itemSpacing:s.gap});
  box.fills=[]; [box.paddingTop,box.paddingRight,box.paddingBottom,box.paddingLeft]=s.pad;
  box.counterAxisAlignItems=box.layoutMode==='HORIZONTAL'?'CENTER':'MIN';
  strip.appendChild(box); box.layoutSizingHorizontal='FILL';
  const title=txt(o.title,bold,s.fs,solid('#212121'),s.fs); title.letterSpacing={unit:'PIXELS',value:1}; title.name='Title';
  let badge=null;
  if(o.status){
    badge=figma.createAutoLayout('HORIZONTAL',{name:'Status'});
    badge.fills=solid(col); badge.cornerRadius=s.b.r;
    badge.paddingTop=badge.paddingBottom=s.b.py; badge.paddingLeft=badge.paddingRight=s.b.px;
    const l=txt(o.status.toUpperCase(),heavy,s.b.fs,o.status==='Review Pending'?solid('#000000',0.72):solid('#FFFFFF'));
    l.letterSpacing={unit:'PIXELS',value:s.b.ls}; l.name='Label'; badge.appendChild(l);
  }
  if(badge&&!s.row){box.appendChild(badge);box.appendChild(title);} else {box.appendChild(title); if(badge) box.appendChild(badge);}
  const kids=box.children, need=256+(box.layoutMode==='HORIZONTAL'?kids.reduce((a,c)=>a+c.width,0)+s.gap*(kids.length-1):Math.max(...kids.map(c=>c.width)));
  if(need>strip.width){strip.resize(Math.ceil(need),strip.height); strip.primaryAxisSizingMode='AUTO';}
  if(o.sub){
    const sub=figma.createAutoLayout('HORIZONTAL',{name:'Sub Strip'});
    sub.fills=solid(size==='Big'?col:'#242428');
    sub.paddingTop=sub.paddingBottom=s.sub.py; sub.paddingLeft=sub.paddingRight=128;
    strip.appendChild(sub); sub.layoutSizingHorizontal='FILL';
    const l=txt(o.sub,bold,s.sub.fs,o.status==='Review Pending'&&size==='Big'?solid('#000000',0.72):solid('#FFFFFF'),s.sub.fs);
    l.name='Label'; sub.appendChild(l); l.textAutoResize='HEIGHT'; l.layoutSizingHorizontal='FILL';
  }
  parent.appendChild(strip); strip.x=o.x||0; strip.y=o.y||0;
  const g=figma.group([strip],parent); g.name=`Header Strip / ${size} / ${o.title}`;
  return g;
}
```

- To edit a strip later, change the Title text inside the group. Load SF Pro Bold first (or Inter Bold if it fell back).
- To align content, use the group's x and y. Spacing rules in section 4 measure from the group.

## Figma MCP notes

- Load fonts from existing text with Promise.allSettled. Style names differ by family: Nunito Sans uses "SemiBold", Inter uses "Semi Bold".
- Load each text node's own font before setting characters. Some variable fonts won't load, so set a static style of the same family first.
- New auto-layout frames default to a white fill. Set fills = [] unless you want one.
- Text inside a freshly cloned frame's instances can be unreachable in the same call. Edit it in the next call.
- A failed script rolls back. Read the canvas again before retrying if unsure.
- Create a spec with figma.spec.createOnCanvasAsync({title, content}) and change it with figma.spec.editContent.
- Code can't add an embedded canvas to a spec. Use a markdown list or table, or ask the person to paste the frame in.
- Layers can share names across types (a "Body" frame and a "Body" text). Filter by type.
- Editing many instances can rebuild nested ones and invalidate ids. Re-fetch each node by id inside the loop.
