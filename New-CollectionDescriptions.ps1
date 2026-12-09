<#
.SYNOPSIS
    Ecrit les descriptions Steam (BBCode) des collections de familles : Collections\description_<Famille>.txt.

.DESCRIPTION
    Lit Collections\Descriptions_collections.json (modele commun, paragraphe de chaque famille, renvois entre les familles
    de la serie Vanilla Expanded), Families.json, <famille>\About\PublishedFileId.txt (lien du pack) et
    Collections\Ids_collections.csv (IDs Workshop des collections : collection;workshopId;remarque, la colonne collection
    reprend le nom court de la famille, plus Tous et FrEmbarque). Un lien inconnu reste LIEN_PACK ou LIEN_COLLECTION_<X> :
    relancer apres chaque publication. N'ecrit que dans Collections\ ; aucune requete reseau. Le texte est colle a la main
    sur Steam. La description de la collection FrEmbarque est ecrite a la main (description_FrEmbarque.txt), pas ici.

.PARAMETER Family
    Familles a ecrire (nom court, ex. Aoba). Par defaut : toutes.
.EXAMPLE
    .\New-CollectionDescriptions.ps1
.EXAMPLE
    .\New-CollectionDescriptions.ps1 -Family Aoba,VanillaExpanded
#>
[CmdletBinding()]
param([string[]]$Family = @())
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$dir = Join-Path $root 'Collections'
$cfg = Get-Content (Join-Path $dir 'Descriptions_collections.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$families = Get-Content (Join-Path $root 'Families.json') -Raw -Encoding UTF8 | ConvertFrom-Json

$collIds = @{}
$idsPath = Join-Path $dir 'Ids_collections.csv'
if (Test-Path $idsPath) {
    foreach ($r in (Import-Csv $idsPath -Delimiter ';' -Encoding UTF8)) {
        if ("$($r.workshopId)".Trim()) { $collIds[$r.collection.Trim()] = "$($r.workshopId)".Trim() }
    }
}
$url = { param($id) "https://steamcommunity.com/sharedfiles/filedetails/?id=$id" }

$written = 0; $missing = @{}
foreach ($f in $families) {
    $short = $f.folder -replace '^FrenchPack_', ''
    if ($Family.Count -and $Family -notcontains $short) { continue }
    $fc = $cfg.familles.$short
    if (-not $fc) { Write-Warning "$short : pas de texte dans Descriptions_collections.json, ignoree"; continue }
    $pubFile = Join-Path $root "$($f.folder)\About\PublishedFileId.txt"
    $pack = if (Test-Path $pubFile) { & $url ((Get-Content $pubFile -Raw).Trim()) } else { 'LIEN_PACK' }
    $ve = $cfg.serieVE.$short; if (-not $ve) { $ve = '' }
    $text = $cfg.modele.Replace('{SERIE_VE}', $ve).Replace('{INTRO}', $fc.intro).Replace('{TITRE}', $fc.titre).Replace('{PACK}', $pack)
    $text = [regex]::Replace($text, '\{COLL:([A-Za-z]+)\}', {
        param($m) $k = $m.Groups[1].Value
        if ($collIds[$k]) { & $url $collIds[$k] } else { "LIEN_COLLECTION_$k" } })
    # Pas de ligne vide en double quand la famille n'a pas de section Vanilla Expanded.
    $text = [regex]::Replace($text, "\n{3,}", "`n`n")
    $out = Join-Path $dir "description_$short.txt"
    [IO.File]::WriteAllText($out, $text, (New-Object Text.UTF8Encoding($false)))
    $written++
    $left = @([regex]::Matches($text, 'LIEN_[A-Z]+(_[A-Za-z]+)?') | ForEach-Object { $_.Value } | Sort-Object -Unique)
    if ($left) { $missing[$short] = $left -join ', ' }
}
Write-Host "Descriptions ecrites : $written (Collections\description_<Famille>.txt)"
if ($missing.Count) {
    Write-Host 'Liens encore a remplir (PublishedFileId.txt du pack, Collections\Ids_collections.csv) :'
    $missing.GetEnumerator() | Sort-Object Name | ForEach-Object { Write-Host "  $($_.Name) : $($_.Value)" }
}
