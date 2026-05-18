$ErrorActionPreference = "Stop"

$Root = Resolve-Path (Join-Path $PSScriptRoot "..\..")
$SourcesPath = Join-Path $Root "pack\manifest\local-mod-sources.json"
$ModsPath = Join-Path $Root "pack\overrides\mods"

if (-not (Test-Path -LiteralPath $SourcesPath)) {
    throw "Missing local mod source list: $SourcesPath"
}

New-Item -ItemType Directory -Force -Path $ModsPath | Out-Null

$Sources = Get-Content -Raw -LiteralPath $SourcesPath | ConvertFrom-Json
foreach ($Mod in $Sources.mods) {
    $SourcePath = Join-Path $Root $Mod.source
    $DestinationPath = Join-Path $ModsPath $Mod.destination

    if (-not (Test-Path -LiteralPath $SourcePath)) {
        throw "Missing local mod source for $($Mod.name): $SourcePath"
    }

    Copy-Item -LiteralPath $SourcePath -Destination $DestinationPath -Force
    $Hash = Get-FileHash -Algorithm SHA256 -LiteralPath $DestinationPath
    Write-Host "$($Mod.name): $($Hash.Hash)  $DestinationPath"
}
