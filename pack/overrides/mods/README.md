# Private Mod Jars

Put non-CurseForge or private mod jars here when building a local/private import zip.

Rules:

- Record every jar in `pack/manifest/non-curseforge-mods.json`.
- Use `dev/tools/export-client.ps1 -Mode private` for local/private sharing.
- Use `dev/tools/export-client.ps1 -Mode public` before uploading to CurseForge; that mode removes this whole directory from the exported zip.
- Keep jar license and redistribution permission notes with the mod record.

