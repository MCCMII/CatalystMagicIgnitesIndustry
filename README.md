# Catalyst: Magic Ignites Industry

1.12.2 Minecraft modpack workspace structured for long-term maintenance.

## Project layout

- `docs/`: design notes, progression planning, quest structure, and changelog
- `pack/`: client-facing pack source files and overrides
- `server/`: server-only overrides and startup helpers
- `dev/`: scratch notes, local testing helpers, and tools
- `release/`: exported client and server build outputs

## Recommended workflow

1. Define progression and gating in `docs/`.
2. Adjust mod behavior in `pack/overrides/config/`.
3. Implement recipe and progression changes in `pack/overrides/scripts/`.
4. Build pack identity in `pack/overrides/resources/`.
5. Keep server-specific changes in `server/overrides/`.
6. Export distributable builds into `release/`.

## Script organization

For 1.12.2, keep scripts grouped by design intent rather than by mod name:

- `machines/`: machine recipes and processing chains
- `magic/`: magic progression and recipe edits
- `industry/`: tech tree and automation edits
- `ore-processing/`: ore, dust, ingot, and byproduct balancing
- `cleanup/`: duplicate recipe removals and compatibility patches

## Next good steps

- Pick your quest framework, likely Better Questing for 1.12.2.
- Decide whether you want progression by recipes only or by hard stage locks.
- Write your first version of `docs/progression.md`.
- Add the initial modlist and note the purpose of each mod in `docs/mod-notes.md`.
