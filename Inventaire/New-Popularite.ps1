<#
.SYNOPSIS
    Mods populaires du Workshop à ajouter au pack : les plus suivis qui déclarent la version du jeu, sans ceux
    déjà couverts, classés, plus un bilan par série ou auteur suivi.

.DESCRIPTION
    1. Découverte : pages « plus d'abonnés » du Workshop, filtrées par l'étiquette de version (-Pages × 30 mods).
    2. Statistiques : API publique de Steam (GetPublishedFileDetails, sans clé ni compte) : abonnés actuels,
       abonnés depuis l'origine, dates, étiquettes, auteur.
    3. Demande francophone : abonnés des traductions françaises publiées visant le mod (gros packs écartés : leurs
       abonnés ne disent rien d'un mod précis). Rattachement par les cibles connues (Traductions_tierces_cibles.csv),
       sinon par le titre, sinon par le lien de la description.
    4. Signaux du pack : nombre d'auteurs distincts, parmi les mods du pack, qui déclarent le mod en dépendance ou
       en loadAfter (auteurs et non mods : ces listes sont recopiées d'un mod à l'autre).
    5. Écartés : mods du pack, français embarqué relu bon ou exclu, sans texte, traductions, refus de l'utilisateur
       (Popularite_refus.csv ; avec avecDependants = oui, aussi les mods qui exigent le mod refusé, d'après les
       éléments requis de leur page). Le décompte est affiché.
    6. Note sur 100 : rang centile des abonnés (60), de la demande francophone (20), des auteurs du pack
       (dépendance comptée double, 15), et fidélité = abonnés actuels / depuis l'origine (5).

    Écrit :
        Popularite.csv          les -Top premiers candidats (tous avec -All)
        Popularite_series.csv   une ligne par mod de chaque série suivie (Series_suivies.csv)
    Lit aussi, tenus à la main : Popularite_identifiants.csv (packageId ; workshop des mods non téléchargés, dont le
    packageId est inconnu de Steam : sans lui, les loadAfter du pack qui les citent ne sont pas comptés).
        Popularite_synthese_series.csv  une ligne par série
        work\popularite\        cache des pages (-CacheDays) et historique, pour les colonnes d'évolution
    Ne modifie ni l'inventaire, ni les familles, ni le jeu ; n'envoie à Steam que des identifiants publics de mods et
    des mots de recherche. Le volume de texte n'est connu que pour un mod téléchargé (work\inventory.csv, estimation).

.PARAMETER Pages
    Pages de 30 mods lues dans la découverte (défaut 30).
.PARAMETER Top
    Nombre de candidats gardés (défaut 50).
.PARAMETER All
    Écrit tous les candidats.
.PARAMETER CacheDays
    Âge maximal du cache, en jours (défaut 1 ; 0 : tout relire).

.EXAMPLE
    .\New-Popularite.ps1
    .\New-Popularite.ps1 -CacheDays 0 -Top 100
#>
[CmdletBinding()]
param([int]$Pages = 30, [int]$Top = 50, [switch]$All, [double]$CacheDays = 1, [string]$GameVersion)

$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot
$work = Join-Path $here 'work\popularite'
$cache = Join-Path $work 'cache'; $histDir = Join-Path $work 'historique'
New-Item -ItemType Directory -Force $cache, $histDir | Out-Null
$Workshop = 'C:\Program Files (x86)\Steam\steamapps\workshop\content\294100'
if (-not $GameVersion) {
    $GameVersion = [regex]::Match((Get-Content 'C:\Program Files (x86)\Steam\steamapps\common\RimWorld\Version.txt' -Raw), '^\d+\.\d+').Value
}
$utf8 = New-Object Text.UTF8Encoding($false)
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
function Read-Csv([string]$name) { $f = Join-Path $here $name; if (Test-Path $f) { Import-Csv $f -Delimiter ';' -Encoding UTF8 } }

# ---------- lecture du web, avec cache ----------
$script:calls = 0
# Steam limite le débit (HTTP 429) : une requête toutes les 3 s, et une longue pause quand il le demande.
function Get-Web([string]$url, [string]$body, [double]$maxDays = $CacheDays) {
    $sha = [Security.Cryptography.SHA1]::Create().ComputeHash($utf8.GetBytes("$url|$body"))
    $f = Join-Path $cache (([BitConverter]::ToString($sha) -replace '-', '').Substring(0, 20) + '.txt')
    if ((Test-Path $f) -and ((Get-Date) - (Get-Item $f).LastWriteTime).TotalDays -lt $maxDays) { return [IO.File]::ReadAllText($f) }
    for ($try = 1; ; $try++) {
        Start-Sleep -Seconds 3
        $wc = New-Object Net.WebClient; $wc.Encoding = $utf8; $wc.Headers['User-Agent'] = 'Mozilla/5.0'
        try {
            if ($body) { $wc.Headers['Content-Type'] = 'application/x-www-form-urlencoded'; $r = $wc.UploadString($url, $body) }
            else { $r = $wc.DownloadString($url) }
            break
        } catch {
            if ($try -ge 4) { throw "Steam ne répond pas ($url) : $($_.Exception.Message)" }
            $resp = $_.Exception.GetBaseException().Response
            $wait = if ($resp -and [int]$resp.StatusCode -eq 429) { [Math]::Max([int]$resp.Headers['Retry-After'], 120 * $try) } else { 30 * $try }
            Write-Host "  Steam demande une pause : $wait s"; Start-Sleep -Seconds $wait
        }
        finally { $wc.Dispose() }
    }
    $script:calls++
    [IO.File]::WriteAllText($f, $r, $utf8)
    return $r
}
function Get-PageIds([string]$html) { [regex]::Matches($html, 'sharedfiles/filedetails/\?id=(\d+)') | ForEach-Object { $_.Groups[1].Value } | Select-Object -Unique }
function Get-BrowseIds([string]$query, [int]$maxPages) {
    $seen = @{}
    for ($p = 1; $p -le $maxPages; $p++) {
        $new = @(Get-PageIds (Get-Web "https://steamcommunity.com/workshop/browse/?appid=294100&section=readytouseitems&$query&p=$p&numperpage=30") | Where-Object { -not $seen.ContainsKey($_) })
        if (-not $new.Count) { break }
        $new | ForEach-Object { $seen[$_] = 1; $_ }
    }
}
$details = @{}
function Add-Details([string[]]$ids) {
    $todo = @($ids | Where-Object { $_ -and -not $details.ContainsKey($_) } | Sort-Object -Unique)
    for ($i = 0; $i -lt $todo.Count; $i += 50) {
        $part = @($todo[$i..([Math]::Min($i + 49, $todo.Count - 1))]); $n = 0
        $body = "itemcount=$($part.Count)" + (($part | ForEach-Object { "&publishedfileids[$n]=$_"; $n++ }) -join '')
        foreach ($d in (Get-Web 'https://api.steampowered.com/ISteamRemoteStorage/GetPublishedFileDetails/v1/' $body | ConvertFrom-Json).response.publishedfiledetails) {
            if ($d.result -eq 1 -and $d.consumer_app_id -eq 294100) { $details[[string]$d.publishedfileid] = $d }
        }
    }
}
function Test-Tag($d, [string]$tag) { return @($d.tags | ForEach-Object tag) -contains $tag }
# éléments requis d'un mod (page du Workshop) : ID -> nom
$script:pagesOff = $false; $script:unread = 0; $notRead = @{}
function Get-Required([string]$id) {
    $h = [ordered]@{}
    if ($localById[$id]) {   # téléchargé : dépendances de son About.xml, sans requête
        foreach ($p in ($localById[$id].deps -split '[,|\s]+' | Where-Object { $_ })) { $k = $p.ToLower() -replace '_steam$', ''; $w = if ($wsByPkg[$k]) { $wsByPkg[$k][0] } else { $k }; $h[$w] = $p }
        return $h
    }
    if ($id -notmatch '^\d+$') { return $h }   # DLC ou packageId sans page connue : rien à lire
    if ($script:pagesOff) { $script:unread++; $notRead[$id] = 1; return $h }
    try { $page = Get-Web "https://steamcommunity.com/sharedfiles/filedetails/?id=$id" '' 30 }
    catch { Write-Warning "$($_.Exception.Message) : dépendances suivantes non lues, relancer plus tard (le cache reprend où on en est)."; $script:pagesOff = $true; $script:unread++; $notRead[$id] = 1; return $h }
    $b = [regex]::Match($page, '(?s)id="RequiredItems">(.*?)<!-- created by -->').Groups[1].Value
    foreach ($m in [regex]::Matches($b, '(?s)filedetails/\?id=(\d+).*?class="requiredItem">\s*(.*?)\s*</div>')) { $h[$m.Groups[1].Value] = [Net.WebUtility]::HtmlDecode($m.Groups[2].Value) }
    return $h
}
# nom du mod refusé (avecDependants = oui) qu'un mod exige, directement ou non ; sinon $null
$refusedBy = @{}
function Get-RefusedDep([string]$id, [int]$depth = 0) {
    if ($refusDep.ContainsKey($id)) { return $refusDep[$id] }
    if ($refusedBy.ContainsKey($id)) { return $refusedBy[$id] }
    $refusedBy[$id] = $null
    if ($depth -lt 4) { foreach ($r in @((Get-Required $id).Keys)) { if ($r -eq '2009463077') { continue }; $x = Get-RefusedDep $r ($depth + 1); if ($x) { $refusedBy[$id] = $x; break } } }
    return $refusedBy[$id]
}
# titre réduit, pour rapprocher un mod, sa reprise (« Continued ») et sa traduction
function Get-Key([string]$t) {
    $t = $t -replace '(?i)\(\s*continued\s*\)|\bcontinued\b|\(\s*(fork|forked|unofficial|update|updated|temp\w*)[^)]*\)|\(?\s*(v|rimworld )?1\.\d(\s*(update|to|-|/)\s*1?\.?\d?)*\s*\)?', ' '
    $t = $t -replace '(?i)[\[(]\s*(fr|french|français|francais|vf)\s*[\])]|\b(french|français|française|francais|francaise)\b|\b(translation|traduction|language pack|patch fr|trad)\b|\bfr\b', ' '
    return (($t.Normalize('FormD') -replace '\p{M}', '').ToLowerInvariant() -replace '[^a-z0-9]+', '')
}

# ---------- ce que le pack connaît ----------
$inv = @(Import-Csv (Join-Path $here 'work\inventory.csv') -Delimiter ';' -Encoding UTF8)
$packIds = @{}
foreach ($fam in (Get-Content (Join-Path $here '..\Families.json') -Raw -Encoding UTF8 | ConvertFrom-Json)) { foreach ($m in $fam.mods) { $packIds[$m.packageId.ToLower()] = $fam.folder } }
$invMods = @{}; Read-Csv 'Inventaire_mods.csv' | ForEach-Object { $invMods[$_.packageId.ToLower()] = $_ }
$frEmb = @{}; Read-Csv 'Francais_embarque.csv' | ForEach-Object { $frEmb[$_.packageId.ToLower()] = $_; if ($_.workshop) { $frEmb[$_.workshop] = $_ } }
$exclus = @{}; Read-Csv 'Exclusions.csv' | ForEach-Object { $exclus[$_.packageId.ToLower()] = $_.raison }
$refus = @{}; $refusDep = @{}
Read-Csv 'Popularite_refus.csv' | ForEach-Object { $refus[$_.workshop] = $_.raison; if ($_.avecDependants -eq 'oui') { $refusDep[$_.workshop] = $_.nom } }
$localById = @{}; $wsByPkg = @{}
foreach ($m in $inv) { if ($m.dossier -match '^\d+$') { $localById[$m.dossier] = $m; $k = $m.packageId.ToLower(); if (-not $wsByPkg[$k]) { $wsByPkg[$k] = @() }; $wsByPkg[$k] += $m.dossier } }
$packKeys = @{}; $inv | Where-Object { $packIds[$_.packageId.ToLower()] } | ForEach-Object { $k = Get-Key $_.nom; if ($k.Length -ge 6) { $packKeys[$k] = $_.nom } }

# auteurs distincts du pack qui citent un mod ; un mod non téléchargé est retrouvé par le lien de la dépendance
$refDep = @{}; $refAfter = @{}
foreach ($m in $inv) {
    if (-not $packIds[$m.packageId.ToLower()]) { continue }
    $author = ($m.auteurs -split ',')[0].Trim().ToLower()
    foreach ($pair in @(@($refDep, $m.deps), @($refAfter, $m.loadAfter))) {
        foreach ($p in ($pair[1] -split '[,|\s]+' | Where-Object { $_ })) { $k = $p.ToLower() -replace '_steam$', ''; if (-not $pair[0][$k]) { $pair[0][$k] = @{} }; $pair[0][$k][$author] = 1 }
    }
    if ($m.dossier -match '^\d+$' -and $m.deps) {
        $about = Join-Path $Workshop "$($m.dossier)\About\About.xml"
        if (Test-Path -LiteralPath $about) {
            foreach ($li in [regex]::Matches([IO.File]::ReadAllText($about), '(?s)<li[^>]*>(?:(?!</li>).)*?</li>')) {
                $p = [regex]::Match($li.Value, '<packageId>\s*([^<\s]+)'); $u = [regex]::Match($li.Value, '(?:\?id=|CommunityFilePage/)(\d+)')
                if ($p.Success -and $u.Success) { $k = $p.Groups[1].Value.ToLower(); if (-not $wsByPkg[$k]) { $wsByPkg[$k] = @($u.Groups[1].Value) } }
            }
        }
    }
}
# identifiants de mods non téléchargés, tenus à la main
Read-Csv 'Popularite_identifiants.csv' | ForEach-Object { $k = $_.packageId.ToLower(); if (-not $wsByPkg[$k]) { $wsByPkg[$k] = @($_.workshop) } }
$pkgByWs = @{}; foreach ($k in $wsByPkg.Keys) { foreach ($w in $wsByPkg[$k]) { $pkgByWs[$w] = $k } }

# ---------- 1-2. découverte et statistiques ----------
Write-Host "Découverte des mods $GameVersion les plus suivis ($Pages pages)..."
$found = @(Get-BrowseIds "browsesort=totaluniquesubscribers&actualsort=totaluniquesubscribers&requiredtags%5B%5D=$GameVersion" $Pages)
if ($found.Count -lt 30) { throw "Seulement $($found.Count) mods trouvés : la page du Workshop a sans doute changé." }
Add-Details $found

Write-Host 'Séries suivies...'
$series = @(Read-Csv 'Series_suivies.csv'); $serieIds = @{}
foreach ($s in $series) {
    $ids = @()
    if ($s.auteurSteam) {
        for ($p = 1; $p -le 10; $p++) {
            $new = @(Get-PageIds (Get-Web "https://steamcommunity.com/profiles/$($s.auteurSteam)/myworkshopfiles/?appid=294100&p=$p&numperpage=30") | Where-Object { $ids -notcontains $_ })
            if (-not $new.Count) { break }; $ids += $new
        }
    }
    if ($s.recherche) { $ids += Get-BrowseIds "searchtext=$([uri]::EscapeDataString($s.recherche))&browsesort=textsearch&requiredtags%5B%5D=$GameVersion" 4 }
    Add-Details $ids
    $serieIds[$s.serie] = @($ids | Select-Object -Unique | Where-Object {
        $d = $details[$_]; $d -and (Test-Tag $d $GameVersion) -and -not (Test-Tag $d 'Translation') -and
        (-not $s.titre -or $d.title -match $s.titre) })
}

# ---------- 3. demande francophone ----------
Write-Host 'Traductions françaises publiées...'
$frIds = @('[FR]', 'french', 'français', 'traduction française', 'traduction fr', 'french translation' | ForEach-Object {
    Get-BrowseIds "searchtext=$([uri]::EscapeDataString($_))&browsesort=textsearch&requiredtags%5B%5D=Translation" 10 } | Select-Object -Unique)
Add-Details $frIds
$cibles = @{}; Read-Csv 'Traductions_tierces_cibles.csv' | ForEach-Object { $cibles[$_.packageId.ToLower()] = @($_.cibles -split '[,|\s]+' | Where-Object { $_ }) }
$byKey = @{}
foreach ($d in $details.Values) { if (-not (Test-Tag $d 'Translation')) { $k = Get-Key $d.title; if ($k.Length -ge 4) { if (-not $byKey[$k]) { $byKey[$k] = @() }; $byKey[$k] += [string]$d.publishedfileid } } }
$frSubs = @{}; $nFr = 0; $nLinked = 0
foreach ($id in $frIds) {
    $d = $details[$id]
    if (-not $d -or $d.title -notmatch '(?i)\bfr\b|french|fran[cç]ais|traduction') { continue }
    if ($d.title -match '(?i)mega.?pack|big pack|gros pack|traductions\b') { continue }
    $nFr++
    $known = if ($pkgByWs[$id]) { $cibles[$pkgByWs[$id]] }
    $targets = @()
    if ($known -and $known.Count -le 5) { $targets = @($known | ForEach-Object { $wsByPkg[$_.ToLower()] }) }
    elseif (-not $known) {
        $targets = @($byKey[(Get-Key $d.title)] | Where-Object { $_ })
        if (-not $targets.Count) {
            $links = @([regex]::Matches($d.description, 'filedetails/\?id=(\d+)') | ForEach-Object { $_.Groups[1].Value } | Select-Object -Unique | Where-Object { $_ -ne $id -and $details[$_] -and -not (Test-Tag $details[$_] 'Translation') })
            if ($links.Count -eq 1) { $targets = $links }
        }
    }
    if ($targets.Count) { $nLinked++ }
    foreach ($t in ($targets | Select-Object -Unique)) { if ($t) { $frSubs[$t] = [int]$frSubs[$t] + [int]$d.subscriptions } }
}
Write-Host "  $nFr traductions françaises, $nLinked rattachées à un mod"

# ---------- 4-5. état de chaque mod ----------
function Get-State([string]$id) {
    $d = $details[$id]; $loc = $localById[$id]; $pkg = $pkgByWs[$id]
    if ((Test-Tag $d 'Translation') -or (Test-Tag $d 'Scenario')) { return 'traduction ou scénario' }
    if ($refus.ContainsKey($id)) { return 'refusé' }
    if ($pkg -and $packIds[$pkg]) { return "dans le pack" }
    $emb = if ($pkg -and $frEmb[$pkg]) { $frEmb[$pkg] } else { $frEmb[$id] }
    if (($pkg -and $exclus[$pkg]) -or ($emb -and $emb.qualite -eq 'bonne')) { return 'français embarqué' }
    if ($pkg -and $invMods[$pkg] -and $invMods[$pkg].statut -match ': exclu') { return 'français embarqué' }
    if ($pkg -and $invMods[$pkg] -and $invMods[$pkg].statut -match 'rien à traduire') { return 'sans texte' }
    if ($loc -and [int]$loc.totalEstime -eq 0) { return 'sans texte' }
    return 'candidat'
}
$prev = @{}
$today = Get-Date -Format 'yyyy-MM-dd'
$last = Get-ChildItem $histDir -Filter '*.csv' | Where-Object { $_.BaseName -lt $today } | Sort-Object BaseName | Select-Object -Last 1
if ($last) { Import-Csv $last.FullName -Delimiter ';' -Encoding UTF8 | ForEach-Object { $prev[$_.workshop] = $_ } }

function New-Row([string]$id, [string]$state) {
    $d = $details[$id]; $loc = $localById[$id]; $pkg = $pkgByWs[$id]; $k = Get-Key $d.title
    $life = [Math]::Max(1, [int]$d.lifetime_subscriptions); $subs = [int]$d.subscriptions
    $epoch = [datetime]'1970-01-01'; $rem = @()
    if ($state -eq 'candidat' -and $packKeys[$k]) { $rem += "autre édition dans le pack : $($packKeys[$k])" }
    $emb = if ($pkg -and $frEmb[$pkg]) { $frEmb[$pkg] } else { $frEmb[$id] }
    if ($emb) { $rem += "français embarqué $($emb.couverture), qualité $($emb.qualite)" } elseif ($loc -and $loc.frDossiers) { $rem += "français embarqué non relu, couverture estimée $($loc.frEstCouv)" }
    [pscustomobject][ordered]@{
        rang = 0; rangPrecedent = ''; note = 0.0; nom = $d.title; workshop = $id; packageId = $pkg
        abonnes = $subs; evolution = $(if ($prev[$id]) { $subs - [int]$prev[$id].abonnes } else { '' })
        abonnesOrigine = $life; fidelite = [Math]::Round($subs / $life, 2); abonnesTradFr = [int]$frSubs[$id]
        auteursDependance = $(if ($pkg -and $refDep[$pkg]) { $refDep[$pkg].Count } else { 0 })
        auteursLoadAfter = $(if ($pkg -and $refAfter[$pkg]) { $refAfter[$pkg].Count } else { 0 })
        textes = $(if ($loc) { [int]$loc.totalEstime } else { '?' }); etat = $state
        creeLe = $epoch.AddSeconds($d.time_created).ToString('yyyy-MM-dd'); majLe = $epoch.AddSeconds($d.time_updated).ToString('yyyy-MM-dd')
        auteurSteam = [string]$d.creator; exige = ''; remarque = $rem -join ' ; '
    }
}
$universe = @($found | Where-Object { $details[$_] -and (Test-Tag $details[$_] $GameVersion) })
$serieIds.Values | ForEach-Object { $universe += $_ }
$universe = @($universe | Select-Object -Unique)
$states = @{}; $universe | ForEach-Object { $states[$_] = Get-State $_ }
$rows = @($universe | Where-Object { $states[$_] -eq 'candidat' } | ForEach-Object { New-Row $_ 'candidat' })

# ---------- 6. note ----------
# rang centile (0 à 1) ; une valeur nulle vaut 0
function Get-Percentiles([double[]]$v) {
    $pos = @($v | Where-Object { $_ -gt 0 } | Sort-Object); $map = @{}
    for ($i = 0; $i -lt $pos.Count; $i++) { $map[$pos[$i]] = ($i + 1) / $pos.Count }
    return $map
}
$pSubs = Get-Percentiles ($rows | ForEach-Object { $_.abonnes })
$pFr = Get-Percentiles ($rows | ForEach-Object { $_.abonnesTradFr })
$pRef = Get-Percentiles ($rows | ForEach-Object { 2 * $_.auteursDependance + $_.auteursLoadAfter })
foreach ($r in $rows) {
    $r.note = [Math]::Round(60 * [double]$pSubs[[double]$r.abonnes] + 20 * [double]$pFr[[double]$r.abonnesTradFr] +
        15 * [double]$pRef[[double](2 * $r.auteursDependance + $r.auteursLoadAfter)] + 5 * $r.fidelite, 1)
}
$rows = @($rows | Sort-Object @{ e = 'note'; Descending = $true }, @{ e = 'abonnes'; Descending = $true })
# mods exigeant un mod refusé : lus dans l'ordre du classement jusqu'à remplir les -Top places, plus les séries suivies
Write-Host 'Dépendances des premiers candidats...'
$inSerie = @{}; $serieIds.Values | ForEach-Object { $_ | ForEach-Object { $inSerie[$_] = 1 } }
$kept = 0
$rows = @(foreach ($r in $rows) {
    if ($All -or $kept -lt $Top -or $inSerie[$r.workshop]) {
        $x = Get-RefusedDep $r.workshop
        if ($x) { $states[$r.workshop] = "exige $x"; continue }
        $r.exige = @((Get-Required $r.workshop).GetEnumerator() | Where-Object { $_.Key -ne '2009463077' } | ForEach-Object Value) -join ', '
        if ($notRead[$r.workshop]) { $r.exige = "non lu" }
        $kept++
    }
    $r
})
for ($i = 0; $i -lt $rows.Count; $i++) { $rows[$i].rang = $i + 1; if ($last) { $rows[$i].rangPrecedent = if ($prev[$rows[$i].workshop]) { $prev[$rows[$i].workshop].rang } else { 'nouveau' } } }
function Write-Csv($data, [string]$path) { [IO.File]::WriteAllLines($path, [string[]]@($data | ConvertTo-Csv -Delimiter ';' -NoTypeInformation), (New-Object Text.UTF8Encoding($true))) }
Write-Csv ($rows | Select-Object rang, workshop, abonnes, note) (Join-Path $histDir "$today.csv")
Write-Csv $(if ($All) { $rows } else { $rows | Select-Object -First $Top }) (Join-Path $here 'Popularite.csv')

# ---------- séries ----------
$serieRows = foreach ($s in $series) { foreach ($id in $serieIds[$s.serie]) {
    $r = New-Row $id $states[$id]; $x = $rows | Where-Object { $_.workshop -eq $id } | Select-Object -First 1
    $r | Select-Object @{ n = 'serie'; e = { $s.serie } }, etat, @{ n = 'rang'; e = { if ($x) { $x.rang } } }, nom, workshop, packageId, abonnes, fidelite, abonnesTradFr, auteursDependance, auteursLoadAfter, textes, majLe, remarque } }
$serieRows = @($serieRows | Sort-Object serie, @{ e = 'abonnes'; Descending = $true })
if ($serieRows.Count) { Write-Csv $serieRows (Join-Path $here 'Popularite_series.csv') }
$synth = @($serieRows | Group-Object serie | ForEach-Object {
    $c = @($_.Group | Where-Object etat -eq 'candidat'); $known = @($c | Where-Object { $_.textes -ne '?' })
    [pscustomobject][ordered]@{
        serie = $_.Name; mods = $_.Count; candidats = $c.Count; dansLePack = @($_.Group | Where-Object etat -eq 'dans le pack').Count
        ecartesDependance = @($_.Group | Where-Object etat -like 'exige *').Count
        abonnesMax = [int]($c | Measure-Object abonnes -Maximum).Maximum; abonnesTradFr = [int]($c | Measure-Object abonnesTradFr -Sum).Sum
        textesConnus = [int]($known | Measure-Object textes -Sum).Sum; nonTelecharges = $c.Count - $known.Count
        meilleurRang = ($c | Measure-Object rang -Minimum).Minimum
        principaux = (@($c | Select-Object -First 4 | ForEach-Object nom) -join ', ')
    } } | Sort-Object abonnesMax -Descending)
if ($synth.Count) { Write-Csv $synth (Join-Path $here 'Popularite_synthese_series.csv') }

# ---------- bilan ----------
Write-Host "`n$($universe.Count) mods $GameVersion examinés ($script:calls requêtes) :"
if ($script:unread) { Write-Host "  ATTENTION : dépendances non lues pour $($script:unread) mods, certains peuvent exiger un mod refusé." -ForegroundColor Yellow }
$states.Values | Group-Object | Sort-Object Count -Descending | ForEach-Object { Write-Host ('  {0,4}  {1}' -f $_.Count, $_.Name) }
$rows | Select-Object -First $Top | Format-Table rang, rangPrecedent, note, @{ n = 'nom'; e = { if ($_.nom.Length -gt 46) { $_.nom.Substring(0, 46) } else { $_.nom } } }, abonnes, fidelite, abonnesTradFr, auteursDependance, auteursLoadAfter, textes, exige -AutoSize | Out-String -Width 260 | Write-Host
$synth | Format-Table serie, mods, candidats, dansLePack, ecartesDependance, abonnesMax, abonnesTradFr, textesConnus, nonTelecharges, meilleurRang -AutoSize | Out-String -Width 200 | Write-Host
# auteurs non suivis qui ont plusieurs candidats bien placés : séries à ajouter à Series_suivies.csv
$followed = @($series | ForEach-Object auteurSteam)
Write-Host "`nAuteurs non suivis ayant au moins 3 mods parmi les 200 premiers candidats :"
$rows | Select-Object -First 200 | Group-Object auteurSteam | Where-Object { $_.Count -ge 3 -and $followed -notcontains $_.Name } | Sort-Object Count -Descending | Select-Object -First 15 |
    ForEach-Object { Write-Host ('  {0}  {1} mods : {2}' -f $_.Name, $_.Count, (($_.Group | Select-Object -First 4 | ForEach-Object nom) -join ', ')) }
# packageId cités par le pack mais de mod inconnu : à relier dans Popularite_identifiants.csv
$allLocal = @{}; $inv | ForEach-Object { $allLocal[$_.packageId.ToLower()] = 1 }
Write-Host "`nCités par le pack (dépendance ou loadAfter), mod non identifié :"
@($refDep.Keys) + @($refAfter.Keys) | Select-Object -Unique | Where-Object { -not $wsByPkg[$_] -and -not $allLocal[$_] -and $_ -notmatch '^ludeon\.' } |
    ForEach-Object { [pscustomobject]@{ id = $_; n = $(if ($refAfter[$_]) { $refAfter[$_].Count } else { 0 }) + 2 * $(if ($refDep[$_]) { $refDep[$_].Count } else { 0 }) } } |
    Sort-Object n -Descending | Select-Object -First 25 | ForEach-Object { Write-Host ('  {0,3}  {1}' -f $_.n, $_.id) }
