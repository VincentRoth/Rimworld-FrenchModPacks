<#
  Met a jour WorkshopIds.json : packageId (en minuscules) -> identifiant Workshop, pour chaque mod liste dans Families.json.
  Lecture seule du workshop Steam : on lit seulement About\About.xml de chaque dossier numerique.
  Plusieurs publications d'un meme packageId (ex. The Dead Man's Switch 1.6 et sa republication 1.7) : on garde celle dont
  supportedVersions contient la version cible (-GameVersion, par defaut celle du jeu installe), sinon la plus haute
  version declaree inferieure a la cible, sinon la premiere trouvee.
#>
param(
    [string]$WorkshopPath = 'C:\Program Files (x86)\Steam\steamapps\workshop\content\294100',
    [string]$GamePath = 'C:\Program Files (x86)\Steam\steamapps\common\RimWorld',
    [string]$GameVersion,
    [string]$Families = (Join-Path $PSScriptRoot 'Families.json'),
    [string]$OutFile = (Join-Path $PSScriptRoot 'WorkshopIds.json')
)
$ErrorActionPreference = 'Stop'
if (-not $GameVersion) {
    $vf = Join-Path $GamePath 'Version.txt'
    if (Test-Path $vf) { $m = [regex]::Match((Get-Content $vf -Raw), '^(\d+\.\d+)'); if ($m.Success) { $GameVersion = $m.Groups[1].Value } }
    if (-not $GameVersion) { $GameVersion = '1.7' }
}
$target = [version]$GameVersion
$fams = Get-Content $Families -Raw -Encoding UTF8 | ConvertFrom-Json
$wanted = @{}
foreach ($f in $fams) { foreach ($m in $f.mods) { $wanted[([string]$m.packageId).ToLowerInvariant()] = $true } }

# packageId -> list of @{ id; exact; best }
$cands = @{}
foreach ($d in Get-ChildItem $WorkshopPath -Directory | Sort-Object Name) {
    $about = Join-Path $d.FullName 'About\About.xml'
    if (-not (Test-Path $about)) { continue }
    try { [xml]$x = Get-Content $about -Raw -Encoding UTF8 } catch { continue }
    $pkg = ([string]$x.ModMetaData.packageId).Trim().ToLowerInvariant()
    if (-not $pkg -or -not $wanted.ContainsKey($pkg)) { continue }
    $vers = @($x.ModMetaData.supportedVersions.li | ForEach-Object { "$_".Trim() } | Where-Object { $_ -match '^\d+\.\d+$' } | ForEach-Object { [version]$_ })
    $below = @($vers | Where-Object { $_ -le $target } | Sort-Object -Descending)
    if (-not $cands.ContainsKey($pkg)) { $cands[$pkg] = @() }
    $cands[$pkg] += [pscustomobject]@{ id = $d.Name; exact = [int]($vers -contains $target); best = $(if ($below) { $below[0] } else { [version]'0.0' }) }
}
$map = [ordered]@{}
$multi = @()
foreach ($pkg in ($cands.Keys | Sort-Object)) {
    $c = @($cands[$pkg])
    $pick = $c | Sort-Object @{ e = { $_.exact }; d = $true }, @{ e = { $_.best }; d = $true } | Select-Object -First 1
    $map[$pkg] = $pick.id
    if ($c.Count -gt 1) { $multi += "  $pkg : $($pick.id) (parmi $(($c.id) -join ', '))" }
}
$missing = $wanted.Keys | Where-Object { -not $map.Contains($_) } | Sort-Object
$json = $map | ConvertTo-Json
[System.IO.File]::WriteAllText($OutFile, $json, (New-Object System.Text.UTF8Encoding($false)))
Write-Host ("Version cible : {0} ; identifiants trouves : {1} / {2}" -f $GameVersion, $map.Count, $wanted.Count)
if ($multi) { Write-Host 'Plusieurs publications du meme packageId (copie retenue) :'; $multi }
if ($missing) { Write-Host 'Sans identifiant Workshop (mod local ou absent) :'; $missing | ForEach-Object { "  $_" } }
