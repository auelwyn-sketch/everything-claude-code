# Steal a Relic — instructions for Claude and any AI model working on this project

**Read `GAME_PLAN.md` first.** It is the locked design: economy numbers, features, monetization, compliance,
build order and the researched libraries. If a change contradicts it, update the plan (with the user's OK) first.

## What this is
An original Roblox conveyor-heist idle tycoon in Luau, synced into Roblox Studio with Rojo.
The user builds it step by step with Claude and tests each step in Studio before moving on.

## Current status
- Done: design locked (GAME_PLAN.md), project skeleton, pinned libraries, Step 0 sync check (`src/server/Main.server.luau`).
- Next: **Step 0 on the user's PC** (install tools, `rojo serve`, see "Step 0 OK" in Output), then **Step 1a**.
- Update this section at the end of every step.

## Hard rules
1. Every Luau file starts with `--!strict`, uses type annotations and modern APIs (`task.*`, `workspace:GetServerTimeNow()`, CollectionService, TweenService, ProximityPrompt). No deprecated APIs (`wait`, `spawn`, `delay`).
2. **Server-authoritative.** Server owns cash, inventory, pedestals, spawns, shields, steals, hits, mutations, saves. Client sends intent only. Rate-limit remotes (5/s), type-check every argument, distance-check actions (18 studs; conveyor +4).
3. **No external asset IDs** (Mesh/Decal/Image/Sound) in game code. Build everything from Parts, materials, Beams, Particles, Highlights, UI instances. Sounds go through `SoundManager`, which must never error on missing IDs. Only exception: Iris (Studio debug only).
4. **No placeholders**: no `TODO`, no stubs, no half-finished functions. Each file delivered complete.
5. **Small steps.** Never deliver a whole phase in one go. One step (see GAME_PLAN §11) at a time, each ending with a short Studio test checklist.
6. **Roblox rules**: no paid random items, correct `ProcessReceipt` (check not already granted → grant → save → return `PurchaseGranted`), PolicyService checks, TextService filtering for any player text, all-ages content.
7. Product/GamePass IDs live in `Config` and default to `0`; `Config.DEBUG_ALLOW_FREE_PASSES` works in Studio only (`RunService:IsStudio()`).

## Layout (Rojo, see `default.project.json`)
| Folder | Synced to | Contents |
|---|---|---|
| `src/shared/` | ReplicatedStorage.Shared | Config, Types, Format, Remotes, Relic shapes |
| `src/server/` | ServerScriptService.Server | `Main.server.luau` + services (ModuleScripts) |
| `src/client/` | StarterPlayer.StarterPlayerScripts.Client | `ClientMain.client.luau` + controllers |
| `Packages/` | ReplicatedStorage.Packages | Signal, Trove, Shake, Iris (vendored, read-only) |
| `ServerPackages/` | ServerScriptService.ServerPackages | ProfileStore, Cmdr (vendored, read-only) |
| `tools/sim/` | (not synced) | Economy simulator, run with Lune |

File naming: `*.server.luau` = Script, `*.client.luau` = LocalScript, `*.luau` = ModuleScript.

## Libraries (pinned, see `VENDOR.md`)
```lua
local Packages = game:GetService("ReplicatedStorage").Packages
local Signal = require(Packages.Signal)   -- events between modules
local Trove = require(Packages.Trove)     -- cleanup of connections/instances
local Shake = require(Packages.Shake)     -- camera shake (client)
local Iris = require(Packages.Iris)       -- Studio-only debug panel
local ServerPackages = game:GetService("ServerScriptService").ServerPackages
local ProfileStore = require(ServerPackages.ProfileStore) -- session-locked player data
local Cmdr = require(ServerPackages.Cmdr)                 -- admin/test commands
```
Never edit vendored code. Docs: ProfileStore https://madstudioroblox.github.io/ProfileStore/ ·
Cmdr https://eryn.io/Cmdr/ · RbxUtil https://sleitnick.github.io/RbxUtil/ · Iris https://sirmallard.github.io/Iris/

## Tools (pinned in `rokit.toml`)
```
rokit install          # installs rojo, stylua, selene, lune, luau-lsp at the pinned versions
rojo serve             # live sync into Studio (Rojo plugin 7.8.x must be installed in Studio)
rojo build -o build.rbxlx
stylua src             # format
selene src             # lint
lune run tools/sim/<script>   # economy simulator
```
Before handing over code: `stylua --check src` and `selene src` must pass, and `rojo build` must succeed.

## Where this project lives
For now it is the `steal-a-relic/` folder of the `everything-claude-code` repo (branch `claude/practical-knuth-ai7c8a`).
The plan is to move it into its own private `steal-a-relic` repo; copy this whole folder when that happens.
