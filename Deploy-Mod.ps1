<#
.SYNOPSIS
    Copies the pack's mods to the RimWorld Mods folder, keeping only what is needed for playing / publishing.

.DESCRIPTION
    Each family listed in Families.json is a separate mod. Mirrors <pack>\<folder> to
    <RimWorld>\Mods\<folder>; scripts, README, git files and Families.json stay out. Files in the
    destination that are not in the source are removed. Run Sync-Translations.ps1 first.

.PARAMETER Only
    Deploy only these family folders (e.g. Genes or FrenchPack_Genes; the FrenchPack_ prefix is optional,
    several names can be separated by commas). Default: all.

.PARAMETER ModsFolder
    Default: C:\Program Files (x86)\Steam\steamapps\common\RimWorld\Mods

.PARAMETER WhatIf
    Lists what would be copied / deleted without changing anything.

.EXAMPLE
    .\Deploy-Mod.ps1 -WhatIf
    .\Deploy-Mod.ps1 -Only FrenchPack_Genes
#>
[CmdletBinding()]
param(
    [string[]]$Only,
    [string]$ModsFolder = 'C:\Program Files (x86)\Steam\steamapps\common\RimWorld\Mods',
    [switch]$WhatIf
)

$ErrorActionPreference = 'Stop'
$families = Get-Content (Join-Path $PSScriptRoot 'Families.json') -Raw -Encoding UTF8 | ConvertFrom-Json
if ($Only) { $Only = @($Only | ForEach-Object { $_ -split '[,;]' } | ForEach-Object { $_.Trim() } | Where-Object { $_ } | ForEach-Object { if ($_ -like 'FrenchPack_*') { $_ } else { "FrenchPack_$_" } }) }  # prefixe optionnel ; -File passe "a,b" comme une seule chaine
if ($Only) { $families = $families | Where-Object { $Only -contains $_.folder } }
if (-not $families) { throw 'No matching family.' }

$excludeDirs = @('.git', '.vs', '.vscode', '.idea')
$excludeFiles = @('*.pdb', '*.zip', '*.ps1', '.gitignore', '.gitattributes', 'README.md', 'Steam_Description.txt')

foreach ($fam in $families) {
    $source = Join-Path $PSScriptRoot $fam.folder
    if (-not (Test-Path (Join-Path $source 'About\About.xml'))) { throw "$($fam.folder): About.xml missing, run Sync-Translations.ps1 first." }
    $dest = Join-Path $ModsFolder $fam.folder
    $a = @($source, $dest, '/MIR', '/XD') + $excludeDirs + @('/XF') + $excludeFiles + @('/NJH', '/NJS', '/NP', '/R:2', '/W:2')
    if ($WhatIf) { $a += '/L' }
    Write-Host "Source     : $source"
    Write-Host "Destination: $dest"
    & robocopy @a
    if ($LASTEXITCODE -ge 8) { throw "robocopy failed (exit code $LASTEXITCODE)" }
}
if ($WhatIf) { Write-Host '(dry run, nothing is changed)' -ForegroundColor Yellow }
Write-Host 'Done.' -ForegroundColor Green
$global:LASTEXITCODE = 0
