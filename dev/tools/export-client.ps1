param(
    [ValidateSet("private", "public")]
    [string] $Mode = "private",

    [string] $OutputName
)

$ErrorActionPreference = "Stop"

$Root = Resolve-Path (Join-Path $PSScriptRoot "..\..")
$ManifestPath = Join-Path $Root "pack\manifest\manifest.json"
$OverridesPath = Join-Path $Root "pack\overrides"
$ReleasePath = Join-Path $Root "release\client"

if (-not (Test-Path -LiteralPath $ManifestPath)) {
    throw "Missing CurseForge manifest: $ManifestPath"
}

if (-not (Test-Path -LiteralPath $OverridesPath)) {
    throw "Missing overrides folder: $OverridesPath"
}

$Manifest = Get-Content -Raw -LiteralPath $ManifestPath | ConvertFrom-Json
$PackName = ($Manifest.name -replace "[^A-Za-z0-9._-]+", "-").Trim("-")
$PackVersion = ($Manifest.version -replace "[^A-Za-z0-9._-]+", "-").Trim("-")

if ([string]::IsNullOrWhiteSpace($OutputName)) {
    $OutputName = "$PackName-$PackVersion-client-$Mode.zip"
}

New-Item -ItemType Directory -Force -Path $ReleasePath | Out-Null

$ReleaseFullPath = [System.IO.Path]::GetFullPath($ReleasePath)
$StagingPath = Join-Path $ReleaseFullPath "_staging-client-$Mode"
$StagingFullPath = [System.IO.Path]::GetFullPath($StagingPath)

if (-not $StagingFullPath.StartsWith($ReleaseFullPath, [System.StringComparison]::OrdinalIgnoreCase)) {
    throw "Refusing to stage outside release/client: $StagingFullPath"
}

if (Test-Path -LiteralPath $StagingFullPath) {
    Remove-Item -LiteralPath $StagingFullPath -Recurse -Force
}

New-Item -ItemType Directory -Force -Path $StagingFullPath | Out-Null
Copy-Item -LiteralPath $ManifestPath -Destination (Join-Path $StagingFullPath "manifest.json")

$StagedOverrides = Join-Path $StagingFullPath "overrides"
New-Item -ItemType Directory -Force -Path $StagedOverrides | Out-Null
Get-ChildItem -LiteralPath $OverridesPath -Force | Copy-Item -Destination $StagedOverrides -Recurse -Force

if ($Mode -eq "public") {
    $PrivateModsPath = Join-Path $StagedOverrides "mods"
    $PrivateModsFullPath = [System.IO.Path]::GetFullPath($PrivateModsPath)

    if (-not $PrivateModsFullPath.StartsWith($StagingFullPath, [System.StringComparison]::OrdinalIgnoreCase)) {
        throw "Refusing to remove path outside staging: $PrivateModsFullPath"
    }

    if (Test-Path -LiteralPath $PrivateModsFullPath) {
        Remove-Item -LiteralPath $PrivateModsFullPath -Recurse -Force
    }
}

Get-ChildItem -LiteralPath $StagingFullPath -Recurse -Force -Filter ".gitkeep" | Remove-Item -Force

$ZipPath = Join-Path $ReleaseFullPath $OutputName
$ZipFullPath = [System.IO.Path]::GetFullPath($ZipPath)

if (-not $ZipFullPath.StartsWith($ReleaseFullPath, [System.StringComparison]::OrdinalIgnoreCase)) {
    throw "Refusing to write outside release/client: $ZipFullPath"
}

if (Test-Path -LiteralPath $ZipFullPath) {
    Remove-Item -LiteralPath $ZipFullPath -Force
}

Compress-Archive -Path (Join-Path $StagingFullPath "*") -DestinationPath $ZipFullPath -Force
Remove-Item -LiteralPath $StagingFullPath -Recurse -Force

Write-Host "Exported $Mode client import zip:"
Write-Host $ZipFullPath
