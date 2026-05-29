# Mod Notes

Track why each mod exists and what you plan to change.

## Template

### Mod name

- Role in pack:
- Keep / maybe cut / remove:
- Key config files:
- Key scripts:
- Balance concerns:
- Compatibility concerns:

## Suggested categories

- Core tech
- Core magic
- Worldgen
- Progression / quests
- QoL
- Performance
- Decoration / flavor

## Initial additions

### Bubbles

- Role in pack: Baubles-compatible library for trinket slots.
- Keep / maybe cut / remove: Keep when targeting Cleanroom.
- Key config files: TBD after first launch.
- Key scripts: None expected.
- Balance concerns: Extra bauble slots can affect combat and mobility pacing if later mods expose more slot types.
- Compatibility concerns: Preferred Cleanroom replacement for Baubles; fall back to Baubles only if a specific mod breaks.

### Botania

- Role in pack: Core magic and automation spine.
- Keep / maybe cut / remove: Keep.
- Key config files: TBD after first launch.
- Key scripts: `pack/overrides/groovy/postInit/earlygame.groovy`, `pack/overrides/groovy/postInit/midgame.groovy`.
- Balance concerns: Passive mana, orechid access, runes, terrasteel, and corporea should be gated against industrial automation tiers.
- Compatibility concerns: Requires a Baubles-compatible API. Use Bubbles for Cleanroom.

### Botania: Garden of Glass

- Role in pack: Skyblock world mode and renewable Botania resource path.
- Keep / maybe cut / remove: Keep if the pack starts as skyblock; maybe cut if the pack becomes overworld-first.
- Key config files: `server.properties` via `level-type=botania-skyblock`.
- Key scripts: `pack/overrides/groovy/postInit/earlygame.groovy`.
- Balance concerns: Starting resource loops need review before adding ore or machine mods.
- Compatibility concerns: Must be installed on both client and server with Botania.

### Fugue

- Role in pack: Cleanroom compatibility patch layer.
- Keep / maybe cut / remove: Keep for Cleanroom builds.
- Key config files: TBD after first launch.
- Key scripts: None expected.
- Balance concerns: None.
- Compatibility concerns: Cleanroom-only support mod; normal Forge should ignore it.

### Scalar Legacy

- Role in pack: Scala 2.11 provider for Cleanroom and legacy Forge mods.
- Keep / maybe cut / remove: Keep for Cleanroom builds.
- Key config files: None expected.
- Key scripts: None expected.
- Balance concerns: None.
- Compatibility concerns: Cleanroom-only support mod; normal Forge should ignore it.

### Cleanroom Relauncher

- Role in pack: Optional client-side bridge from Forge exports into Cleanroom.
- Keep / maybe cut / remove: Keep only in client exports if using the relauncher route.
- Key config files: `config/relauncher.cfg` or relauncher config generated on first launch.
- Key scripts: None expected.
- Balance concerns: None.
- Compatibility concerns: Client-side only for now; do not put it in a dedicated server export unless server support is confirmed.

## Non-CurseForge track

- Put private or non-CurseForge jars in `pack/overrides/mods/`.
- Document each jar in `pack/manifest/non-curseforge-mods.json` with name, version, filename, source URL, license, side, and redistribution notes.
- Use the private export for local sharing and the public export before any CurseForge upload.

### Had Enough Items

- Role in pack: Recipe/category browser and JEI-compatible interface for GT recipes.
- Keep / maybe cut / remove: Keep.
- Key config files: TBD after first launch.
- Key scripts: None expected.
- Balance concerns: Hidden recipe categories may need review once progression gates are written.
- Compatibility concerns: Cleanroom JEI fork; do not add legacy JEI alongside it unless a test proves HEI cannot handle a mod.

### Better Questing Unofficial

- Role in pack: Quest book and progression guidance.
- Keep / maybe cut / remove: Keep.
- Key config files: Better Questing defaults after first in-game quest export.
- Key scripts: Quest rewards may reference GroovyScript-gated items.
- Balance concerns: Quest rewards should teach GT/Botania loops without skipping early automation.
- Compatibility concerns: Use the Cleanroom-maintained unofficial fork; it includes the old Standard Expansion functionality.

### GregTech

- Role in pack: Main industry spine.
- Keep / maybe cut / remove: Keep.
- Key config files: TBD after first launch.
- Key scripts: `pack/overrides/groovy/postInit/machines/`, `pack/overrides/groovy/postInit/industry/`, `pack/overrides/groovy/postInit/ore_processing/`.
- Balance concerns: Ore processing, steam/early power, circuit tiers, and Botania cross-gates need a dedicated pass.
- Compatibility concerns: Private/local jar synced from `../GregTech/build/libs/gregtech-gtqt-1.12.2-1.9.0.jar`; public exports strip it unless separately approved.

### GroovyScript

- Role in pack: Sole pack scripting layer for recipe, material, and integration edits.
- Keep / maybe cut / remove: Keep.
- Key config files: `pack/overrides/groovy/runConfig.json`.
- Key scripts: `pack/overrides/groovy/preInit/`, `pack/overrides/groovy/postInit/`.
- Balance concerns: Central place for GT and Botania recipe gates; keep changes grouped by progression stage.
- Compatibility concerns: Replaces CraftTweaker in this pack; do not add CraftTweaker unless a future mod makes it unavoidable.

### CMIICore

- Role in pack: Local core mod for custom CMII integration behavior.
- Keep / maybe cut / remove: Keep.
- Key config files: TBD after first launch.
- Key scripts: Works alongside GroovyScript; no `.zs` scripts expected.
- Balance concerns: Core behavior should stay narrow and documented so script-level balance remains easy to adjust.
- Compatibility concerns: Private/local jar synced from `lib/CMIICore/build/libs/cmiicore-0.1.0.jar`; public exports strip it unless separately approved.
