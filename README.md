**English** · [Español](README.es.md)

<p align="center"><img src="docs/images/logo.png" width="128" alt="TrailMate's logo: a round badge with a gold ring, a white paw print and a winding trail"></p>

<h1 align="center">TrailMate</h1>

A leveling coach for **World of Warcraft: Forever** (game version 1.60, interface 16001). It walks you through quest guides with its own arrow and a dotted path on the map, tells you what to learn at the class trainer, which talent to take next and what to sell, keep or auction at a vendor, and explains why.

<p align="center"><img src="docs/images/step-preview.png" width="615" alt="The step window following the guide for Desolace, 26 of 90 steps done: pick up Bone Collector from Bibbly F'utzbuckle, with the next steps and the Undo, Done and Skip buttons. Next to it, the game's 3D model of Bibbly F'utzbuckle, with Talk to"></p>

**It advises, it never plays.** TrailMate does not press keys, move your character, buy, sell, train or spend talent points. It reads the game and shows text, an arrow and marks on the map; every action is yours.

**It needs no other addon.** The arrow, the minimap and world map marks, the guides and the travel planner are all its own. Other addons can stay installed; TrailMate does not use them.

> **Status: beta (0.5.3-beta).** It is played and tested mostly on one character, a Horde hunter between levels 33 and 39; the class quests were also checked on a level 1 troll shaman. Expect rough edges: see [Known issues](#known-issues). Reports and pull requests are welcome, in English or Spanish ([CONTRIBUTING.md](CONTRIBUTING.md)). Not affiliated with Blizzard Entertainment.

## Screenshots

**In a dungeon: each objective with its count, and the boss to kill**

<img src="docs/images/dungeon-window.png" width="615" alt="The window inside Scarlet Monastery, dungeon 1 of 4: the quest Into The Scarlet Monastery with its four bosses, Herod already slain, and a magnifier next to the others. Next to it, the game's 3D model of High Inquisitor Whitemane, with Kill">

| The arrow, with the distance | On the minimap, like other addons' buttons |
|---|---|
| ![The arrow pointing at the next step, 1.9 km away](docs/images/arrow.png) | ![The TrailMate button with the paw on the edge of the minimap](docs/images/minimap-button.png) |
| **On a trip: the hearthstone first** | **The button to use it, under the arrow** |
| ![The step window on a trip to Stranglethorn Vale: use your hearthstone, then walk](docs/images/trip-window.png) | ![The hearthstone button under the arrow's text](docs/images/hearthstone-button.png) |

**Flying: the flight master to pick, circled in gold**

<img src="docs/images/flight-map.jpg" width="400" alt="The game's flight map of Kalimdor with the routes from Orgrimmar and a gold ring around the flight master of Shadowprey Village, in Desolace">

## What it does today

| Feature | How |
|---|---|
| Quest guides | 78 guides for both factions, from level 1 to 60, built into the addon (`/tm guide`). It picks the one for your level and race, and moves to the next when you finish. Every step is pick up, do or turn in, with the place of the quest giver, the objective or the turn-in. Optional quests are marked. Data sources are listed below. |
| A route from your quest log | Without a guide, `/tm questlog` sorts your quests by level like the game colours them, picks **one zone** to work in, and routes it nearest first. It says what to leave for now (too hard, group or elite), what to consider abandoning and which zones come later. |
| Choose your step | The window lists the next steps; click one (or `/tm pick 3`) to do it first. Steps tick themselves off from game events. |
| Arrow | TrailMate's own arrow points at the current step with the distance, using your facing, and changes colour as you turn away from it. When a step needs an item (your hearthstone, a quest item), a button to use it appears next to the arrow and in the window. |
| Step preview | A magnifier next to the current step: hover it (or the step) to see who the step is about, as the game's 3D model, with what to do: the quest giver to talk to or hand in to, the creature to kill or the one that drops the item. Objects (a chest, a plant) show their name only. Click the magnifier to keep the preview next to the window (`/tm preview on`). |
| Map marks | A purple pin on the minimap with its tip on the target, so the game's quest marks underneath stay visible; when the target is off the minimap, a small purple arrow on its edge. The same pin on the world map. |
| Dotted path | On the world map, dots along the way to the target, like a walked route. TrailMate learns the paths you walk (`/tm trail`) and the arrow follows them, so it goes round walls and up ramps instead of straight through a city. The addon can ship walked paths through the capitals; none are included yet. |
| Arriving somewhere new | Reaching a quest hub (for example Grom'gol), it first lists the quests to pick up there and offers to set your hearthstone. |
| Dungeons by level | `/tm dungeon` lists the dungeons that suit your level and faction, with the level of their enemies in Forever and how many quests to pick up before going in. `/tm dungeon 2` plans one: the quest givers first, then the entrance (the nearest one when there are two), then the hand-ins; afterwards you are back on your guide. Inside, the window lists what is left of each quest (its objectives as the game words them, with the count), and a magnifier next to each creature to kill shows it. |
| Your group's dungeon | List a group in the game's group finder, or sign up for one, and a bar under the window offers the way to that dungeon; your guide waits until you click it. The arrow goes to the entrance (by flight when quicker) and the window lists the dungeon's quests you can still pick up, with where: click one to get it on the way. `/tm dungeon go 2` does the same for a dungeon of the list. |
| Class quests | The quests of your class and race (totems, pets, forms, stances, mounts...) as side quests. At each new level, and when you log in, TrailMate says which ones you can pick up now, once each. `/tm class` lists them with who gives them and where (one per quest, from the nearest trainer) and the next level that opens more; `/tm class 1` takes you to the quest giver, then to hand it in, and back to your guide. Levels 1 to 59. |
| Talents | Next to the game's talent window: templates per class (for hunters, a 31/16/4 leveling build and one per tree). Hovering a template shows a small picture of the three trees with the level each talent is taken at. The next talent glows in the game's window, and every talent still to come is labelled with its level. |
| Reminders | A bar at the top of the window when your bags are full (go and sell), when you level up (visit the trainer) and when you have a talent point. Each one has a button that points the arrow at the right place. |
| Trainer advice | When you open a class trainer: a numbered list with *learn*, *skip* or *later* for each spell, and the reason. Ignore a spell once (`/tm ignore 3`) and it is never recommended again, in any rank. Keeps a gold reserve you choose. |
| Vendor advice | When you open a vendor: what to sell (and roughly for how much), what to keep, and what is worth the auction house. |
| Leveling strategy | `/tm strategy` lists the zones that suit your level, each marked *easy*, *normal* or *hard*. Pick one (`/tm zone 2`) or let TrailMate choose (`/tm zone auto`). |
| Travel planner | The quickest way to a zone, comparing walking, flights you have learned, your hearthstone when it is ready, and ships or zeppelins across continents (Orgrimmar to Grom'gol, for example). |
| Learns as you play | Its own atlas, shared by your characters: quest givers, turn-ins, trainers, vendors, innkeepers and flight masters, from what the game showed you. |
| Companion chat | `/tm chat` opens a small window to talk to your AI companion about your character. Your question goes with your current state (level, zone, plan, quest log, next talent), never names. It needs the bridge program running on your PC (see below). The companion has no tools: it only answers. |
| Companion icon | The icon is a round badge with a gold ring, a white paw print and a winding trail. The trail takes the colour of your AI companion (`/tm companion claude` or `chatgpt`). |
| Self-test | `/tm test` checks everything that can be checked without you doing anything and writes PASS or FAIL lines to the Log tab, ready to copy. It changes nothing. |
| Panel and log | `/tm` or the minimap button opens a panel with Route, Zones, Trainer, Bags and Log tabs. Everything TrailMate says is kept in the log, which you can select and copy. |

The addon speaks your game's language: English and Spanish (the languages it is tested in), and German, French, Italian, Portuguese (Brazil), Russian, Korean and Chinese (simplified and traditional), translated with AI: corrections are welcome (see [CONTRIBUTING.md](CONTRIBUTING.md)). Quest and NPC names come from the game itself; the guides' own notes stay in English.

## Install

1. Download `TrailMate-<version>.zip` from the latest [release](https://github.com/zxxdev/TrailMate/releases) and unzip it into `World of Warcraft/_forever_/Interface/AddOns/` (you get a `TrailMate` folder there). What changed in each version is in [CHANGELOG.md](CHANGELOG.md).
2. Restart the game (after an update with new pictures, `/reload` is not enough).
3. Click the TrailMate button on the minimap, or type `/tm`. `/tm help` lists the commands; English and Spanish both work (`/tm guide` or `/tm guía`).

### The companion chat (optional)

The addon cannot reach the internet, so a small program on your PC, `trailmate-bridge`, carries the messages. It reads the questions the game saves in its key bindings file and writes the answers into small inbox addons. How and why is in [ADR 0001](docs/adr/0001-companion-bridge.md); the idea comes from [Witchcraft](https://github.com/Geraldlol/witchcraft).

0. Download `trailmate-bridge.exe` from the same [release](https://github.com/zxxdev/TrailMate/releases) (built by CI from this repository).
1. Sign in once to Claude Code in a terminal (`claude`), with your own account.
2. Make the inboxes, then restart the game:
   `trailmate-bridge init --game "C:\Program Files (x86)\World of Warcraft\_forever_"`
3. While you play, keep it running:
   `trailmate-bridge run --game "C:\Program Files (x86)\World of Warcraft\_forever_"`
   Add `--companion echo` to check the link without asking a model.
4. In the game, once: `/tm chat local`. While key bindings sync with Blizzard's servers, the game does not write them on your PC, so the bridge sees nothing. `/tm chat sync` turns syncing back on.
5. `/tm chat` and write. `/tm chat diag` shows what each key holds if something is stuck.

The chat uses the keys `Ctrl+Alt+Shift+F1` to `F8` while a message goes out, and frees them afterwards. It never touches a key you use.

## Commands

| Command | What it does |
|---|---|
| `/tm guide [number\|next\|auto\|off]` · `/tm guía` | List the guides, choose one, go to the next, let TrailMate choose, or plan from your quest log |
| `/tm chat [question]` | Talk to your AI companion (needs `trailmate-bridge` on your PC) |
| `/tm dungeon [number]` · `/tm mazmorra` | Dungeons for your level, or a plan for one (quests first, then the entrance) |
| `/tm dungeon go [number]` · `/tm mazmorra ir` | The way to your group's dungeon (or to one of the list), with its quests to pick up on the way; the guide waits |
| `/tm class [number]` · `/tm clase` | Class quests you can pick up now, or go for one |
| `/tm questlog` · `/tm diario` | Build a plan from your quest log |
| `/tm pick <n>` · `/tm elegir` | Do step n of the list now |
| `/tm skip` · `/tm salta` | Skip the current step |
| `/tm done` · `/tm hecho` | Mark the current step as done |
| `/tm undo` · `/tm deshaz` | Undo the last mark |
| `/tm talents` · `/tm talentos` | Open your talents and say the next one |
| `/tm trainer` · `/tm instructor` | Advice at the open trainer |
| `/tm ignore <n\|name>` · `/tm ignorar` | Never recommend that spell again (all ranks) |
| `/tm learned <n\|name>` · `/tm aprendido` | Stop reminding a spell you already have |
| `/tm unignore <name>` · `/tm recuperar` | Recommend an ignored spell again |
| `/tm ignored` · `/tm ignorados` | List ignored spells |
| `/tm vendor` · `/tm vender` | What to sell, keep or auction |
| `/tm find trainer\|vendor\|repair\|flight` · `/tm buscar instructor\|vendedor\|reparar\|vuelo` | Arrow to the nearest one TrailMate has seen |
| `/tm plan` | Arrow back to the plan |
| `/tm strategy` · `/tm estrategia` | Best zones for your level, with difficulty |
| `/tm zone <n>\|auto` · `/tm zona` | Choose the zone to level in, or let TrailMate choose |
| `/tm trail on\|off\|show\|export\|clear` · `/tm rastro` | Learn the paths you walk and follow them |
| `/tm arrow on\|off` · `/tm flecha si\|no` | Show or hide the arrow |
| `/tm companion claude\|chatgpt\|none` · `/tm compañero` | Icon colour of your AI companion |
| `/tm status` · `/tm estado` | Character summary |
| `/tm tracking on\|off` · `/tm rastreos si\|no` | Learn or skip hunter tracking spells |
| `/tm reserve <gold>` · `/tm reserva <oro>` | Gold the trainer advice never spends |
| `/tm auto on\|off` | Rebuild the plan by itself when it ends |
| `/tm show` / `/tm hide` | Show or hide the window |
| `/tm minimap` | Show or hide the minimap button |
| `/tm options` | TrailMate's page in Esc > Options > AddOns |
| `/tm clear` · `/tm borrar` | Remove the plan |
| `/tm preview on\|off` · `/tm vista si\|no` | Keep the step preview shown next to the window, or only on hover |
| `/tm perf` · `/tm rendimiento` | Measure for a minute what TrailMate costs (CPU and memory), written to the log |
| `/tm test` | Self-test, written to the log |
| `/tm diag` | What this client exposes, for bug reports (no personal data) |

## How it works

```mermaid
flowchart LR
  E[Game events] --> A[Adapter: game/]
  A -->|facts| C[Core: core/]
  D[Data: guides, dungeons, class quests, routes, hubs] --> C
  C -->|current step, advice| A
  A --> U[Window, arrow, map marks]
  A <-->|key bindings file, inbox addons| B[trailmate-bridge on the PC]
  B --> M[AI companion, no tools]
```

- `TrailMate/core/` is plain Lua 5.1 with no game API: the plan format and its validator, the step engine, the quest-log planner, the guides, talents, travel and path finding (Dijkstra over the walked dots), and the trainer and bag advisors. It is fully tested outside the game.
- `TrailMate/game/` is a thin adapter: it reads the game, turns events into facts and draws the window, the arrow and the map marks. Every game function is feature-detected, because this client is new.
- `TrailMate/data/` is generated by the scripts in `tools/` and never edited by hand.
- A plan is **pure data** and is validated every time it is loaded, so a plan can never carry code.

## Data sources

- The quest guides follow the order of the community leveling guides for Forever written for [Guidelime](https://github.com/max-ri/Guidelime) (the TUGs guides). All 1777 quests they use were checked against Wowhead's Forever database: the three it does not have are left out.
- Quest giver, objective and turn-in places come from the quest database of [Questie](https://github.com/Questie/Questie) for Forever. TrailMate takes the most central spawn of each NPC or object.
- The 3D model of each quest object (a chest, an urn) joins two sources: its appearance from the game object table of [cMaNGOS classic-db](https://github.com/cmangos/classic-db), and that appearance's model file from Forever's own client data, read on [wago.tools](https://wago.tools).
- Dungeon entrances (in Forever's coordinates), the level of the enemies inside and the dungeon quests come from the same database; `tools/build_dungeons.lua` writes `TrailMate/data/Dungeons.lua`. A dungeon's range runs from the level most of its enemies have to its strongest boss.
- Class quests are the database's quests for exactly one class, up to level 59; `tools/build_class_quests.lua` writes `TrailMate/data/ClassQuests.lua`. Each quest it picks (`--ids` lists them) was checked against Wowhead's Forever database on 2026-11-22: the one it does not have is left out, with a note in the builder.
- `tools/build_guides.lua` turns both into `TrailMate/data/Guides.lua`. When TrailMate sees a quest giver in the game, the place it saw wins.

## Development

The addon requires Lua 5.1 and LuaRocks; the bridge, Go (no other dependencies).

```bash
luarocks install --local busted 2.3.0-1
luarocks install --local luacheck 1.2.0-1
luacheck .
busted
cd bridge && go vet ./... && go test ./...
```

The pictures are drawn by code, so they can be checked by tests and rebuilt at any time:

```bash
lua tools/make_arrow.lua   # media/Arrow.tga: the arrow, 128 angles
lua tools/make_icon.lua    # media/Icon*.tga: the badge with the paw, one per companion
lua tools/make_pin.lua     # media/Pin.tga: the map pin
lua tools/make_ring.lua    # media/Ring.tga, Glow.tga: the flight map's mark
lua tools/make_chevron.lua # media/Chevron.tga, ChevronGlow.tga: the chevrons under the flight map's notice and their glow
```

## Roadmap

- TrailMate deciding by itself what to do next (the quest database, your quest log and the AI companion), with the guides as optional help.
- More companions (ChatGPT through its own CLI), and the companion proposing plans as validated data.
- Measured accuracy and cost of the advice.

## Known issues

Seen in the game; each one has an issue on GitHub.

- **The arrow follows an old walked path.** After leaving a place, it can keep following the dots recorded on the way in, and the way back looks odd.
- **Quest areas.** For a quest done in a large area, the arrow points at the area's middle: moving a little inside the area asks you to go back to the middle. When the same quest can be done in another area, the arrow still points at the first one.
- **Choosing another step does not stick.** Picking a different quest in the window (or `/tm pick`) is soon taken back by the plan's own order, even when you stand next to the quest you chose.
- **The companion chat is not confirmed end to end.** The question reaches the bridge (with `/tm chat local`); the answer through the inbox addons still has to be seen working in the game.

## Limitations

- Arrival at a place is approximate: zones have different sizes and the radius is in map units.
- Guide positions are the central spawn of each NPC; a few steps have no place yet and show only their text.
- No walked paths ship yet: until you walk a path once, the arrow points straight at the target.
- On WoW Forever the game does not tell addons about quests you have not picked up yet, nor where quest objectives are: guides and the atlas fill that gap.
- The vendor advice uses item level as a rough guide for gear, not stats.
- Your group's dungeon: The Stockade has no activity in Forever's group finder, and Forever's new dungeons (Hall of Thanes, City of Dalaran, The Drowned City and the rest) are not in TrailMate's data yet, so a group for them is not offered. `/tm dungeon go` still works for The Stockade.

## Related work

[Azeroth Companion](https://github.com/nardo86/azeroth-companion) (MIT) pioneered the addon-plus-desktop-app pattern for in-game AI chat. [Witchcraft](https://github.com/Geraldlol/witchcraft) (MIT) found how to carry messages both ways without a reload on this client; TrailMate's bridge takes that idea with its own code and gives the model no tools. TrailMate is a coach first, and works without any AI.

## Thanks in the game

TrailMate is free. If it helps you level and you want to say thanks in the game, gold or items by mail are welcome: **Zeus Volkanov**, Horde, on the Europe server of WoW Forever.

## License

[MIT](LICENSE).
