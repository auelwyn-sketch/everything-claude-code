# Steal a Relic — Final Game Plan (v1.0)

> Locked on 2026-12-19. Building starts 2026-12-20, step by step, testing in Roblox Studio after every step.
> This file is the source of truth. When a decision changes, update it here first.

---

## 1. Vision

An original **conveyor-heist idle tycoon**. Buy glowing Relics off a shared conveyor, let them earn
cash in your vault, defend your vault with a laser shield, and raid other players' vaults when their
shield is down.

**Design goal:** a game that is fun enough that players *want* to come back. That is exactly what
Roblox's discovery system rewards: session length, D1/D7 retention, return rate, and spend per player.

**Targets for the soft launch:** D1 retention ≥ 25 %, D7 ≥ 8 %, average session ≥ 15 min,
1–3 % of players paying.

---

## 2. Locked decisions

| Area | Decision |
|---|---|
| Workflow | **Rojo**, synced from a new **private GitHub repo** (`steal-a-relic`). Copy-paste into Studio is the fallback. |
| Language | Luau, `--!strict` in every file, server-authoritative |
| Art | Everything built in code (Parts, Neon, ForceField, Beams, Particles, Highlights). No external asset IDs. |
| Server size | **8 players / 8 vaults** (4 on each side of the conveyor) |
| Platform | **Mobile first**: big tap targets, one-thumb play, low-end performance budget |
| Audience | **All ages**. Maturity label "Minimal". Cartoon knockback only. Text chat not needed to play. |
| Languages | Roblox auto-translation on; all UI strings kept in one place so they translate cleanly |
| Paid random items | **None.** Live odds always visible in the Relic Index. |
| Solo testing | Bot vaults fill every empty vault slot (in Studio *and* in low-population live servers) |

---

## 3. Core loops

### 30-second loop
1. Relics spawn every **3.5 s** at the Spawn Portal and ride the conveyor for ~22 s to the Despawn Vortex.
   Each shows name, rarity color, mutation, cost and income.
2. **Buy** with a ProximityPrompt (E / tap). The Relic flies to a free pedestal in your vault.
3. Income piles up on your **Collect Pad**. Step on it to collect (floating `+$X` popups).
4. Step on the **Lock Pad** to raise the laser shield (60 s base). Only intruders are blocked.
5. **Raid**: hold the prompt for 1.5 s on a Relic in an unshielded rival vault, then carry it home.

### Heist rules
- Carrying: −25 % WalkSpeed, a red alarm beam visible across the map, the Relic floats above your head.
- **One Relic carried at a time.** **20 s steal cooldown.**
- The victim gets a red HUD alert and can chase the thief. Knocking the thief out (4 bat hits) drops the Relic on the ground (see §3c).
- Crossing your own vault threshold = the Relic is yours (it needs a free pedestal; otherwise the steal is blocked up front).
- **New-player immunity**: you can't be robbed for your first 10 min of play or until Rebirth 1.
- Players can't steal from anyone **3+ rebirths below** themselves.
- **Revenge**: the thief's vault is marked for the victim for 3 min. Stealing back pays a **2x cash bonus**.

### 5-minute loop: Surge Events (every 180 s, lasting 60 s)
| Event | Chance | Effect | Unlocks mutation |
|---|---|---|---|
| Solar Flare | 40 % | 2x conveyor luck, golden sky | Golden 3x |
| Ion Storm | 30 % | Lightning flashes | Overcharged 5x |
| Void Eclipse | 20 % | Purple sky, embers | Cosmic 10x |
| Glitch Singularity | 10 % | 3x luck, guaranteed Mythic+ spawn | Glitched 25x |

- Outside events only **Golden** can roll (5 %). During an event its own mutation rolls at **35 %**.
- **Personal luck** (upgrade) = a bonus mutation roll **when you buy** (5 % + 1.5 % per level).
  Server luck changes what spawns.

### Multi-day loop
- **Offline earnings**: 40 % of $/s, capped at 12 h, with a "Welcome back!" claim screen.
- **Rebirth**, **Relic Index**, **Fusion**, **daily streak**, **daily quests**, **playtime gifts** (see §6).

---

## 3b. What we do better than the competition (anti-boredom)

Research on 2026-12-19 (Reddit r/StealAnEggRoblox and r/stealabrainrot, rasdev's clone analysis):
- **Clones die.** Steal an Egg keeps ~92 % of its genre's players; its 95 clones share ~60K CCU and half have
  under 100 players. The best "twist" clone (Break and Steal an Egg) peaked at ~400K CCU, then fell 84 % once
  the twist got old. → We need a **real gameplay difference** and a **never-missed weekly update**.
- **Top reasons players quit:** cheaters/scripts (incl. "radar" cheats), owners gifting items to favourites,
  a mid-game wall (events locked behind huge numbers), rubber-banding/freezing while carrying, getting robbed while
  the game is still loading on a phone, losing a specific item needed to rebirth, "advertised ≠ received",
  toxic public servers, and "copy-paste slop".

### Our differences (all part of v1.0)
| # | Problem in other games | What Steal a Relic does |
|---|---|---|
| 1 | Heists are just "run and grab" | **Relic Powers**: Relics give abilities, and the rarer the Relic, the stronger the ability. Equip one as your **Charm**. Get knocked out while holding Relics and they **drop on the ground** for anyone to grab. Full rules in §3c. |
| 2 | Bases are passive; defense = one shield | **Vault Traps** (3 slots, bought with cash, upgradeable): Laser Tripwire (alarm + reveals thief), Slime Pad (slows), Spring Pad (launches intruders out). Raiding becomes skill; defense becomes creative. Bots use traps too. |
| 3 | Robbed while the game is still loading | **Loading shield**: your vault is shielded until your client reports it's loaded, plus 60 s. |
| 4 | Lost the item needed to rebirth | Rebirth only ever costs **cash**, never a specific Relic. A stolen Relic leaves a **Relic Echo** on its pedestal that pays 50 % of its income for 5 min (softens the loss). |
| 5 | Kids who hate being robbed quit | **Safe Mode** toggle in the plaza: can't steal or be stolen from, −25 % income, 10 min cooldown to switch. Everyone can play their way. |
| 6 | Mid-game wall, events behind huge numbers | Event rewards and entry costs **scale with your own income**, never fixed giant numbers. **Underdog luck**: the lowest earner in a server gets +20 % luck. |
| 7 | Cheaters and radar scripts | Server-authoritative everything; the client never receives other servers' data; server speed/position checks while carrying; flagged players are left off leaderboards. |
| 8 | Owners gifting favourites | Public rule: **devs never give items to individual players.** All giveaways are server-wide and equal for everyone present. |
| 9 | Rubber-banding/freezing while carrying | No hard teleport-back on small mismatches; speed checks use a tolerance and only act on clear cheating. |
| 10 | "Advertised ≠ received" | Every boost shows its exact effect, and the Index shows the live odds with all your boosts applied. |
| 11 | Missed Saturday updates | Weekly update every Saturday, **never skipped**: 4 updates finished before launch as a buffer. |
| 12 | "Copy-paste slop" look | Own visual identity: neon vault-heist style built in code, our own Relic designs and names. Store/thumbnail lead with the twist ("Powers + Traps"), not just "Steal a ___". |

These add work mainly to Step 2a (Powers, Traps, Echo, loading shield) and Step 3a (Safe Mode, Underdog luck,
scaled events). The build order in §11 includes them.

---

## 3c. Relic Powers & Knockouts

**Idea:** Relics aren't only income. They give you abilities, rarer means stronger, and holding one outside
your vault is a risk: if you're knocked out, it drops and anyone can take it.

### Charm (your equipped Relic)
- Equip **one** Relic from your pedestals as your Charm. While equipped it **leaves its pedestal and earns no
  income**: power vs. money is the player's choice.
- A stolen Relic you're carrying also gives you its power until you bring it home.

### Power strength by rarity
| Tier | Strength | Cooldown | Extra |
|---|---|---|---|
| Common | 1.0x | 20 s | |
| Uncommon | 1.25x | 18 s | |
| Rare | 1.5x | 16 s | |
| Epic | 2.0x | 14 s | |
| Legendary | 2.5x | 12 s | Unlocks its **Ultimate** (60 s cooldown) |
| Mythic | 3.0x | 10 s | Ultimate |
| Celestial | 4.0x | 8 s | Ultimate + a visible aura (status symbol) |

Mutations add strength: Golden +10 %, Overcharged +20 %, Cosmic +30 %, Glitched +50 %.

### The 5 powers (values at 1.0x)
| Power | Ability | Ultimate (Legendary+) |
|---|---|---|
| Frost | Chasers within 12 studs slowed 30 % for 3 s | Freeze nearby chasers for 1.5 s |
| Spark | Next bat hit does +50 % damage | Chain lightning hits 2 more players |
| Phase | 15-stud dash | 2 s of invisibility (the alarm beam stays visible) |
| Echo | Drops a decoy of you for 4 s | 3 decoys running different ways |
| Guardian | Passive: your Vault Traps +20 % strength | Your shield gains +15 s once per raid |

Each of the 21 Relics gets one power in Config (spread so every tier has several).

### Health & knockouts
- Everyone has **100 HP** (shown as hearts). The Shock Bat does 25 damage (4 hits = knockout); HP regenerates
  10/s after 4 s without damage.
- **Knockout** = cartoon effect (spinning stars, puff of smoke), 3 s, then you reappear at your own vault.
  No blood, no "kill" wording anywhere.
- **On knockout, every Relic you hold drops on the spot**: the stolen Relic you carry *and* your Charm.

### Dropped Relics
- Dropped Relics float above the ground with a glowing beam in their rarity color, plus a countdown.
- **Anyone can pick it up** (hold the prompt 0.5 s), except players in Safe Mode.
  - Its **owner** picks it up → it flies straight back to their pedestal.
  - **Anyone else** picks it up → they're now carrying it (normal carry rules: slowed, alarm beam) and must get
    it to their own vault.
- Nobody picks it up within **30 s** → it returns to its owner's pedestal.
- If it lands somewhere unreachable or falls off the map → it returns to its owner right away.
- The knocked-out player can't grab it back in the first 2 s after reappearing.

### Protections (so it's exciting, not cruel)
- **Inside your own vault you can't be knocked out**: home advantage for defenders.
- **New-player immunity and Safe Mode**: you can't be hit, and your Charm never drops.
- Only one stolen Relic can be carried at a time (unchanged), so a knockout drops at most 2 Relics.
- Server-authoritative: the server tracks HP, hits (distance + cooldown checked) and every dropped Relic.

---

## 3d. Forge, Runes & Relic Ward (progression + Robux)

Three systems built on Relic Powers (§3c). Rules for all three: **no random outcomes for Robux**, everything
paid is also **earnable for free**, and paid protection is **visible** to other players.

### Forge (smithing)
- Enhance a Relic from **+1 to +10** at the Forge in the plaza. Each level: **+5 % income and +4 % power strength**.
- Costs cash + **Relic Dust** (from Fusion, scrapping duplicates, quests and events).
- **Success is guaranteed**: no fail chance, no "protection scrolls". Higher levels take longer
  (+1 = 30 s … +10 = 4 h). Up to 2 Forge slots (2nd slot unlocks at Rebirth 2).
- Enhanced Relics show a **"+N" tag** above them, which makes them prized steal targets.
- If a forged Relic is stolen or lost, the forge levels go with it, but the old owner gets **50 % of the Dust** back.

### Runes (spells on Relics)
- Every Relic has **1 Rune socket**; reaching Forge +5 opens a **2nd socket**.
- Runes (fixed effects):
  | Rune | Effect |
  |---|---|
  | Swiftness | +10 % walk speed while the Relic is your Charm or being carried |
  | Greed | +15 % income on its pedestal |
  | Thorns | Anyone who hits you takes 5 damage per hit |
  | Recall | If dropped, returns to its owner after 10 s instead of 30 s |
  | Focus | −20 % power cooldown |
  | Fortify | +20 HP while it's your Charm |
- Runes are crafted from Dust + event materials, or come from quests/events.
- **Runes are soulbound**: if the Relic is stolen or lost, its Runes go back to the owner's Rune inventory,
  so nobody ever loses something they paid for.

### Relic Ward ("keep inventory")
- While a Ward is active, **your Charm doesn't drop** when you're knocked out.
- A **stolen Relic you're carrying still drops** (otherwise thieves couldn't be stopped).
- Wards last **15 min**, at most 30 min active, and show a visible gold ring around you.
- Free sources: day 3 of the login streak, playtime gifts, some quests.

### Emergency Lock
- Instantly re-raises your vault shield for 60 s. **10 min cooldown**, and only while nobody is inside your vault
  carrying something. Free players still have the normal Lock Pad.

---

## 4. Economy (starting values: confirm with the simulator)

Payback time grows with tier: early game feels fast, late game feels earned.

| Tier | Color (RGB) | Weight | Cost | Payback | Income/s |
|---|---|---|---|---|---|
| Common | 185,195,205 | 55 | $25 – $150 | 20 s | $1.2 – $7.5 |
| Uncommon | 85,220,115 | 25 | $400 – $1.5K | 35 s | $11 – $43 |
| Rare | 65,155,255 | 12 | $4K – $15K | 60 s | $67 – $250 |
| Epic | 175,80,255 | 5.5 | $40K – $150K | 2 min | $333 – $1.25K |
| Legendary | 255,190,40 | 2 | $500K – $2M | 4 min | $2.1K – $8.3K |
| Mythic | 255,55,95 | 0.45 | $7.5M – $30M | 8 min | $15.6K – $62.5K |
| Celestial | 0,255,245 | 0.05 | $150M – $600M | 15 min | $167K – $667K |

- **Luck formula** (Rare and up): `weight * (1 + (luck - 1) * tierFactor)`, tierFactor 0.5 (Rare) → 1.5 (Celestial), then normalize.
- **Income formula**: `base * mutation * rebirthMult * indexBonus * eventMult * passMult * friendBoost * groupBoost`
- **Start**: $100 + 1 free Common. 4 pedestals.
- **Pedestal slots 5–12**: `500 * 3.2^(k-5)`
- **Shield upgrade** (L1–10): +10 s per level, cost `1000 * 2.4^(L-1)`
- **Luck upgrade** (L1–10): +1.5 % bonus-mutation chance per level, cost `2500 * 2.8^(L-1)`
- **Rebirth N**: cost `250_000 * 5^(N-1)`. Gives +0.5x cash and +10 % luck per rebirth, +1 base pedestal every 2 rebirths (max 16).
- **Rebirth unlocks**: R1 Fusion · R2 Gear tier 2 · R3 second vault floor (+4 pedestals) · R5 Celestials appear on the conveyor.
- **Pacing targets** (checked with the simulator): first Rare ≈ 3 min, first Epic ≈ 8 min, Rebirth 1 ≈ 15–20 min.

### Relics (21, three per tier, each with its own procedural shape)
| Tier | Relics |
|---|---|
| Common | Rusty Prism · Quartz Cube · Pebble Orb |
| Uncommon | Emerald Seed · Jade Totem · Copper Gear |
| Rare | Cobalt Core · Frost Lantern · Tide Pearl |
| Epic | Nebula Shard · Storm Idol · Amethyst Mask |
| Legendary | Aether Crown · Sunforge Hammer · Phoenix Egg |
| Mythic | Chronos Eye · Wyrm Heart · Abyss Compass |
| Celestial | Singularity Heart · Galaxy Orb · Infinity Hourglass |

### Gear
Shock Bat (free, everyone gets one) · Speed Coil · Grapple Dash · Trap Mine (gear tier 2 unlocks at R2).

---

## 5. Map (built in code by `MapBuilder`)
- Central conveyor: ~200 studs long, 16 wide, neon guardrails, scrolling chevrons, Spawn Portal and Despawn Vortex.
- 8 vaults (4 per side) facing the belt: walls, wide archway, laser shield, Lock Pad, Collect Pad,
  2 rows of pedestals (locked slots visibly dim), owner sign (name, rebirths, $/s).
- Plaza at the spawn end: shop pad, rebirth pad, daily-reward pad, 2 leaderboards (Top Cash, Top Rebirths).
- Performance budget: aim for < 3,000 parts and few active particle emitters on low-end phones.

---

## 6. Retention features (all in v1.0)
1. **Tutorial (90 s)**: free Relic → arrow to the Collect Pad → lock the shield → a scripted bot steal you chase down with the Shock Bat.
2. **Playtime gifts** at 5 / 10 / 20 / 30 / 60 min of a session.
3. **7-day login streak** (day 7 = guaranteed Epic Relic).
4. **3 daily quests** (e.g. "Steal 1 Relic", "Collect $50K", "Buy 2 Rares").
5. **Fusion**: 3 identical Relics → 1 Relic with the next mutation level.
6. **Relic Index**: every Relic × mutation discovered. Finishing a tier = +10 % income forever.
7. **Friend boost**: +10 % cash per friend in the server (max +30 %).
8. **Group bonus**: +5 % cash for group members.
9. **Revenge** system (see heist rules).
10. **Server announcements** for Legendary+ buys and steals (social proof, hype).

### After launch (one update per week)
Week 1: limited weekly Relics · Week 2: Saturday "Grand Heist" event at a fixed time ·
Week 3: Reserved Spawn product · Week 4+: a season pass with free + premium tracks.

---

## 7. Monetization (v1.0)

Store shape is based on what the top games sell (checked 2026-12-19 via Roblox data): Steal An Egg sells only
2 passes (2x Money 299, 2x Growth 467), Steal a Brainrot only 3 (2x Money 299, VIP 375, Admin Commands 7,999).
Lesson: **few, strong passes**; most income comes from developer products.

### Game passes (5)
| Pass | Robux | Includes |
|---|---|---|
| 2x Cash | 299 | Doubles all income (genre-standard price) |
| VIP | 375 | Gold name tag, +20 s shield, VIP pad, **Remote Lock** (lock shield from anywhere), **Offline Vault+** (24 h cap, 75 %) |
| Auto-Collect | 199 | Cash goes straight to your balance |
| +4 Pedestals | 349 | Four extra pedestal slots |
| Event Master | 4,999 | Start a Surge event for the **whole server** every 30 min, gold server banner. Only positive effects for everyone; never targets or harms other players. |

### Developer products
| Product | Robux | Notes |
|---|---|---|
| Server Luck Boost (2x luck, 15 min, stacks) | 49 / 99 / 199 | Buyer named in a server banner. Expected top earner. |
| Starter Pack (Epic Relic + 30 min 2x cash + vault skin + 2 Wards) | 79 | One-time; shown after the tutorial |
| Cash Pack (10 / 30 / 120 min of current income) | 25 / 99 / 349 | Scales with progress, never useless |
| **Relic Ward** (15 min: your Charm doesn't drop) | 39 / 3 for 99 | Visible gold ring; carried stolen Relics still drop |
| **Emergency Lock** (vault shield +60 s now) | 25 | 10 min cooldown |
| **Forge Rush** (finish a forge job now) | 9 – 99 | Price scales with time left |
| **Dust Pack** | 49 / 149 / 399 | Fixed amounts |
| **Rune** (pick the exact Rune you want) | 99 each | Never random; soulbound |
| Cosmetics: carry trails, vault skins, Forge glow effects | 99 – 299 | Pure show-off, no balance risk |

### Free
| Perk | Notes |
|---|---|
| Premium perk (+10 % cash) | Increases Premium Payouts |

Every product ID defaults to `0`. `Config.DEBUG_ALLOW_FREE_PASSES` gives everything free in Studio only.

**Rules we hold ourselves to:** free players can reach everything; paying makes it faster, more visible,
or helps the whole server. No fake countdown "deals". A paid shield is never the only real defense.

---

## 8. Roblox compliance checklist
- [ ] `ProcessReceipt`: check the purchase hasn't been granted already → grant → save → *then* return `PurchaseGranted`. Keep the handler fast (Roblox re-polls receipts and monitors handlers; a broken handler gets products hidden outside the game).
- [ ] `PolicyService:GetPolicyInfoForPlayerAsync` checks (e.g. `ArePaidRandomItemsRestricted`) before showing anything that could count as random.
- [ ] No paid random items, no gambling, no links off Roblox, no fake timers.
- [ ] Filter any player-written text with `TextService` (v1.0 has none).
- [ ] Honest maturity questionnaire → "Minimal".
- [ ] No rewarded video ads at launch (they're 13+ only); revisit later.
- [ ] Studio "Access to API Services" on for testing saves; the game falls back to in-memory data when it's off.

---

## 9. Security
- Server owns cash, inventory, pedestals, spawns, shields, steals, hits, mutations, saves.
- Remotes: rate limit (5/s per player), validate type of every argument, never trust client prices/IDs.
- Distance checks: 18 studs (conveyor items: +4 studs for latency).
- **Session-locked saves** (ProfileStore) so items can't be duplicated by server hopping.
- Leaderboard Top Cash stored as `floor(log10(cash) * 1000)` (OrderedDataStore takes integers only).

---

## 10. Project structure (Rojo)
```
steal-a-relic/
  CLAUDE.md  AGENTS.md     instructions for any AI model working on the project
  GAME_PLAN.md  VENDOR.md  this plan · pinned library versions
  default.project.json  rokit.toml  selene.toml  stylua.toml
  Packages/        Signal, Trove, Shake, Iris         (vendored → ReplicatedStorage.Packages)
  ServerPackages/  ProfileStore, Cmdr                 (vendored → ServerScriptService.ServerPackages)
  src/shared/      Config, Types, Format, Remotes, Relics (shapes)
  src/server/      Main, MapBuilder, DataManager, EconomyService, ConveyorService, VaultService,
                   HeistService, EventService, MonetizationService, QuestService, BotService
  src/client/      ClientMain, HUDController, ShopUI, VFXController, SoundManager, TutorialController
  tools/sim/       economy simulator (runs with Lune, reads the same Config)
```
---

## 11. Build order (each step ends with a Studio test checklist)

| Step | Content | Test in Studio |
|---|---|---|
| **0** | ✅ Skeleton + pinned libraries done (2026-12-19). On the PC: install Rokit, `rokit install`, Rojo plugin, `rojo serve`. | "Step 0 OK" prints in Output |
| **1a** | Config, Types, Format, Remotes, MapBuilder, minimal Main + **economy simulator** | Arena builds itself; simulator prints pacing |
| **1b** | DataManager (ProfileStore), VaultService (shields, bots), EconomyService | Vault assigned, pads work, data saves/loads |
| **1c** | ConveyorService, ClientMain, HUDController, Tutorial | **Full core loop playable** |
| **2a** | HeistService: steal, carry, alarm, Shock Bat, immunity, revenge, **Relic Powers + Charm, HP & knockouts, dropped Relics, Vault Traps, Relic Echo, loading shield** | Steal from a bot (it uses traps and powers) and defend against one |
| **2b** | EventService, mutations, offline earnings, VFX, SoundManager | Events, welcome-back screen |
| **3a** | ShopUI (Gear / Upgrades / Traps / Rebirth / Index / Fusion), **Forge, Runes, Relic Ward**, rebirths, **Safe Mode, Underdog luck, income-scaled events** | Full progression |
| **3b** | MonetizationService, daily streak/quests, playtime gifts, leaderboards, mobile polish | Everything, also on phone emulation |
| **4** | Analytics funnels (AnalyticsService), icon + thumbnails, soft launch, tuning | Real players, real numbers |

---

## 12. Open-source resources (checked 2026-12-19)

All exist and were checked by cloning; "last commit" is the newest commit on the default branch that day.

### Use from day 1 (toolchain)
| Repo | Last commit | What it does for us |
|---|---|---|
| [rojo-rbx/rojo](https://github.com/rojo-rbx/rojo) | 2026-12-19 | Syncs files from the repo into Studio |
| [rojo-rbx/rokit](https://github.com/rojo-rbx/rokit) | 2026-09-27 | Installs and pins all the tools below with one command |
| [UpliftGames/wally](https://github.com/UpliftGames/wally) | 2026-10-12 | Package manager for Roblox libraries |
| [JohnnyMorganz/luau-lsp](https://github.com/JohnnyMorganz/luau-lsp) | 2026-12-15 | Autocomplete and type errors in VS Code (makes `--!strict` useful) |
| [JohnnyMorganz/StyLua](https://github.com/JohnnyMorganz/StyLua) | 2026-12-13 | Auto-formatter |
| [Kampfkarren/selene](https://github.com/Kampfkarren/selene) | 2026-11-30 | Linter: catches bugs before Studio does |
| [lune-org/lune](https://github.com/lune-org/lune) | 2026-11-30 | Runs Luau outside Roblox → our **economy simulator** |

### Libraries we use in the game (already copied into the project, see VENDOR.md)
| Repo | Last commit | Why |
|---|---|---|
| [MadStudioRoblox/ProfileStore](https://github.com/MadStudioRoblox/ProfileStore) | 2025-07-31 | Battle-tested session-locked saving (stops duplication). Its docs have a [developer products guide](https://madstudioroblox.github.io/ProfileStore/devproducts) we'll follow for safe receipts. |
| [Sleitnick/RbxUtil](https://github.com/Sleitnick/RbxUtil) | 2026-11-20 | Small proven utilities: Signal, Trove (cleanup), etc. |
| [evaera/Cmdr](https://github.com/evaera/Cmdr) | 2026-10-10 | Admin console: give cash, start events, spawn Relics while testing, run live events |
| [SirMallard/Iris](https://github.com/SirMallard/Iris) | 2026-10-19 | Debug panel to tune the economy live in Studio |

### Alternatives worth knowing (not adopted for v1.0)
| Repo | Last commit | Note |
|---|---|---|
| [nezuo/lapis](https://github.com/nezuo/lapis) | 2026-12-11 | Session-locked saving, more actively updated than ProfileStore; our backup choice |
| [anthony0br/DocumentService](https://github.com/anthony0br/DocumentService) | 2026-09-07 | Strictly typed, schema-based saving |
| [1Axen/blink](https://github.com/1Axen/blink) · [red-blox/zap](https://github.com/red-blox/zap) | 2026-09 · 2026-06 | Generated, compact networking. Only if bandwidth becomes a problem. |
| [centau/vide](https://github.com/centau/vide) · [dphfox/Fusion](https://github.com/dphfox/Fusion) | 2026-10 · 2026-02 | Reactive UI libraries if the plain UI code grows too big |
| [1ForeverHD/TopbarPlus](https://github.com/1ForeverHD/TopbarPlus) | 2026-11-14 | Topbar buttons (shop, settings) |
| [1ForeverHD/ZonePlus](https://github.com/1ForeverHD/ZonePlus) | 2024-02-02 | Zone detection; we'll do simple vault-threshold checks ourselves |
| [Ukendio/jecs](https://github.com/Ukendio/jecs) | 2026-12-04 | ECS for very large entity counts; not needed at our scale |
| [GameAnalytics/GA-SDK-ROBLOX](https://github.com/GameAnalytics/GA-SDK-ROBLOX) | 2026-10-07 | Extra analytics; start with Roblox's free built-in AnalyticsService |
| [Quenty/NevermoreEngine](https://github.com/Quenty/NevermoreEngine) | 2026-12-17 | Huge library collection; good to read, too heavy to adopt |
| [Sleitnick/Knit](https://github.com/Sleitnick/Knit) | 2024-07-31 | Popular framework, but no longer updated; we skip frameworks |

### Reference and learning
| Repo | Last commit | Why |
|---|---|---|
| [Roblox/creator-docs](https://github.com/Roblox/creator-docs) | 2026-12-19 | Official docs as source: monetization, ProcessReceipt, data stores, policy, analytics |
| [awesome-roblox/awesome-roblox](https://github.com/awesome-roblox/awesome-roblox) | 2026-12-16 | Main curated list of Roblox open source |
| [seaofvoices/awesome-luau](https://github.com/seaofvoices/awesome-luau) | 2025-12-16 | Curated list of Luau packages |
| [Roblox/place-ci-cd-demo](https://github.com/Roblox/place-ci-cd-demo) | 2024-09-17 | Official example: auto-publishing a place with Rojo + Open Cloud (later, for release automation) |
| [nonlooped/roblox-suite](https://github.com/nonlooped/roblox-suite) | 2026-12-12 | Third-party guide on game passes/dev products/subscriptions. Cross-check anything from it against the official docs. |

Not found: there is no well-known open-source game in this exact genre to copy from, which is fine:
our game is original, and we build it from these parts.

---

## 13. Ready for step 0
1. Roblox Studio with a place **published** to Roblox, Game Settings → Security → **Access to API Services: ON**.
2. VS Code + the **Rojo** extension, and the **Rojo plugin** in Studio.
3. GitHub account (Claude offers to create the private `steal-a-relic` repo).
4. Git installed on the PC.
