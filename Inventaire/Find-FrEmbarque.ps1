<#
.SYNOPSIS
    Releve des mods du workshop absents de l'inventaire et du registre qui embarquent un francais (Languages\French*).
.DESCRIPTION
    Lecture seule du workshop et du manifeste Steam (date de derniere mise a jour). Colonnes : packageId, nom, workshop, versions,
    clesFr (lignes de texte des XML francais, ordre de grandeur), auteur, maintenance (Mlie / reprise), depot (url d'About.xml si
    GitHub/GitLab/Codeberg), derniereMaj, anglais, modDeTraduction (« probable » : nom [Fr]/French/traduction ou ni Defs ni Assemblies).
    Etape 1 de la procedure « Mods du workshop hors inventaire » (README.md). A relancer periodiquement (mises a jour des mods).
    -Measure (etape 2) : mesure la couverture du francais des mods a contenu (hors mods de traduction) avec l'extracteur,
    sortie dans work\mesures_hors\<packageId> (jamais out\),  en parallele ; un mod deja mesure n'est pas relance
    sauf -Force (ou si sa derniere mise a jour Steam est plus recente que la mesure). Colonnes ajoutees : couverture, textes.
    L'etape 3 (echantillon a relire) reste a ecrire.
.EXAMPLE
    .\Inventaire\Find-FrEmbarque.ps1 -Out .\Inventaire\work\FrEmbarque_hors_inventaire.csv -Measure
#>
param([string]$Out = (Join-Path $PSScriptRoot 'work\FrEmbarque_hors_inventaire.csv'), [switch]$Measure, [int]$Parallel = 4, [switch]$Force)
$ErrorActionPreference = 'Stop'
$ws = 'C:\Program Files (x86)\Steam\steamapps\workshop\content\294100'
$inv = 'D:\Jeux\Rimworld\Dibolic_FrenchModsPack\Inventaire'
$known = @{}; foreach ($r in Import-Csv "$inv\Inventaire_mods.csv" -Delimiter ';' -Encoding UTF8) { $known[$r.packageId.ToLowerInvariant()] = 1 }
foreach ($r in Import-Csv "$inv\Francais_embarque.csv" -Delimiter ';' -Encoding UTF8) { $known[$r.packageId.ToLowerInvariant()] = 1 }
$upd = @{}; $cur = $null
foreach ($l in Get-Content 'C:\Program Files (x86)\Steam\steamapps\workshop\appworkshop_294100.acf') { if ($l -match '^\s*"(\d+)"\s*$') { $cur = $Matches[1] } elseif ($cur -and $l -match '"timeupdated"\s+"(\d+)"') { $upd[$cur] = [DateTimeOffset]::FromUnixTimeSeconds([long]$Matches[1]).ToString('dd/MM/yyyy') } }
$res = foreach ($d in Get-ChildItem $ws -Directory) {
    $about = Join-Path $d.FullName 'About\About.xml'
    if (-not (Test-Path $about)) { continue }
    try { [xml]$x = Get-Content $about -Raw -Encoding UTF8 } catch { continue }
    $id = ([string]$x.ModMetaData.packageId).Trim().ToLowerInvariant()
    if (-not $id -or $known[$id]) { continue }
    $fr = @(Get-ChildItem $d.FullName -Directory -Recurse -Depth 3 -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -match '^(French|Fran.ais)' -and $_.Parent.Name -eq 'Languages' })
    if (-not $fr) { continue }
    $en = @(Get-ChildItem $d.FullName -Directory -Recurse -Depth 3 -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -match '^English' -and $_.Parent.Name -eq 'Languages' })
    $frKeys = 0; foreach ($f in $fr) { foreach ($file in Get-ChildItem $f.FullName -Recurse -Filter *.xml -File) { $frKeys += @(Select-String -Path $file.FullName -Pattern '^\s*<[A-Za-z_][^/>]*>[^<]' -ErrorAction SilentlyContinue).Count } }
    $name = ([string]$x.ModMetaData.name).Trim()
    $vers = @($x.ModMetaData.supportedVersions.li | ForEach-Object { "$_".Trim() }) -join '/'
    $isTr = $name -match '\[(Fr|FR|fr)\]|French|Fran.ais|[Tt]raduction|[Tt]ranslation|[Ll]ocali[sz]ation'
    $hasDefs = [bool](Get-ChildItem $d.FullName -Directory -Recurse -Depth 2 -ErrorAction SilentlyContinue | Where-Object { $_.Name -in 'Defs', 'Assemblies' } | Select-Object -First 1)
    $url = ([string]$x.ModMetaData.url).Trim(); $au = ([string]$x.ModMetaData.author).Trim(); if (-not $au) { $au = @($x.ModMetaData.authors.li) -join ', ' }
    $depot = if ($url -match '^https?://(www\.)?(github|gitlab|codeberg)\.\w+/[^/]+/[^/#?]+') { $Matches[0] } else { '' }
    $maint = if ($id -like 'mlie.*' -or $depot -match 'emipa606') { 'Mlie (maintenance)' } elseif ($name -match 'Continued|\(fork\)|Forked|Unofficial') { 'reprise' } else { '' }
    [pscustomobject][ordered]@{ packageId = $id; nom = $name; workshop = $d.Name; versions = $vers; clesFr = $frKeys; auteur = $au; maintenance = $maint; depot = $depot; derniereMaj = $upd[$d.Name]
        dossier = $d.FullName; anglais = [bool]$en.Count; modDeTraduction = if ($isTr -or -not $hasDefs) { 'probable' } else { '' } }
}
$mes = Join-Path $inv 'work\mesures_hors'
if ($Measure) {
    $exe = 'D:\Jeux\Rimworld\TranslationExtractTool\bin\Release\net10.0\TranslationExtractor.exe'
    if (-not (Test-Path $exe)) { throw "Extracteur introuvable : $exe" }
    New-Item -ItemType Directory -Force $mes | Out-Null
    $todo = @($res | Where-Object { -not $_.modDeTraduction } | Where-Object {
        $log = Join-Path $mes "$($_.packageId).log"
        $Force -or -not (Test-Path $log) -or ($_.derniereMaj -and [datetime]::ParseExact($_.derniereMaj, 'dd/MM/yyyy', $null) -gt (Get-Item $log).LastWriteTime.Date) })
    Write-Host "Mesure de $($todo.Count) mods ($Parallel en parallele)..."
    $running = @()
    foreach ($m in $todo) {
        while (@($running | Where-Object { -not $_.HasExited }).Count -ge $Parallel) { Start-Sleep -Milliseconds 500 }
        $o = Join-Path $mes $m.packageId
        $running += Start-Process -FilePath $exe -ArgumentList @("`"$($m.dossier)`"", '--out', "`"$o`"") -RedirectStandardOutput (Join-Path $mes "$($m.packageId).log") -RedirectStandardError (Join-Path $mes "$($m.packageId).err") -WindowStyle Hidden -PassThru
    }
    $running | ForEach-Object { $_.WaitForExit() }
}
foreach ($r in $res) {
    $cov = ''; $txt = ''
    $log = Join-Path $mes "$($r.packageId).log"
    if (Test-Path $log) {
        $l = Get-Content $log -Raw -Encoding UTF8
        if ($l -match 'Couverture des textes extraits\s*:\s*(\d+)/(\d+)\s*\((\d+)\s*%\)') { $cov = "$($Matches[3]) %"; $txt = "$($Matches[1])/$($Matches[2])" }
        elseif ($l -match '(\d+) entr.es .crites') { $cov = '0 %'; $txt = "0/$($Matches[1])" }
        else { $cov = 'echec (voir .log/.err)' }
    }
    $r | Add-Member couverture $cov -Force; $r | Add-Member textes $txt -Force
}
$res = $res | Sort-Object modDeTraduction, @{ e = 'clesFr'; Descending = $true }
$res | Export-Csv $Out -Delimiter ';' -Encoding UTF8 -NoTypeInformation
"total: $(@($res).Count) ; hors mods de traduction: $(@($res | ? { -not $_.modDeTraduction }).Count) ; 1.7: $(@($res | ? { -not $_.modDeTraduction -and $_.versions -match '1\.7' }).Count)"
