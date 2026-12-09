<#
.SYNOPSIS
    Maintenance des extractions : retrouve les mods du pack modifiés depuis leur extraction dans
    TranslationExtractTool\out\ et ne réextrait que ceux-là (fusion, jamais --fresh).

.DESCRIPTION
    Pour chaque mod de Families.json, le script résout le dossier que l'extracteur prend (même règle que
    GameEnv.BestCopy : copie officielle, puis celle qui déclare la version du jeu, puis la plus haute version
    déclarée inférieure) et calcule sa signature :
        - workshop : le manifeste Steam installé (steamapps\workshop\appworkshop_294100.acf, lecture seule) ;
        - dossier Mods du jeu : la date du fichier le plus récent du mod.
    L'état de la dernière extraction est gardé dans out\_maintenance\extractions.csv
    (packageId ; dossier ; signature ; versionJeu ; extraitLe), commité avec out\.

    Un mod est à réextraire quand :
        - jamais extrait (pas de out\<id>\report.txt) ;
        - extrait pour une autre version du jeu (en-tête de report.txt) ;
        - pas d'état enregistré (lancer -Init après une réextraction complète) ;
        - l'extracteur prend maintenant une autre copie du mod ;
        - sa signature a changé (mise à jour du workshop téléchargée).
    Les mods absents du disque sont signalés et ignorés.

    Lecture seule du jeu, du workshop et du .acf. N'écrit que dans out\ (par l'extracteur, et l'état) et dans
    Inventaire\work\maintenance\ (journaux, relevé CSV).

.PARAMETER Apply
    Réextrait les mods trouvés, puis enregistre leur nouvel état. Sans -Apply : liste seulement.

.PARAMETER Init
    Enregistre l'état actuel de tous les mods déjà extraits pour la version du jeu, sans rien extraire (après une
    réextraction complète). Un mod dont un fichier est plus récent que son report.txt n'est pas enregistré : il
    a changé pendant ou après son extraction et reste à réextraire.

.PARAMETER Only
    Limite aux packageIds donnés (séparés par des virgules, entre guillemets).

.PARAMETER Parallel
    Extractions simultanées avec -Apply (défaut 8 : l'extracteur n'utilise qu'un cœur, 0,5 à 3 Go de mémoire selon le mod ; mesuré le 06/12/2026 sur 16 cœurs et 62 Go).

.EXAMPLE
    .\Update-Extractions.ps1                 # liste les mods à réextraire
    .\Update-Extractions.ps1 -Apply          # les réextrait
    .\Update-Extractions.ps1 -Init           # état de départ après une réextraction complète
#>
[CmdletBinding()]
param(
    [switch]$Apply,
    [switch]$Init,
    [string]$Only,
    [int]$Parallel = 8,
    [string]$GamePath = 'C:\Program Files (x86)\Steam\steamapps\common\RimWorld',
    [string]$WorkshopPath = 'C:\Program Files (x86)\Steam\steamapps\workshop\content\294100'
)
$ErrorActionPreference = 'Stop'
if ($Apply -and $Init) { throw '-Apply et -Init ne se combinent pas.' }
$root = $PSScriptRoot
$tool = Join-Path (Split-Path $root -Parent) 'TranslationExtractTool'
$outRoot = Join-Path $tool 'out'
$exe = Join-Path $tool 'bin\Release\net10.0\TranslationExtractor.exe'
$stateDir = Join-Path $outRoot '_maintenance'
$stateFile = Join-Path $stateDir 'extractions.csv'
$workDir = Join-Path $root 'Inventaire\work\maintenance'
$acf = Join-Path (Split-Path $WorkshopPath -Parent | Split-Path -Parent) 'appworkshop_294100.acf'
$gameVer = [regex]::Match((Get-Content (Join-Path $GamePath 'Version.txt') -Raw), '^\d+\.\d+').Value
Write-Host "Version du jeu : $gameVer"

if (@(Get-Process TranslationExtractor -ErrorAction SilentlyContinue).Count -and ($Apply -or $Init)) {
    throw "Une extraction tourne déjà (TranslationExtractor) : attendre sa fin avant -Apply ou -Init."
}

# ---------- mods of the pack ----------
$families = Get-Content (Join-Path $root 'Families.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$ids = New-Object System.Collections.Generic.List[string]
foreach ($f in $families) { foreach ($m in $f.mods) { $id = ([string]$m.packageId).ToLowerInvariant(); if (-not $ids.Contains($id)) { $ids.Add($id) } } }
if ($Only) {
    $want = @($Only -split ',' | ForEach-Object { $_.Trim().ToLowerInvariant() } | Where-Object { $_ })
    foreach ($w in $want) { if (-not $ids.Contains($w)) { throw "-Only : $w n'est dans aucune famille de Families.json" } }
    $ids = [System.Collections.Generic.List[string]]$want
}

# ---------- installed copies (workshop + Mods), same choice as the extractor ----------
$copies = @{}
function Add-Copy([string]$dir, [string]$src) {
    $about = Join-Path $dir 'About\About.xml'
    if (-not (Test-Path $about)) { return }
    try { [xml]$x = Get-Content $about -Raw -Encoding UTF8 } catch { return }
    $pid0 = [string]$x.ModMetaData.packageId
    if (-not $pid0) { return }
    $p = ($pid0.Trim().ToLowerInvariant() -replace '_steam$', '')
    $vers = @($x.ModMetaData.supportedVersions.li | ForEach-Object { [string]$_ } | ForEach-Object { $_.Trim() })
    if (-not $copies[$p]) { $copies[$p] = @() }
    $copies[$p] += [pscustomobject]@{ dir = $dir; src = $src; versions = $vers; name = Split-Path $dir -Leaf }
}
foreach ($d in Get-ChildItem $WorkshopPath -Directory) { Add-Copy $d.FullName 'workshop' }
foreach ($d in Get-ChildItem (Join-Path $GamePath 'Mods') -Directory) { Add-Copy $d.FullName 'local' }
$cur = [version]$gameVer
function Get-BestCopy([string]$id) {
    $l = @($copies[$id])
    if ($l.Count -eq 0) { return $null }
    if ($l.Count -eq 1) { return $l[0] }
    return $l | Sort-Object @{ e = { if ($_.versions -contains $gameVer) { 1 } else { 0 } }; d = $true },
        @{ e = { @($_.versions | ForEach-Object { $v = $null; if ([version]::TryParse($_, [ref]$v) -and $v -le $cur) { $v } } | Sort-Object -Descending | Select-Object -First 1) }; d = $true } |
        Select-Object -First 1
}

# ---------- Steam manifests of the installed workshop items ----------
$manifest = @{}
if (Test-Path $acf) {
    $t = [System.IO.File]::ReadAllText($acf)
    $i = $t.IndexOf('"WorkshopItemsInstalled"'); $j = $t.IndexOf('"WorkshopItemDetails"')
    if ($i -ge 0) {
        $block = if ($j -gt $i) { $t.Substring($i, $j - $i) } else { $t.Substring($i) }
        foreach ($m in [regex]::Matches($block, '"(\d+)"\s*\{[^}]*?"manifest"\s*"(\d+)"')) { $manifest[$m.Groups[1].Value] = $m.Groups[2].Value }
    }
} else { Write-Warning "Fichier Steam introuvable : $acf (signature des mods du workshop par date de fichier)" }
function Get-NewestFileTicks([string]$dir) {
    $n = 0L
    foreach ($f in Get-ChildItem $dir -Recurse -File -Force -ErrorAction SilentlyContinue) { if ($f.LastWriteTimeUtc.Ticks -gt $n) { $n = $f.LastWriteTimeUtc.Ticks } }
    return $n
}
function Get-Signature($c) {
    if ($c.src -eq 'workshop' -and $manifest.ContainsKey($c.name)) { return "manifest:$($manifest[$c.name])" }
    return "fichiers:$(Get-NewestFileTicks $c.dir)"
}

# ---------- previous state ----------
$state = @{}
if (Test-Path $stateFile) { foreach ($r in Import-Csv $stateFile -Delimiter ';' -Encoding UTF8) { $state[$r.packageId] = $r } }
function Save-State {
    New-Item -ItemType Directory -Force $stateDir | Out-Null
    $state.Values | Sort-Object packageId | Select-Object packageId, dossier, signature, versionJeu, extraitLe |
        Export-Csv $stateFile -Delimiter ';' -NoTypeInformation -Encoding UTF8
}

# ---------- what changed ----------
$rows = @()
$absent = @()
foreach ($id in $ids) {
    $c = Get-BestCopy $id
    if (-not $c) { $absent += $id; continue }
    $rep = Join-Path $outRoot "$id\report.txt"
    $repVer = $null; $repTime = $null
    if (Test-Path $rep) {
        $repTime = (Get-Item $rep).LastWriteTimeUtc
        $h = [regex]::Match((Get-Content $rep -TotalCount 1 -Encoding UTF8), 'version jeu (\S+)')
        if ($h.Success) { $repVer = $h.Groups[1].Value }
    }
    $sig = Get-Signature $c
    $s = $state[$id]
    $why = $null
    if (-not $repTime) { $why = 'jamais extrait' }
    elseif ($repVer -ne $gameVer) { $why = "extrait en $repVer" }
    elseif ($Init) {
        # baseline: the mod must not have changed after its extraction
        if ((Get-NewestFileTicks $c.dir) -gt $repTime.Ticks) { $why = 'fichiers plus récents que l''extraction' }
        else { $state[$id] = [pscustomobject]@{ packageId = $id; dossier = $c.dir; signature = $sig; versionJeu = $gameVer; extraitLe = $repTime.ToLocalTime().ToString('yyyy-MM-dd HH:mm') } }
    }
    elseif (-not $s) { $why = 'pas d''état (lancer -Init après une réextraction complète)' }
    elseif ($s.dossier -ne $c.dir) { $why = 'autre copie du mod' }
    elseif ($s.signature -ne $sig) { $why = 'mis à jour' }
    if ($why) { $rows += [pscustomobject]@{ packageId = $id; raison = $why; dossier = $c.dir; signature = $sig } }
}
if ($absent.Count) { Write-Host "Absents du disque (ignorés) : $($absent.Count) : $($absent -join ', ')" -ForegroundColor DarkYellow }
if ($Init) {
    Save-State
    Write-Host "État enregistré pour $($state.Count) mods ($stateFile)." -ForegroundColor Cyan
}
if (-not $rows.Count) { Write-Host 'Aucun mod à réextraire.' -ForegroundColor Green; return }
Write-Host "Mods à réextraire : $($rows.Count)" -ForegroundColor Cyan
$rows | Group-Object raison | Sort-Object Count -Descending | ForEach-Object { Write-Host ("  {0,4}  {1}" -f $_.Count, $_.Name) }
$rows | Select-Object -First 40 | ForEach-Object { Write-Host "  $($_.packageId)  ($($_.raison))" }
if ($rows.Count -gt 40) { Write-Host "  … (liste complète avec -Apply, ou -Only)" }
if (-not $Apply) { return }

# ---------- re-extraction ----------
if (-not (Test-Path $exe)) { throw "Extracteur introuvable : $exe (dotnet build -c Release dans TranslationExtractTool)" }
$stamp = Get-Date -Format 'yyyyMMdd-HHmm'
$logs = Join-Path $workDir "logs_$stamp"
New-Item -ItemType Directory -Force $logs | Out-Null
$running = @()
foreach ($r in $rows) {
    while (@($running | Where-Object { -not $_.p.HasExited }).Count -ge $Parallel) { Start-Sleep -Milliseconds 300 }
    $p = Start-Process -FilePath $exe -ArgumentList @($r.packageId) -WorkingDirectory $tool -WindowStyle Hidden -PassThru `
        -RedirectStandardOutput (Join-Path $logs "$($r.packageId).log") -RedirectStandardError (Join-Path $logs "$($r.packageId).err")
    $null = $p.Handle   # PS 5.1: without a cached handle, ExitCode stays $null once the process has exited
    $running += [pscustomobject]@{ r = $r; p = $p }
}
$running | ForEach-Object { $_.p.WaitForExit() }

$report = @()
foreach ($x in $running) {
    $id = $x.r.packageId
    $log = Get-Content (Join-Path $logs "$id.log") -Raw -Encoding UTF8
    $err = Get-Item (Join-Path $logs "$id.err")
    $m = [regex]::Match([string]$log, '(\d+) entrées écrites.*?(\d+) traductions conservées, (\d+) EN modifiés, (\d+) obsolètes')
    $ok = $x.p.ExitCode -eq 0 -and $err.Length -eq 0 -and $m.Success
    if ($ok) {
        $state[$id] = [pscustomobject]@{ packageId = $id; dossier = $x.r.dossier; signature = $x.r.signature; versionJeu = $gameVer; extraitLe = (Get-Date).ToString('yyyy-MM-dd HH:mm') }
    }
    $report += [pscustomobject]@{
        packageId = $id; raison = $x.r.raison; etat = $(if ($ok) { 'ok' } else { 'ERREUR' })
        entrees = $(if ($m.Success) { [int]$m.Groups[1].Value }); conservees = $(if ($m.Success) { [int]$m.Groups[2].Value })
        aTraduire = $(if ($m.Success) { [int]$m.Groups[1].Value - [int]$m.Groups[2].Value }); enModifies = $(if ($m.Success) { [int]$m.Groups[3].Value })
        obsoletes = $(if ($m.Success) { [int]$m.Groups[4].Value })
    }
}
Save-State
$csv = Join-Path $workDir "Maintenance_$stamp.csv"
$report | Export-Csv $csv -Delimiter ';' -NoTypeInformation -Encoding UTF8
$report | Format-Table packageId, raison, etat, entrees, aTraduire, enModifies, obsoletes -AutoSize | Out-String -Width 220 | Write-Host
$changed = @($report | Where-Object { $_.etat -eq 'ok' -and ($_.aTraduire -gt 0 -or $_.enModifies -gt 0 -or $_.obsoletes -gt 0) } | ForEach-Object packageId)
$bad = @($report | Where-Object etat -ne 'ok')
Write-Host "Relevé : $csv ; journaux : $logs" -ForegroundColor Cyan
if ($bad.Count) { Write-Warning "Extractions en erreur (état non enregistré, à relancer) : $(($bad | ForEach-Object packageId) -join ', ')" }
if ($changed.Count) {
    Write-Host "Mods dont les textes ont changé : $($changed.Count). Suite (Methode.md, « Maintenance des mods ») :" -ForegroundColor Yellow
    Write-Host "  pour chaque mod : extract.cmd --fill-official <id>, puis extract.cmd --fill-tm <id> --tm-global"
    Write-Host "  extract.cmd --export-todo '$($changed -join ',')'   puis traduction des TODO, relecture des ATTENTION"
    Write-Host "  .\Sync-Translations.ps1 -Only '$($changed -join ',')'"
} else { Write-Host 'Aucun texte changé : rien à traduire ni à synchroniser.' -ForegroundColor Green }
