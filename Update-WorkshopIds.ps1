<#
  Met a jour WorkshopIds.json : packageId (en minuscules) -> identifiant Workshop, pour chaque mod liste dans Families.json.
  Lecture seule du workshop Steam : on lit seulement About\About.xml de chaque dossier numerique.
#>
param(
    [string]$WorkshopPath = 'C:\Program Files (x86)\Steam\steamapps\workshop\content\294100',
    [string]$Families = (Join-Path $PSScriptRoot 'Families.json'),
    [string]$OutFile = (Join-Path $PSScriptRoot 'WorkshopIds.json')
)
$ErrorActionPreference = 'Stop'
$fams = Get-Content $Families -Raw -Encoding UTF8 | ConvertFrom-Json
$wanted = @{}
foreach ($f in $fams) { foreach ($m in $f.mods) { $wanted[([string]$m.packageId).ToLowerInvariant()] = $true } }

$map = [ordered]@{}
foreach ($d in Get-ChildItem $WorkshopPath -Directory) {
    $about = Join-Path $d.FullName 'About\About.xml'
    if (-not (Test-Path $about)) { continue }
    try { [xml]$x = Get-Content $about -Raw -Encoding UTF8 } catch { continue }
    $pkg = ([string]$x.ModMetaData.packageId).Trim().ToLowerInvariant()
    if ($pkg -and $wanted.ContainsKey($pkg) -and -not $map.Contains($pkg)) { $map[$pkg] = $d.Name }
}
$missing = $wanted.Keys | Where-Object { -not $map.Contains($_) } | Sort-Object
$json = $map | ConvertTo-Json
[System.IO.File]::WriteAllText($OutFile, $json, (New-Object System.Text.UTF8Encoding($false)))
Write-Host ("Identifiants trouves : {0} / {1}" -f $map.Count, $wanted.Count)
if ($missing) { Write-Host 'Sans identifiant Workshop (mod local ou absent) :'; $missing | ForEach-Object { "  $_" } }
