<#
.SYNOPSIS
    Remplit la colonne « famille » de Francais_embarque.csv (registre tenu à la main).
.DESCRIPTION
    Famille du pack qui contient le mod (Families.json), sinon famille proposée par l'inventaire
    (Inventaire_mods.csv : cas des mods exclus pour leur bon français), sinon « hors inventaire ».
    Ne touche à aucune autre colonne. Affiche ensuite le nombre de mods par famille et par place dans le pack.
    À relancer après New-Inventaire.ps1 / Export-Families.ps1 (un mod a pu changer de famille).
    Lit Families.json et Inventaire_mods.csv ; n'écrit que Francais_embarque.csv.
#>
$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot
$csv = Join-Path $here 'Francais_embarque.csv'
$rows = @(Import-Csv $csv -Delimiter ';' -Encoding UTF8)
$fam = @{}
foreach ($f in (Get-Content (Join-Path $here '..\Families.json') -Raw -Encoding UTF8 | ConvertFrom-Json)) {
    $n = $f.folder -replace '^FrenchPack_', ''
    foreach ($m in $f.mods) { $fam[$m.packageId.ToLower()] = $n }
}
$inv = @{}; Import-Csv (Join-Path $here 'Inventaire_mods.csv') -Delimiter ';' -Encoding UTF8 | ForEach-Object { $inv[$_.packageId.ToLower()] = $_.famille }
$cols = @($rows[0].PSObject.Properties.Name | Where-Object { $_ -ne 'famille' })
$i = [array]::IndexOf($cols, 'pack'); $cols = @($cols[0..$i]) + 'famille' + @($cols[($i + 1)..($cols.Count - 1)])
$out = foreach ($r in $rows) {
    $id = $r.packageId.ToLower()
    $f = if ($fam[$id]) { $fam[$id] } elseif ($inv[$id]) { $inv[$id] } else { 'hors inventaire' }
    $r | Add-Member -NotePropertyName famille -NotePropertyValue $f -Force
    $r | Select-Object $cols
}
[IO.File]::WriteAllLines($csv, [string[]]@($out | ConvertTo-Csv -Delimiter ';' -NoTypeInformation), (New-Object Text.UTF8Encoding($true)))
Write-Host "$csv : colonne famille remplie ($($out.Count) mods)."
$out | ForEach-Object {
    $p = switch -Regex ($_.pack) { '^inclus' { 'inclus' } '^dans le pack' { 'dans le pack' } '^exclu' { 'exclu' } '^retir' { 'retiré' } default { 'hors inventaire' } }
    [pscustomobject]@{ famille = $_.famille; place = $p; bon = ($_.qualite -eq 'bonne') }
} | Group-Object famille | Sort-Object Count | ForEach-Object {
    $g = $_.Group
    [pscustomobject]@{ famille = $_.Name; total = $_.Count
        exclus = @($g | ? place -eq 'exclu').Count; exclusBons = @($g | ? { $_.place -eq 'exclu' -and $_.bon }).Count
        inclus = @($g | ? place -eq 'inclus').Count; dansLePack = @($g | ? place -eq 'dans le pack').Count }
} | Format-Table -AutoSize | Out-String -Width 200 | Write-Host
