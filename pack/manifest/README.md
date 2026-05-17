# Manifest Notes

Place your export or pack-management metadata here.

Examples:

- CurseForge export manifest
- MultiMC / Prism instance metadata
- Packwiz files if you choose to adopt Packwiz

## Current files

- `manifest.json`: CurseForge-compatible client import manifest. It only lists files that CurseForge launchers can download by project/file ID.
- `initial-mods.json`: canonical first mod coordinates for the 1.12.2 Botania / Garden of Glass start.
- `non-curseforge-mods.json`: local/private mod records for jars placed in `pack/overrides/mods/`.
- `cleanroom.md`: Cleanroom loader decision notes and first-launch expectations.

## Export tracks

- Public CurseForge track: run `dev/tools/export-client.ps1 -Mode public`. This exports `manifest.json` plus overrides, but removes `overrides/mods/`.
- Private/local track: run `dev/tools/export-client.ps1 -Mode private`. This includes `overrides/mods/` for jars that are not available on CurseForge.
