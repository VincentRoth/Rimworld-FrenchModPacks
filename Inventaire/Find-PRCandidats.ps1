<#
.SYNOPSIS
    Candidats aux PR de traduction : mods de l'inventaire dont le francais embarque est incomplet, ou remplace par le notre (Inclusions.csv).
.DESCRIPTION
    Lecture seule de l'inventaire, du registre Francais_embarque.csv, des About.xml du workshop et du manifeste Steam.
    Colonnes : situation, qualiteFR, entrees, auteur, maintenance (Mlie / reprise), depot (registre, sinon url d'About.xml),
    derniereMaj (Workshop), pr (etat dans le registre). Depots trouves a la main : Depots_mods.csv (prioritaire sur About.xml). Tri : depot connu, puis mods en maintenance.
.EXAMPLE
    .\Inventaire\Find-PRCandidats.ps1 -Out .\Inventaire\work\PR_candidats_FR_embarque.csv
#>
param([string]$Out)
$ErrorActionPreference = 'Stop'
$ws = 'C:\Program Files (x86)\Steam\steamapps\workshop\content\294100'
$inv = 'D:\Jeux\Rimworld\Dibolic_FrenchModsPack\Inventaire'
# derniere mise a jour Workshop (lecture seule du manifeste Steam)
$upd = @{}; $cur = $null
foreach ($l in Get-Content 'C:\Program Files (x86)\Steam\steamapps\workshop\appworkshop_294100.acf') {
    if ($l -match '^\s*"(\d+)"\s*$') { $cur = $Matches[1] }
    elseif ($cur -and $l -match '"timeupdated"\s+"(\d+)"') { $upd[$cur] = [DateTimeOffset]::FromUnixTimeSeconds([long]$Matches[1]).ToString('dd/MM/yyyy') }
}
$reg = @{}; foreach ($r in Import-Csv "$inv\Francais_embarque.csv" -Delimiter ';' -Encoding UTF8) { $reg[$r.packageId] = $r }
$dep = @{}; if (Test-Path "$inv\Depots_mods.csv") { foreach ($r in Import-Csv "$inv\Depots_mods.csv" -Delimiter ';' -Encoding UTF8) { $dep[$r.packageId.ToLowerInvariant()] = $r } }
$rows = @()
foreach ($m in Import-Csv "$inv\Inventaire_mods.csv" -Delimiter ';' -Encoding UTF8) {
    $id = $m.packageId.ToLowerInvariant(); $g = $reg[$id]
    $sit = if ($g -and $g.pack -like 'inclus*') { "inclus, FR $($g.qualite)" } elseif ($m.statut -match 'incomplet \((\d+) %') { "FR incomplet ($($Matches[1]) %)" } else { continue }
    $about = "$ws\$($m.workshop)\About\About.xml"; $url = ''; $au = ''
    if ($m.workshop -and (Test-Path $about)) { try { [xml]$a = Get-Content $about -Raw -Encoding UTF8; $url = ([string]$a.ModMetaData.url).Trim(); $au = ([string]$a.ModMetaData.author).Trim(); if (-not $au) { $au = @($a.ModMetaData.authors.li) -join ', ' } } catch {} }
    $depot = ''; $src = ''
    if ($g -and $g.depot) { $depot = $g.depot; $src = 'registre (constat du 02/12)' }
    elseif ($dep[$id] -and $dep[$id].depot) { $depot = $dep[$id].depot; $src = 'Depots_mods.csv (' + $dep[$id].source + ')' }
    elseif ($dep[$id]) { $src = 'Depots_mods.csv : ' + $dep[$id].source }
    elseif ($url -match '^https?://(www\.)?(github|gitlab|codeberg)\.\w+/[^/]+/[^/#?]+') { $depot = $Matches[0]; $src = 'About.xml (url)' }
    $maint = if ($id -like 'mlie.*' -or $depot -match 'emipa606') { 'Mlie (maintenance)' } elseif ($m.nom -match 'Continued|\(fork\)|Forked|Unofficial') { 'reprise' } else { '' }
    $rows += [pscustomobject][ordered]@{
        packageId = $id; nom = $m.nom; situation = $sit; qualiteFR = if ($g) { $g.qualite } else { 'non relue' }
        entrees = $m.entrees; auteur = $au; maintenance = $maint; depot = $depot; sourceDepot = $src
        derniereMaj = $upd[$m.workshop]; pr = if ($g) { $g.pr } else { '' }
    }
}
$rows = $rows | Sort-Object @{ e = { if ($_.depot) { 0 } else { 1 } } }, @{ e = { if ($_.maintenance) { 0 } else { 1 } } }, nom
$rows | Export-Csv $Out -Delimiter ';' -Encoding UTF8 -NoTypeInformation
"total $($rows.Count) ; depot connu $(@($rows | ? depot).Count) ; dont PR deja preparee $(@($rows | ? pr).Count) ; sans depot $(@($rows | ? { -not $_.depot }).Count)"
$rows | ? { $_.depot -and -not $_.pr } | ft situation, packageId, maintenance, derniereMaj, depot -AutoSize | Out-String -Width 220
