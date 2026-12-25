# Modestado — HOI4 mod notes

Hearts of Iron IV mod "Modestado" (local folder `mod-estado-top`, game version **1.20.2.1**).
It is a trimmed overlay of a larger mod (mostly derived from the workshop mod **Mod Manaura**, id `3826483252`),
so it overrides vanilla files by **same filename** and relies on files that live only in the mod.

**Manaura is a previous mod by the same author and a friend**, which they later replaced with this lighter
"Modestado" mod; code is reused from it. Because Manaura has a different map (provinces up to `15633`,
states up to `1819`, and Russian oblasts in state ids `1105`–`1127`), **do not copy Manaura blocks that
reference map ids without remapping them to this mod's map first** (this mod's states `1082`–`1135` are
Balkan/other states, not Manaura's Russian ones).

## Paths

- Repo / mod folder: `C:/Users/Zeis/Documents/Paradox Interactive/Hearts of Iron IV/mod/mod-estado-top`
- Active descriptor (used by the launcher): `.../mod/mod-estado-top.mod`
- In-folder descriptor (copied by the launcher): `descriptor.mod`
- HOI4 install: `D:/SteamLibrary/steamapps/common/Hearts of Iron IV`
- Logs: `C:/Users/Zeis/Documents/Paradox Interactive/Hearts of Iron IV/logs/` (`error.log`, `system.log`, `text.log`)
- Workshop sources: `D:/SteamLibrary/steamapps/workshop/content/394360/<id>` (Manaura = `3826483252`)

## Critical gotchas

- **Never edit `mod/ModEstado.mod` or other `mod/*.mod` files in the HOI4 user `mod` folder.**
  The Paradox Launcher regenerates them on every scan. Making `ModEstado.mod` point at `mod-estado-top`
  created a duplicate mod entry for the same folder and HOI4 launched with `Active Mod Count: 0` (pure vanilla).
  `ModEstado.mod` is a stale descriptor pointing at a non-existent `Mod-do-Novo-Estado-Goreal` folder — leave it alone.
- **`ugc_*.mod` errors in `error.log` are external noise.** The launcher writes one for every subscribed Steam
  workshop item; invalid `supported_version` / `picture={...}` / `thumbnail=` come from those authors' descriptors.
  HOI4 parses all `mod/*.mod` regardless of playset. Do not "fix" them; they are harmless.
- **Deleting a mod file reverts to vanilla, it does not remove the feature.** If a script still references a
  definition that only existed in that deleted file, the log fills with `Invalid trigger/effect/idea` or
  `Missing icon` errors. Before deleting/restoring a file, grep for its identifiers across `common/` and `events/`.
- **Localisation files** must keep a UTF-8 BOM and an `l_<lang>:` header; duplicate keys in one file cause
  "loc key collisions" (`logs/text.log`). After removing duplicate keys in German, keep key names matching the
  English ones (`formable_nations_ottomans_category` vs `_desc`).
- **Custom map content:** mod map (`map/definition.csv`) has provinces up to `13439`; mod states `1082`–`1135`
  in `history/states/` are custom. `history/`, `map/`, `common/countries/`, `interface/` must stay consistent
  with each other and with `common/country_tags/01_countries.txt` (93 custom tags) — do not restore one without the others.
- **`gfx/posteffect_volumes.txt`** must keep the `posteffect_values` + 3 `posteffect_height_volume` blocks,
  otherwise the engine logs `No post effect height volumes`.

## History of the big cleanup (Dec 2026)

Commit `2cc2ed8` ("Shit added and changed") had deleted `history/`, `map/`, `common/countries/`, `interface/`,
`sound/` and replaced `common/national_focus/soviet.txt` with Mod Manaura's version (which needs Manaura-only
ideas/techs/effects/events). The uncommitted working tree had additionally emptied `ROM.txt`, deleted
`00_ci_advisor_unlocks.txt`, `00_scripted_triggers.txt`, `JAP.txt`, `awxe_form_nations.txt`, plane/tank icon DBs,
and gutted `ROM_scripted_triggers.txt`. All were restored from `HEAD` / `3d6bd09` (the commit before `2cc2ed8`),
`soviet.txt` reverted to `3d6bd09`, and the remaining load errors fixed (see commit after `2cc2ed8`).

## Checking a run

- `logs/system.log` → must contain `Active Mod Count: 1` (0 means the mod did not load).
- `logs/error.log` should only have `ugc_*.mod` lines and the engine `Failed allocate data buffer` exception.
- Quick static checks used: brace balance for `interface/*.gfx|*.gui`, `texturefile` existence, `window_name`
  of `common/scripted_guis/*.txt` present in some `.gui`, state ids referenced in scripts exist in
  `history/states/` (mod + vanilla), province ids exist in `map/definition.csv`, `recruit_character` names exist
  in `common/characters/` (mod + vanilla).

## Untracked / WIP files to keep in mind

- `common/ideas/_economic.txt`, `common/ideas/zeusideas.txt` — mod additions; `peacetraining` and `ainocore`
  are referenced by `common/on_actions/Realistic_Resources_on_actions.txt`.
- `common/scripted_triggers/ROM_scripted_triggers.txt` — vanilla copy (restores `is_available_fighter_ROM`,
  `is_available_heavy_fighter_ROM`, `ROM_is_improving_relations`).
- `common/defines/zzzzzzzzzzzz_manaura_fixes.lua` is intentionally deleted in working tree; `ef_optimization.lua`
  has graphics/animation defines removed.
