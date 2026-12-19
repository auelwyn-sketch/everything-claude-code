# Vendored libraries (pinned)

These libraries are copied into the project on purpose, so every person, Claude session or other AI model
working on the game has the exact same code, even offline. Rojo syncs them into Studio.

**Never edit files in `Packages/` or `ServerPackages/`.** To update a library, copy the new version
from its repo over the old files, update this table, and test in Studio.

| Library | Version | Commit | Source | In project | Synced to | License |
|---|---|---|---|---|---|---|
| ProfileStore | 1.0.3 | `45c9847cbcf1` | https://github.com/MadStudioRoblox/ProfileStore (`ProfileStore.luau`) | `ServerPackages/ProfileStore.luau` | ServerScriptService.ServerPackages.ProfileStore | Apache-2.0 |
| Cmdr | 1.13.1 | `ba4f0ffed0c3` | https://github.com/evaera/Cmdr (`Cmdr/`) | `ServerPackages/Cmdr/` | ServerScriptService.ServerPackages.Cmdr | MIT |
| Signal | 2.0.3 | `5437776752da` | https://github.com/Sleitnick/RbxUtil (`modules/signal`) | `Packages/Signal/` | ReplicatedStorage.Packages.Signal | MIT |
| Trove | 1.8.0 | same | https://github.com/Sleitnick/RbxUtil (`modules/trove`) | `Packages/Trove/` | ReplicatedStorage.Packages.Trove | MIT |
| Shake | 1.1.0 | same | https://github.com/Sleitnick/RbxUtil (`modules/shake`) | `Packages/Shake/` | ReplicatedStorage.Packages.Shake | MIT |
| Iris | 2.5.1 | `1043909bccf0` | https://github.com/SirMallard/Iris (`lib/`) | `Packages/Iris/` | ReplicatedStorage.Packages.Iris | MIT |

License texts: `licenses/`.

Notes:
- **Iris is for Studio debugging only** (economy tuning panel). It uses a few Roblox-hosted icon/font asset IDs,
  which is the only exception to the "no external assets" rule, and it must never be shown to live players.
- **Cmdr** must only give admin commands to the owner/admins (checked in a server hook).
- Libraries looked at and *not* vendored (Lapis, DocumentService, Blink, Zap, Vide, Fusion, TopbarPlus, ZonePlus,
  jecs, GameAnalytics, Knit): see GAME_PLAN.md §12.
