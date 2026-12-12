<#
.SYNOPSIS
    Inventaire des mods à traduire : liste des mods actifs (et des mods inactifs d'une même série),
    volume de texte, français embarqué, traductions de référence, famille proposée.

.DESCRIPTION
    1. Scan (Scan\InventoryScan) : lit ModsConfig.xml, le workshop et le dossier Mods du jeu (lecture seule)
       -> work\inventory.csv (volume estimé, dossiers French, dépendances…).
    2. Mesure : lance l'extracteur (sortie dans work\, jamais dans out\ ni dans un mod) sur les mods qui
       embarquent du français (couverture réelle) et sur les plus gros volumes estimés.
    3. Classement -> Inventaire_mods.csv (une ligne par mod) et Synthese_familles.csv.
       Choix manuels de Choix_familles.csv en priorité ; sinon, dans l'ordre : série (packageId/auteur, tableau $series),
       add-on (dépendance ou loadAfter VE), auteur ferny, thème DLC au nom du mod, famille existante de Families.json,
       thème (domaine de mods_audit\mods_inventaire.csv), sinon Other (détail : README.md).
    4. Traductions tierces -> Traductions_tierces.csv : pour chaque mod [Fr] actif d'un autre auteur, cibles actives
       non couvertes et colonne desactivable (lit l'avancement dans out\).
    Les mods de traduction (ex. [Fr] de Joedox) ne sont jamais à traduire : ils servent seulement de
    référence (colonne referenceFr). Un mod dont le français embarqué couvre >= 95 % est exclu ; sinon il est
    à traduire en entier.

.PARAMETER SkipScan
    Réutilise work\inventory.csv.
.PARAMETER SkipMeasure
    Ne lance pas l'extracteur (réutilise les mesures déjà présentes dans work\).
.PARAMETER MeasureTop
    Nombre de mods à plus gros volume estimé à mesurer avec l'extracteur (défaut 30).
.PARAMETER Parallel
    Extractions simultanées (défaut 4).

.EXAMPLE
    .\New-Inventaire.ps1
    .\New-Inventaire.ps1 -SkipScan -SkipMeasure
#>
[CmdletBinding()]
param([switch]$SkipScan, [switch]$SkipMeasure, [int]$MeasureTop = 30, [int]$Parallel = 4)

$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot
$rimRoot = Split-Path (Split-Path $here -Parent) -Parent
$work = Join-Path $here 'work'
$Workshop = 'C:\Program Files (x86)\Steam\steamapps\workshop\content\294100'
$GameMods = 'C:\Program Files (x86)\Steam\steamapps\common\RimWorld\Mods'
$extractor = Join-Path $rimRoot 'TranslationExtractTool\bin\Release\net10.0\TranslationExtractor.exe'
$outRoot = Join-Path $rimRoot 'TranslationExtractTool\out'
New-Item -ItemType Directory -Force $work | Out-Null
# version du jeu installé (Version.txt : "1.7.5028 rev893" -> "1.7")
$gameVer = [regex]::Match((Get-Content (Join-Path (Split-Path $GameMods -Parent) 'Version.txt') -Raw), '^\d+\.\d+').Value
Write-Host "Version du jeu : $gameVer"

# ---------- 1. scan ----------
$invCsv = Join-Path $work 'inventory.csv'
if (-not $SkipScan) {
    Write-Host 'Scan des mods installés…'
    & dotnet build (Join-Path $here 'Scan\InventoryScan.csproj') -c Release -nologo -v q -o (Join-Path $work 'scan-bin') | Out-Null
    if ($LASTEXITCODE -ne 0) { throw 'Compilation du scanner échouée.' }
    & dotnet (Join-Path $work 'scan-bin\InventoryScan.dll') $invCsv
}
$raw = Import-Csv $invCsv -Delimiter ';' -Encoding UTF8
# doublons de packageId (ex. DMS 1.6 et DMS 1.7 publiés séparément) : une ligne, la copie active, puis celle qui déclare la version du jeu,
# puis la plus fournie
$inv = $raw | Group-Object packageId | ForEach-Object { $_.Group | Sort-Object @{e = { $_.actif }; d = $true }, @{e = { ",$($_.versions)," -match ",$([regex]::Escape($gameVer))," }; d = $true }, @{e = { [int]$_.totalEstime }; d = $true } | Select-Object -First 1 }
$byPid = @{}; foreach ($r in $inv) { $byPid[$r.packageId] = $r }

$reTrad = '(?i)fran[cç]ais|french|\[fr\]|\bfr\b|traduction|translat'
# mod de traduction : nom explicite sans contenu propre (ex. Qux, dont les dossiers French ne sont déclarés que pour 1.7),
# ou français sans aucun contenu propre
function Is-Trad($r) {
    ($r.nom -match $reTrad -and ($r.frDossiers -or ([int]$r.defsTexte + [int]$r.keyedEN) -lt 5)) -or
    ($r.frDossiers -and $r.defsTexte -eq '0' -and $r.keyedEN -eq '0' -and $r.dll -eq '0' -and $r.patchsTexte -eq '0')
}
function Is-Candidate($r) { $r.actif -eq '1' -and [int]$r.totalEstime -gt 0 -and -not (Is-Trad $r) -and $r.auteurs -notmatch 'Dibolic' }

# ---------- 2. mesure avec l'extracteur ----------
$measureDir = Join-Path $work 'mesures'
New-Item -ItemType Directory -Force $measureDir | Out-Null
if (-not $SkipMeasure) {
    if (-not (Test-Path $extractor)) { throw "Extracteur introuvable : $extractor (dotnet build -c Release dans TranslationExtractTool)" }
    $cand = @($inv | Where-Object { Is-Candidate $_ })
    $ids = @($cand | Where-Object frDossiers | ForEach-Object packageId)
    $ids += @($cand | Where-Object { -not (Test-Path (Join-Path $outRoot $_.packageId)) } | Sort-Object { [int]$_.totalEstime } -Descending | Select-Object -First $MeasureTop | ForEach-Object packageId)
    $ids = @($ids | Select-Object -Unique | Where-Object { -not (Test-Path (Join-Path $measureDir "$_.log")) })
    Write-Host "Mesure de $($ids.Count) mods avec l'extracteur ($Parallel en parallèle, ~20 s chacun)…"
    $running = @()
    foreach ($id in $ids) {
        while (@($running | Where-Object { -not $_.HasExited }).Count -ge $Parallel) { Start-Sleep -Milliseconds 500 }
        $running += Start-Process -FilePath $extractor -ArgumentList @($id, '--out', "`"$(Join-Path $measureDir $id)`"") -RedirectStandardOutput (Join-Path $measureDir "$id.log") -RedirectStandardError (Join-Path $measureDir "$id.err") -WindowStyle Hidden -PassThru
    }
    $running | ForEach-Object { $_.WaitForExit() }
}
$measured = @{}
foreach ($log in Get-ChildItem $measureDir -File | Where-Object Extension -eq '.log') {
    $t = Get-Content $log.FullName -Raw -Encoding UTF8
    $id = $log.BaseName
    $m = [regex]::Match($t, 'Couverture des textes extraits : (\d+)/(\d+)')
    $o = [regex]::Match($t, '(\d+) entrées écrites')
    $unused = 0
    $rep = Join-Path (Join-Path $measureDir $id) 'report.txt'
    if (Test-Path $rep) { $u = [regex]::Match((Get-Content $rep -Raw -Encoding UTF8), 'aucune entrée extraite \(obsolètes ou noms différents\) : (\d+)'); if ($u.Success) { $unused = [int]$u.Groups[1].Value } }
    if ($m.Success) { $measured[$id] = [pscustomobject]@{ done = [int]$m.Groups[1].Value; total = [int]$m.Groups[2].Value; unused = $unused } }
    elseif ($o.Success) { $measured[$id] = [pscustomobject]@{ done = -1; total = [int]$o.Groups[1].Value; unused = 0 } }
}
# Mod avec français embarqué mais sans mesure ci-dessus (inactif d'une série, mod de traduction gardé par choix manuel...) :
# la couverture est lue dans le report.txt de son extraction dans out\ (section « Traduction déjà fournie »), si elle existe.
foreach ($r in $inv) {
    if (-not $r.frDossiers -or $measured[$r.packageId]) { continue }
    $rep = Join-Path (Join-Path $outRoot $r.packageId) 'report.txt'
    if (-not (Test-Path $rep)) { continue }
    $txt = Get-Content $rep -Raw -Encoding UTF8
    $m = [regex]::Match($txt, 'Couverture des textes extraits : (\d+)/(\d+)')
    if (-not $m.Success) { continue }
    $u = [regex]::Match($txt, 'aucune entrée extraite \(obsolètes ou noms différents\) : (\d+)')
    $measured[$r.packageId] = [pscustomobject]@{ done = [int]$m.Groups[1].Value; total = [int]$m.Groups[2].Value; unused = $(if ($u.Success) { [int]$u.Groups[1].Value } else { 0 }) }
}

# mods déjà extraits dans out\ : nombre exact d'entrées
$outCount = @{}
foreach ($d in Get-ChildItem $outRoot -Directory -ErrorAction SilentlyContinue) {
    $fr = Join-Path $d.FullName 'Languages\French'; if (-not (Test-Path $fr)) { continue }
    $n = 0; foreach ($f in Get-ChildItem $fr -Recurse -Filter *.xml) { try { [xml]$xd = Get-Content $f.FullName -Raw -Encoding UTF8; $n += @($xd.LanguageData.ChildNodes | Where-Object { $_.NodeType -eq 'Element' }).Count } catch {} }
    $outCount[$d.Name] = $n
}

# ---------- 3. classement ----------
$aud = Import-Csv (Join-Path $rimRoot 'mods_audit\mods_inventaire.csv') -Delimiter ';' -Encoding UTF8
$dom = @{}; foreach ($r in $aud) { $dom[$r.packageId.ToLower()] = ($r.domaine -replace '^(\d+).*', '$1') }
$fam = Get-Content (Join-Path (Split-Path $here -Parent) 'Families.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$existing = @{}; foreach ($f in $fam) { foreach ($m in $f.mods) { $existing[$m.packageId.ToLower()] = ($f.folder -replace '^FrenchPack_', '') } }

# traductions de référence (mods [Fr] d'autres auteurs) : cibles par IfModActive (toutes versions) + dépendances
$refs = @{}
$tradTargets = New-Object System.Collections.Generic.List[object]   # (mod de traduction, cibles) pour Traductions_tierces.csv
foreach ($r in $inv | Where-Object { (Is-Trad $_) -and $_.auteurs -notmatch 'Dibolic' }) {
    $root = if ($r.source -eq 'local') { Join-Path $GameMods $r.dossier } else { Join-Path $Workshop $r.dossier }
    $targets = New-Object System.Collections.Generic.HashSet[string]
    foreach ($lf in Get-ChildItem $root -Filter 'LoadFolders*.xml' -ErrorAction SilentlyContinue) {
        foreach ($m in [regex]::Matches((Get-Content $lf.FullName -Raw -Encoding UTF8), 'IfModActive(?:All)?="([^"]+)"')) { foreach ($x in $m.Groups[1].Value.Split(',')) { [void]$targets.Add($x.Trim().ToLower()) } }
    }
    foreach ($x in ($r.deps + ',' + $r.loadAfter).Split(',')) { if ($x) { [void]$targets.Add($x.Trim().ToLower()) } }
    $label = "{0}{1}" -f $r.nom, $(if ($r.actif -eq '1') { '' } else { ' (inactif)' })
    foreach ($t in $targets) { if ($t -notmatch '^ludeon\.') { if (-not $refs[$t]) { $refs[$t] = @() }; $refs[$t] += $label } }
    $tradTargets.Add([pscustomobject]@{ mod = $r; targets = @($targets | Where-Object { $_ -notmatch '^(ludeon\.|brrainz\.harmony$|unlimitedhugs\.hugslib$)' }) })
}

# séries (premier match gagne) ; f = famille proposée (dossier FrenchPack_<f>)
$series = @(
    [pscustomobject]@{ f = 'Psycasts'; re = '^(vanillaexpanded\.vpsycastse|vanillaexpanded\.vpe\.|vpe\.)'; why = 'série VPE (Vanilla Psycasts Expanded et ses chemins)' }
    [pscustomobject]@{ f = 'VanillaExpanded'; re = '^(vanillaracesexpanded\.|vanillaexpanded\.vgeneticse)'; why = 'Vanilla Expanded : races et génétique' }
    [pscustomobject]@{ f = 'VanillaExpanded'; re = '^(oskarpotocki\.vfe\.|oskarpotocki\.vanillafactionsexpanded|vanillaquestsexpanded\.|vanillaexpanded\.(vee|outposts|vexploratione|vanillatradingexpanded|achievements|vanomalyeinsanity)$|vanillastorytellersexpanded\.|vse\.|ve\.vanillachristmasexpanded)'; why = 'Vanilla Expanded : factions, quêtes, événements' }
    [pscustomobject]@{ f = 'VanillaExpanded'; re = '^vanillaexpanded\.(vmemese|ideo\.\w+|vieat|viehar|viesas|vanillasocialinteractionsexpanded|vanillabackstoriesexpanded|backgrounds|vanillatraitsexpanded|skills|vbookse|vanillaaspirationsexpanded|vhe)$'; why = 'Vanilla Expanded : idéologie, société, colons' }
    [pscustomobject]@{ f = 'VanillaExpanded'; re = '^vanillaexpanded\.(vcooke\w*|vbrewe\w*|vplantse\w*|vpeflowers|vanillaanimalsexpanded|vae(endandext|roy|waste|as|au|bf|cd|caves|d|ed|is|tf|tr|tu)|vcef|vanillafoodvarietyexpanded|vnutriente)$'; why = 'Vanilla Expanded : cuisine, plantes, animaux' }
    [pscustomobject]@{ f = 'VanillaExpanded'; re = '^vanillaexpanded\.(vwe\w*|vappe|vaeaccessories|varme|vpersonaweaponse)$'; why = 'Vanilla Expanded : armes, vêtements, armures' }
    [pscustomobject]@{ f = 'VanillaExpanded'; re = '^vanillaexpanded\.(vfe\w*|temperature|vtexe|recycling|helixiengas|vchemfuele)$'; why = 'Vanilla Expanded : mobilier, production, énergie' }
    [pscustomobject]@{ f = 'Odyssey'; re = '^vanillaexpanded\.gravship'; why = 'Odyssey : Vanilla Gravship Expanded' }
    [pscustomobject]@{ f = 'Vehicules'; re = '^(oskarpotocki\.vanillavehiclesexpanded|smashphil\.vehicleframework|rimthunder|aoba\.rimthunder|aoba\.motorization)'; why = 'véhicules (Vehicle Framework, VVE, RimThunder, Engine Industries)' }
    [pscustomobject]@{ f = 'Aoba'; re = '^aoba\.(exosuit|deadmanswitch\.mobiledragoon)'; why = 'AOBA : Exosuit Framework et MobileDragoon' }
    [pscustomobject]@{ f = 'Aoba'; re = '^aoba\.deadmanswitch\.'; why = "AOBA : The Dead Man's Switch" }
    [pscustomobject]@{ f = 'Aoba'; re = '^(breadmo\.cinders|xmb\.)'; why = 'AOBA / Bread MO : Cinders of the Embergarden et série « Ancient … »' }
    [pscustomobject]@{ f = 'Alpha'; re = '^sarg\.'; why = 'série Alpha (Sarg)' }
    [pscustomobject]@{ f = 'HighTech'; re = 'celetech'; why = 'série CeleTech' }
    [pscustomobject]@{ f = 'Aoba'; re = '^aoba\.'; why = 'AOBA : Fortifications, framework, tentes…' }
    [pscustomobject]@{ f = 'Progression'; re = '^(cruesoe\.progressionless|ferny\.progression)'; why = 'séries ProgressionLESS (Cruesoe) et Progression (ferny)' }
)
# dépendances trop générales pour désigner une série
$generic = @('brrainz.harmony', 'oskarpotocki.vanillafactionsexpanded.core', 'unlimitedhugs.hugslib', 'imranfish.xmlextensions', 'ebsg.framework', 'erdelf.humanoidalienraces', 'owlchemist.cherrypicker', 'ludeon.rimworld')
# thèmes : domaine de l'audit -> famille
$themes = @{ '01' = 'Other'; '02' = 'Interface'; '22' = 'Interface'; '23' = 'Interface'; '03' = 'Colons'; '14' = 'Colons'; '17' = 'Colons'
    '04' = 'Equipement'; '05' = 'Vehicules'; '06' = 'Biotech'; '07' = 'Ideologie'; '08' = 'Biotech'; '09' = 'Biomes'; '10' = 'Biomes'; '11' = 'Production'
    '12' = 'Medecine'; '13' = 'Construction'; '19' = 'Construction'; '15' = 'Factions'; '16' = 'Ideologie'; '18' = 'Factions'; '20' = 'Construction'; '21' = 'Construction'; '24' = 'Other' }

function SeriesOf($r) {
    foreach ($ser in $series) { if ($r.packageId -match $ser.re) { return $ser } }
    if ($r.auteurs -match 'Sarg Bjornson' -and $r.nom -match '^Alpha ') { return ($series | Where-Object { $_.f -eq 'Alpha' }) }
    return $null
}
# Classement complet ; $pre = choix manuels (packageId -> famille), posés après les séries et avant les dépendances :
# les add-ons d'un mod déplacé à la main le suivent. Une série ou une dépendance l'emporte sur la famille existante,
# mais la famille existante (choisie à la main) l'emporte sur le thème de l'audit, moins fiable.
function Classify($pre) {
$assign = @{}; $reason = @{}; $central = @{}
foreach ($r in $inv) {
    $ser = SeriesOf $r
    if ($ser) { $assign[$r.packageId] = $ser.f; $reason[$r.packageId] = $ser.why }
}
foreach ($id in $pre.Keys) { if ($byPid[$id]) { $assign[$id] = $pre[$id]; $reason[$id] = 'choix manuel' } }
# add-on : dépendance déclarée à un mod central d'une famille
for ($pass = 0; $pass -lt 3; $pass++) {
    foreach ($r in $inv) {
        if ($assign[$r.packageId]) { continue }
        foreach ($d in ($r.deps -split ',')) {
            $d = $d.Trim(); if (-not $d -or $generic -contains $d) { continue }
            if ($assign[$d] -and $byPid[$d]) { $assign[$r.packageId] = $assign[$d]; $reason[$r.packageId] = "add-on de $($byPid[$d].nom)"; $central[$r.packageId] = $d; break }
        }
    }
}
# add-on Vanilla Expanded qui ne cite le mod VE qu'en loadAfter (ex. Vanilla Outposts Expanded: Additional Outposts) :
# retenu si le nom évoque la série et si tous ses loadAfter VE mènent à une même famille
foreach ($r in $inv) {
    if ($assign[$r.packageId] -or $r.nom -notmatch '(?i)vanilla|\bV[A-Z]{1,3}E\b|\bVFE|\bVQE|\bVOE|\bVRE|\bVPE|\bVVE|\bVGE|outpost') { continue }
    $la = @(($r.loadAfter -split ',') | ForEach-Object { $_.Trim() } | Where-Object { $_ -and $generic -notcontains $_ -and $_ -match '^(vanillaexpanded|oskarpotocki|vanillaquestsexpanded|vanillaracesexpanded)\.' -and $assign[$_] })
    $fams = @($la | ForEach-Object { $assign[$_] } | Select-Object -Unique)
    if ($fams.Count -eq 1) { $assign[$r.packageId] = $fams[0]; $reason[$r.packageId] = "add-on de $($byPid[$la[0]].nom) (loadAfter)"; $central[$r.packageId] = $la[0] }
}
# autres mods de ferny (outils et correctifs liés à Progression) : par auteur ; ses mods inactifs sont aussi listés
foreach ($r in $inv) { if (-not $assign[$r.packageId] -and $r.packageId -match '^ferny\.') { $assign[$r.packageId] = 'Progression'; $reason[$r.packageId] = 'auteur ferny (Progression)' } }
# thèmes reconnus au nom du mod : prison seulement, Hospitality et Gastronomy (invités, restaurant) -> Factions ; biosculpteur -> Medecine ; enfants -> Biotech ; abattage -> Production ; animaux -> Biomes, sauf les constructions (lits, enclos…)
foreach ($r in $inv) {
    if ($assign[$r.packageId]) { continue }
    if ($r.nom -match '(?i)prison|arrest') { $assign[$r.packageId] = 'Factions'; $reason[$r.packageId] = 'prison (nom du mod)' }
    elseif ($r.nom -match '(?i)\bhospitality\b|gastronomy') { $assign[$r.packageId] = 'Factions'; $reason[$r.packageId] = 'Hospitality / Gastronomy (nom du mod)' }
    elseif ($r.nom -match '(?i)biosculpt|bioform|bioregen') { $assign[$r.packageId] = 'Medecine'; $reason[$r.packageId] = 'biosculpteur (nom du mod)' }
    elseif ($r.nom -match '(?i)\bchild|\bkids?\b|growth (moment|speed|choice|tier)|parenting|\bcrib\b|floor ?drawing|daycare|orphanage') { $assign[$r.packageId] = 'Biotech'; $reason[$r.packageId] = 'enfants (nom du mod)' }
    elseif ($r.nom -match '(?i)slaughter|butcher') { $assign[$r.packageId] = 'Production'; $reason[$r.packageId] = 'abattage (nom du mod)' }
    elseif ($r.nom -match '(?i)animal|livestock|\btam(e|er|ing)\b|\btraining\b' -and $r.nom -notmatch '(?i)\bbeds?\b|\bpens?\b|barn|kennel|hutch|stable|cage|trough|fence|door') { $assign[$r.packageId] = 'Biomes'; $reason[$r.packageId] = 'animaux (nom du mod)' }
}
# thème DLC reconnu au nom du mod (Odyssey avant Anomaly) ; la série ou l'add-on l'emporte
$dlcKeywords = @(
    [pscustomobject]@{ f = 'Odyssey'; re = '(?i)odyssey|grav ?ship|gravjump|gravtech|gravlock|gravcore|grav ?engine|vacuum|\bvac ?(suit|slip|door)|asteroid|substructure|space ?station|shuttle|spacefar|in space|space ?services' }
    [pscustomobject]@{ f = 'Anomaly'; re = '(?i)anomaly|\bentity|entities|\bvoid\b|horax|monolith|bioferrite|deadlife|ghoul|revenant|fleshbeast|fleshmass|creep ?joiner|metalhorror|containment|obelisk|noctol|gorehulk|psychic ritual|shambler|twisted meat|\bcube|grimoire|thaumaphag' }
)
foreach ($r in $inv) {
    if ($assign[$r.packageId]) { continue }
    foreach ($k in $dlcKeywords) { if ($r.nom -match $k.re) { $assign[$r.packageId] = $k.f; $reason[$r.packageId] = "thème DLC $($k.f) (nom du mod)"; break } }
}
# anciennes familles regroupées
$renamed = @{ Fortifications = 'Aoba'; CeleTech = 'HighTech'; DeadManSwitch = 'Aoba'; Exosuit = 'Aoba'; Cinders = 'Aoba'; Genes = 'Biotech'; Implants = 'Medecine' }
foreach ($r in $inv) {
    if ($assign[$r.packageId]) { continue }
    $d = $dom[$r.packageId]; $ex = $existing[$r.packageId]
    if ($ex -and $ex -ne 'Other') { $assign[$r.packageId] = $(if ($renamed[$ex]) { $renamed[$ex] } else { $ex }); $reason[$r.packageId] = 'famille existante (Families.json)' }
    elseif ($d -and $themes[$d]) { $assign[$r.packageId] = $themes[$d]; $reason[$r.packageId] = "thème (domaine $d de l'audit)" }
    else { $assign[$r.packageId] = 'Other'; $reason[$r.packageId] = 'non classé (pas de domaine dans l''audit)' }
}
[pscustomobject]@{ assign = $assign; reason = $reason; central = $central }
}
# choix manuels (Choix_familles.csv : packageId;famille;nom) : seulement là où les règles, après propagation
# aux add-ons, ne donnent pas la bonne famille ; la raison rappelle ce que les règles seules auraient donné
$exclus = @{}  # exclusions décidées à la main (Exclusions.csv : packageId;nom;raison)
$exclCsv = Join-Path $here 'Exclusions.csv'
if (Test-Path $exclCsv) { foreach ($x in Import-Csv $exclCsv -Delimiter ';' -Encoding UTF8) { $exclus[$x.packageId.Trim().ToLowerInvariant()] = $(if ($x.raison -like "Retir* du pack*") { "retiré du pack : exclu" } else { "FR embarqué relu : exclu" }) } }
$inclus = @{}  # embedded French replaced by ours, decided by hand (Inclusions.csv : packageId;nom;raison)
$inclCsv = Join-Path $here 'Inclusions.csv'
if (Test-Path $inclCsv) { foreach ($x in Import-Csv $inclCsv -Delimiter ';' -Encoding UTF8) { $inclus[$x.packageId.Trim().ToLowerInvariant()] = $true } }

$choix = @{}
$choixCsv = Join-Path $here 'Choix_familles.csv'
if (Test-Path $choixCsv) {
    foreach ($c in Import-Csv $choixCsv -Delimiter ';' -Encoding UTF8) {
        $id = "$($c.packageId)".Trim().ToLower(); $f = "$($c.famille)".Trim()
        if ($id -and $f -and $byPid[$id]) { $choix[$id] = $f }
    }
}
$base = Classify @{}
$fin = Classify $choix
$assign = $fin.assign; $reason = $fin.reason; $central = $fin.central
foreach ($id in $choix.Keys) {
    $reason[$id] = if ($base.assign[$id] -eq $choix[$id]) { "choix manuel : garde $($choix[$id]) au lieu de suivre son mod parent déplacé à la main" }
                   else { "choix manuel (règle : $($base.assign[$id]), $($base.reason[$id]))" }
}
foreach ($r in $inv) { $ex = $existing[$r.packageId]; if ($ex -and $ex -ne $assign[$r.packageId]) { $reason[$r.packageId] += " (était dans $ex)" } }

$rows = foreach ($r in $inv) {
    # a manual choice (Choix_familles.csv) keeps a mod the detection takes for a translation mod
    # (ex. Room Quality Colors: only Languages, re-labels Core room stats, its own French is poor)
    if ($r.auteurs -match 'Dibolic' -or ((Is-Trad $r) -and -not $choix[$r.packageId])) { continue }
    $active = $r.actif -eq '1'
    $sameAuthor = $false
    if ($central[$r.packageId]) {
        $ca = ($byPid[$central[$r.packageId]].auteurs -split ',') | ForEach-Object { $_.Trim().ToLower() } | Where-Object { $_ }
        $ma = ($r.auteurs -split ',') | ForEach-Object { $_.Trim().ToLower() } | Where-Object { $_ }
        $sameAuthor = @($ma | Where-Object { $ca -contains $_ }).Count -gt 0
    }
    # inactif : gardé seulement s'il appartient à une série (règle, famille existante, même auteur que le mod central, ou ferny), ou choix manuel
    if (-not $active -and -not ((SeriesOf $r) -or $existing[$r.packageId] -or $choix[$r.packageId] -or $sameAuthor -or $r.packageId -match '^ferny\.')) { continue }
    $est = [int]$r.totalEstime
    $ms = $measured[$r.packageId]
    $n = $est; $how = 'estimation'
    if ($outCount.ContainsKey($r.packageId)) { $n = $outCount[$r.packageId]; $how = 'out\ (extrait)' }
    elseif ($ms) { $n = $ms.total; $how = 'extracteur' }
    # a patch-only mod (VTE Variations: optionalNames added to other mods' defs) is estimated at 0 but its extraction in out\ has entries
    if ($est -eq 0 -and -not $ms -and -not ($outCount.ContainsKey($r.packageId) -and $outCount[$r.packageId] -gt 0)) { $statut = 'rien à traduire' }
    elseif ($r.frDossiers) {
        if ($ms -and $ms.total -gt 0 -and $ms.done -ge 0) {
            $pct = [math]::Round(100.0 * $ms.done / $ms.total)
            if ($pct -ge 95 -and $ms.unused -le [math]::Max(5, $ms.total * 0.05)) { $statut = "FR embarqué à jour ($pct %) : exclu" }
            else { $statut = "FR embarqué incomplet ($pct %, $($ms.unused) clés obsolètes) : tout traduire" }
        }
        else { $statut = 'FR embarqué : couverture à mesurer' }
    }
    elseif ($n -eq 0) { $statut = 'rien à traduire' }
    else { $statut = 'à traduire' }
    if ($exclus[$r.packageId]) { $statut = $exclus[$r.packageId] }
    elseif ($inclus[$r.packageId] -and $statut -match ': exclu$') { $statut = "FR embarqué remplacé (Inclusions.csv) : à traduire" }
    if (-not $active) { $statut = "inactif (série) : $statut" }
    [pscustomobject]@{
        famille = $assign[$r.packageId]; raison = $reason[$r.packageId]; actif = if ($active) { 'oui' } else { 'non' }
        nom = $r.nom; packageId = $r.packageId; auteurs = $r.auteurs; entrees = $n; mesure = $how; statut = $statut
        famillePack = $existing[$r.packageId]; domaineAudit = $dom[$r.packageId]
        referenceFr = (($refs[$r.packageId] | Select-Object -Unique) -join ' ; ')
        workshop = if ($r.source -eq 'workshop') { $r.dossier } else { 'local' }; description = $r.description
    }
}
$rows = @($rows | Sort-Object famille, nom)
$rows | Export-Csv (Join-Path $here 'Inventaire_mods.csv') -Delimiter ';' -Encoding UTF8 -NoTypeInformation

$todo = @($rows | Where-Object { $_.statut -match '(^|: )(à traduire|FR embarqué incomplet|FR embarqué : couverture)' })
$synth = $todo | Group-Object famille | ForEach-Object {
    $g = $_.Group
    [pscustomobject]@{
        famille = $_.Name; mods = $g.Count; inactifs = @($g | Where-Object actif -eq 'non').Count
        entrees = ($g | ForEach-Object { [int]$_.entrees } | Measure-Object -Sum).Sum
        dejaExtraits = @($g | Where-Object mesure -eq 'out\ (extrait)').Count
        avecReferenceFr = @($g | Where-Object referenceFr).Count
        principaux = (($g | Sort-Object { [int]$_.entrees } -Descending | Select-Object -First 5 | ForEach-Object { "$($_.nom) ($($_.entrees))" }) -join ' ; ')
    }
} | Sort-Object famille
$synth | Export-Csv (Join-Path $here 'Synthese_familles.csv') -Delimiter ';' -Encoding UTF8 -NoTypeInformation
"Mods listés : $($rows.Count) ; à traduire : $($todo.Count) (dont inactifs de série : $(@($todo | Where-Object actif -eq 'non').Count)) ; entrées : $(($todo | ForEach-Object { [int]$_.entrees } | Measure-Object -Sum).Sum)"
$synth | Format-Table famille, mods, inactifs, entrees, dejaExtraits, avecReferenceFr -AutoSize | Out-String -Width 200

# ---------- 4. traductions tierces : désactivables ? ----------
# Un mod [Fr] d'un autre auteur est désactivable quand chacune de ses cibles actives est couverte : traduite à 100 % dans out\
# (une entrée vide en anglais compte comme traduite), couverte par Qux, ou sans besoin (français embarqué à jour, rien à traduire).
# Cibles absentes ou inactives : ne bloquent pas (voir Mods_couverts_hors_pack.csv pour les ajouter au pack).
$progress = @{}
foreach ($d in Get-ChildItem $outRoot -Directory -ErrorAction SilentlyContinue) {
    $fr = Join-Path $d.FullName 'Languages\French'; if (-not (Test-Path $fr)) { continue }
    $n = 0; $todoN = 0
    foreach ($f in Get-ChildItem $fr -Recurse -Filter *.xml) {
        try { [xml]$xd = Get-Content $f.FullName -Raw -Encoding UTF8 } catch { continue }
        foreach ($e in @($xd.LanguageData.ChildNodes | Where-Object { $_.NodeType -eq 'Element' })) {
            $n++
            if ($e.InnerText.Trim() -eq 'TODO' -or ($e.Name -eq 'rep' -and $e.SelectSingleNode('trans').InnerText.Trim() -eq 'TODO') -or @($e.ChildNodes | Where-Object { $_.Name -eq 'li' -and $_.InnerText.Trim() -eq 'TODO' }).Count) { $todoN++ }
        }
    }
    $progress[$d.Name.ToLower()] = [pscustomobject]@{ total = $n; faites = $n - $todoN }
}
$rowById = @{}; foreach ($x in $rows) { $rowById[$x.packageId.ToLower()] = $x }
$quxTargets = @($tradTargets | Where-Object { $_.mod.packageId -eq 'qux.traductions' } | ForEach-Object { $_.targets })
$modifs = @{}
$modifCsv = Join-Path $here 'Traductions_tierces_modifications.csv'
if (Test-Path $modifCsv) { foreach ($m in Import-Csv $modifCsv -Delimiter ';' -Encoding UTF8) { $modifs[$m.workshop] = 1 + [int]$modifs[$m.workshop] } }
$tierces = foreach ($tt in $tradTargets | Where-Object { $_.mod.actif -eq '1' }) {
    $r = $tt.mod; $isQux = $r.packageId -eq 'qux.traductions'
    $active = @(); $missing = @()
    foreach ($t in $tt.targets) {
        $m = $byPid[$t]
        if (-not $m -or $m.actif -ne '1' -or (Is-Trad $m) -or $m.auteurs -match 'Dibolic') { continue }
        $active += $t
        $row = $rowById[$t]; $p = $progress[$t]
        if ($row -and $row.statut -match 'exclu|rien à traduire') { continue }
        if (-not $isQux -and $quxTargets -contains $t) { continue }
        if ($p -and $p.total -gt 0 -and $p.faites -eq $p.total) { continue }
        $pct = if ($p -and $p.total -gt 0) { [math]::Floor(100.0 * $p.faites / $p.total) } else { 0 }
        $missing += "$($m.nom) ($pct %)"
    }
    [pscustomobject]@{
        traduction = $r.nom; packageId = $r.packageId; workshop = if ($r.source -eq 'workshop') { $r.dossier } else { 'local' }
        ciblesActives = $active.Count; ciblesManquantes = $missing.Count
        desactivable = if ($active.Count -eq 0) { 'oui (aucune cible active)' } elseif ($missing.Count -eq 0) { 'oui' } else { 'non' }
        manquantes = (($missing | Select-Object -First 15) -join ' ; ') + $(if ($missing.Count -gt 15) { " ; … ($($missing.Count - 15) autres)" } else { '' })
        autresApports = if ($modifs[$r.dossier]) { "$($modifs[$r.dossier]) (Traductions_tierces_modifications.csv)" } else { '' }
    }
}
$tierces = @($tierces | Sort-Object @{ e = { $_.desactivable -like 'oui*' }; d = $true }, ciblesManquantes, traduction)
$tierces | Export-Csv (Join-Path $here 'Traductions_tierces.csv') -Delimiter ';' -Encoding UTF8 -NoTypeInformation
"Traductions tierces actives : $($tierces.Count) ; désactivables : $(@($tierces | Where-Object { $_.desactivable -like 'oui*' }).Count) (Traductions_tierces.csv)"

# Toutes les traductions tierces installées (actives ou non) et leurs cibles : lu par Sync-Translations.ps1 pour que chaque
# pack se charge après elles (loadAfter) et que notre traduction l'emporte.
# Seulement les traductions françaises déclarées comme telles (pas les outils de traduction ni les faux positifs de Is-Trad).
$cibles = foreach ($tt in $tradTargets | Where-Object { $_.mod.packageId -in @('qux.traductions', 'bobi.tradfr') -or $_.mod.nom -match '(?i)\[fr\]|fran[cç]ais|french' }) {
    [pscustomobject]@{ packageId = $tt.mod.packageId; traduction = $tt.mod.nom; actif = $tt.mod.actif; cibles = ($tt.targets | Sort-Object) -join ',' }
}
@($cibles | Sort-Object packageId) | Export-Csv (Join-Path $here 'Traductions_tierces_cibles.csv') -Delimiter ';' -Encoding UTF8 -NoTypeInformation
"Traductions tierces installées : $(@($cibles).Count) (Traductions_tierces_cibles.csv, loadAfter des packs)"
