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
3. Implement recipe and progression changes in `pack/overrides/groovy/`.
4. Build pack identity in `pack/overrides/resources/`.
5. Keep server-specific changes in `server/overrides/`.
6. Export distributable builds into `release/`.

## Client export

Use `dev/tools/export-client.ps1 -Mode private` for local/private imports. This includes non-CurseForge jars placed in `pack/overrides/mods/`.

Use `dev/tools/export-client.ps1 -Mode public` before uploading to CurseForge. This keeps the CurseForge manifest and overrides, but removes `overrides/mods/` from the exported zip.

## Script organization

For 1.12.2, use GroovyScript and keep scripts grouped by design intent rather than by mod name:

- `pack/overrides/groovy/preInit/`: early definitions
- `pack/overrides/groovy/postInit/machines/`: machine recipes and processing chains
- `pack/overrides/groovy/postInit/magic/`: magic progression and recipe edits
- `pack/overrides/groovy/postInit/industry/`: tech tree and automation edits
- `pack/overrides/groovy/postInit/ore_processing/`: ore, dust, ingot, and byproduct balancing
- `pack/overrides/groovy/postInit/cleanup/`: duplicate recipe removals and compatibility patches

## Next good steps

- Pick your quest framework, likely Better Questing for 1.12.2.
- Decide whether you want progression by recipes only or by hard stage locks.
- Write your first version of `docs/progression.md`.
- Add the initial modlist and note the purpose of each mod in `docs/mod-notes.md`.
