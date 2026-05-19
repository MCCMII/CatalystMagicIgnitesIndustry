# Dev Tools

Place helper scripts or local utilities here if the project grows enough to need them.

## Client export

- `export-client.ps1 -Mode private`: builds `release/client/*-client-private.zip` and includes `pack/overrides/mods/`.
- `export-client.ps1 -Mode public`: builds `release/client/*-client-public.zip` and removes `overrides/mods/` for CurseForge upload prep.

## Local mod sync

- `sync-local-mods.ps1`: copies jars listed in `pack/manifest/local-mod-sources.json` into `pack/overrides/mods/`, currently GregTech, its local AE2/AE2FC jars, and CMIICore.
