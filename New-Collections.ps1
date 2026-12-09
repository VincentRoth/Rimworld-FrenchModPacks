<#
.SYNOPSIS
    Genere le script console qui compare une collection Steam a la liste des mods traduits d'une famille.

.DESCRIPTION
    Lit Families.json, WorkshopIds.json et l'avancement (Status-Translations.ps1, lecture seule de out\).
    Retient les mods de la famille traduits a plus de -Threshold % (un mod sans texte a traduire est retenu,
    signale « rien a traduire »), moins ceux de -Exclude. Ecrit Collections\collection_<Famille>.js : script a coller
    dans la console de la page « Modifier la collection » (sharedfiles/managecollection/?id=...), connecte en
    proprietaire. Aucune ecriture ailleurs que dans Collections\ ; aucune requete reseau depuis ce script.

    Le script genere ne fait rien tant qu'on n'appelle pas collectionApply() : a l'execution il affiche seulement
    le diff (a ajouter, a retirer, introuvables).

.PARAMETER Family
    Famille (prefixe FrenchPack_ facultatif), ex. Aoba.
.PARAMETER Registry
    Au lieu d'une famille : collection des mods au francais embarque (Inventaire\Francais_embarque.csv), lignes de qualite
    « bonne » hors du pack (colonne pack : exclu, retire, hors inventaire). Ecrit Collections\collection_FrEmbarque.js.
    -Threshold n'a pas d'effet ; -Exclude et -GameVersion s'appliquent.
.PARAMETER Threshold
    Seuil d'avancement en % (strictement superieur), 50 par defaut.
.PARAMETER GameVersion
    Version du jeu visee (1.7 par defaut) : seules les publications Workshop qui la declarent sont retenues ; a defaut, la plus
    haute version declaree inferieure (signale « repli »), comme Update-WorkshopIds.ps1. Les publications 1.6 d'un mod republie en 1.7 sont ecartees.
.PARAMETER Exclude
    packageId a ne pas mettre dans la collection, pour un essai. Exclusions durables : Collections\Ajustements.csv
    (packageId;action;workshopId;raison ; action « exclure », ou « id » = ID Workshop impose, ex. mod installe en copie locale).
    Un mod garde entierement en anglais a dessein (ligne « * » de Inventaire\Textes_gardes.csv) est retenu quel que soit le seuil.
.EXAMPLE
    .\New-Collections.ps1 -Family Aoba
.EXAMPLE
    .\New-Collections.ps1 -Registry
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory, ParameterSetName = 'Family')][string]$Family,
    [Parameter(Mandatory, ParameterSetName = 'Registry')][switch]$Registry,
    [double]$Threshold = 50,
    [string[]]$Exclude = @(),
    [string]$GameVersion = '1.7'
)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$regNotes = @()
if ($Registry) {
    # Collection des mods au francais embarque : lignes « bonne » du registre, hors du pack (pack = exclu... ou retire...).
    # Passables, mauvais et non relus n'y entrent pas (decision du 09/12/2026, Inventaire\README.md).
    $folder = 'Inventaire\Francais_embarque.csv'; $short = 'FrEmbarque'
    $reg = @(Import-Csv (Join-Path $root $folder) -Delimiter ';' -Encoding UTF8)
    $regMods = @(); $regIds = @{}
    foreach ($r in $reg) {
        if ($r.qualite -ne 'bonne') { continue }
        if ($r.pack -notmatch '^(exclu|retir|hors)') { $regNotes += "$($r.nom) : qualite bonne mais encore dans le pack ($($r.pack))"; continue }
        $regMods += [pscustomobject]@{ packageId = $r.packageId; name = $r.nom }
        if ($r.workshop) { $regIds[$r.packageId.ToLowerInvariant()] = $r.workshop }
    }
    $fam = @([pscustomobject]@{ name = 'Mods au francais embarque'; mods = $regMods })
} else {
    $folder = if ($Family -like 'FrenchPack_*') { $Family } else { "FrenchPack_$Family" }
    $short = $folder -replace '^FrenchPack_', ''
    $families = Get-Content (Join-Path $root 'Families.json') -Raw -Encoding UTF8 | ConvertFrom-Json
    $fam = @($families | Where-Object { $_.folder -eq $folder })
    if ($fam.Count -ne 1) { throw "Famille introuvable : $folder" }
}
$ids = @{}
(Get-Content (Join-Path $root 'WorkshopIds.json') -Raw -Encoding UTF8 | ConvertFrom-Json).PSObject.Properties |
    ForEach-Object { $ids[$_.Name.ToLowerInvariant()] = "$($_.Value)" }
if ($Registry) { foreach ($k in $regIds.Keys) { if (-not $ids[$k]) { $ids[$k] = $regIds[$k] } } }

# Toutes les publications Workshop d'un meme packageId (ex. 1.6 et republication 1.7), lues dans le workshop (lecture seule) :
# la collection doit les contenir toutes, WorkshopIds.json n'en garde qu'une. Repli sur WorkshopIds.json si le mod n'est pas installe.
$wanted = @{}; foreach ($m in $fam[0].mods) { $wanted[$m.packageId.ToLowerInvariant()] = $true }
$pubs = @{}
$wsPath = 'C:\Program Files (x86)\Steam\steamapps\workshop\content\294100'
foreach ($d in Get-ChildItem $wsPath -Directory) {
    $about = Join-Path $d.FullName 'About\About.xml'
    if (-not (Test-Path $about)) { continue }
    try { [xml]$x = Get-Content $about -Raw -Encoding UTF8 } catch { continue }
    $k = ([string]$x.ModMetaData.packageId).Trim().ToLowerInvariant()
    if (-not $wanted.ContainsKey($k)) { continue }
    $vers = @($x.ModMetaData.supportedVersions.li | ForEach-Object { "$_".Trim() } | Where-Object { $_ -match '^\d+\.\d+$' })
    if (-not $pubs.ContainsKey($k)) { $pubs[$k] = @() }
    $pubs[$k] += [pscustomobject]@{ id = $d.Name; name = ([string]$x.ModMetaData.name).Trim(); vers = ($vers -join '/') }
}

$status = @{}
if (-not $Registry) {
    $tmp = Join-Path ([IO.Path]::GetTempPath()) "status_$short.csv"
    & (Join-Path $root 'Status-Translations.ps1') -Only $short -Csv $tmp | Out-Null
    foreach ($r in (Import-Csv $tmp -Encoding UTF8)) { $status[$r.PackageId.ToLowerInvariant()] = $r }
    Remove-Item $tmp -ErrorAction SilentlyContinue
}

$excl = @($Exclude | ForEach-Object { $_.ToLowerInvariant() })
# Ajustements durables (exclusions, ID impose) et mods gardes en anglais a dessein (« * » : retenus malgre le seuil).
$forcedIds = @{}; $exclWhy = @{}
$adjPath = Join-Path $root 'Collections\Ajustements.csv'
if (Test-Path $adjPath) {
    foreach ($a in (Import-Csv $adjPath -Delimiter ';' -Encoding UTF8)) {
        $k = $a.packageId.Trim().ToLowerInvariant()
        switch ($a.action.Trim()) {
            'exclure' { $exclWhy[$k] = $a.raison }
            'id'      { $forcedIds[$k] = $a.workshopId.Trim() }
            default   { Write-Warning "Ajustements.csv : action inconnue « $($a.action) » ($k)" }
        }
    }
}
$keptWhole = @{}
$keptPath = Join-Path $root 'Inventaire\Textes_gardes.csv'
if (Test-Path $keptPath) {
    Import-Csv $keptPath -Delimiter ';' -Encoding UTF8 | Where-Object { $_.fichier -eq '*' } |
        ForEach-Object { $keptWhole[$_.packageId.Trim().ToLowerInvariant()] = $true }
}
$keep = @(); $skipped = @(); $fallback = @()
foreach ($m in $fam[0].mods) {
    $pid_ = $m.packageId.ToLowerInvariant()
    $s = $status[$pid_]
    $total = if ($s) { [int]$s.Total } else { 0 }
    $done = if ($s) { [int]$s.Traduites } else { 0 }
    $pct = if ($total -gt 0) { [math]::Round(100.0 * $done / $total, 1) } else { 100.0 }
    $note = if ($total -eq 0 -and -not $Registry) { 'rien a traduire' } else { '' }
    if ($keptWhole[$pid_] -and $total -gt 0) { $note = 'garde en anglais a dessein, retenu malgre le seuil' }
    # @($null) compte 1 element en PowerShell 5.1 : filtrer, sinon le repli sur WorkshopIds.json ne joue jamais.
    $list = @($pubs[$pid_] | Where-Object { $_ })
    if ($forcedIds[$pid_]) { $list = @([pscustomobject]@{ id = $forcedIds[$pid_]; name = $m.name; vers = '' }) }
    elseif (-not $list.Count -and $ids[$pid_]) { $list = @([pscustomobject]@{ id = $ids[$pid_]; name = $m.name; vers = '' }) }
    $list = @($list | Sort-Object id)
    if ($list.Count -gt 1 -or ($list.Count -eq 1 -and $list[0].vers)) {
        $target = [version]$GameVersion
        $rank = { param($pub) $v = @($pub.vers -split '/' | Where-Object { $_ } | ForEach-Object { [version]$_ }); if ($v -contains $target) { 1000 } else { $b = @($v | Where-Object { $_ -le $target } | Sort-Object -Descending); if ($b) { [double]($b[0].Major * 100 + $b[0].Minor) } else { 0 } } }
        $best = $list | Sort-Object { & $rank $_ } -Descending | Select-Object -First 1
        if ((& $rank $best) -lt 1000) { $fallback += "$($m.name) : aucune publication $GameVersion, repli sur $($best.id) ($($best.vers))" }
        $dropped = @($list | Where-Object { $_.id -ne $best.id } | ForEach-Object { "$($_.id) ($($_.vers))" })
        if ($dropped) { $skipped += "$($m.name) : publication(s) ecartee(s) $($dropped -join ', ')" }
        $list = @($best)
    }
    if ($excl -contains $pid_) { $skipped += "$($m.name) : exclu (-Exclude)"; continue }
    if ($exclWhy.ContainsKey($pid_)) { $skipped += "$($m.name) : exclu (Ajustements.csv : $($exclWhy[$pid_]))"; continue }
    if ($pct -le $Threshold -and -not $keptWhole[$pid_]) { $skipped += "$($m.name) : $pct % (seuil $Threshold %)"; continue }
    if (-not $list.Count) { $skipped += "$($m.name) : pas d'ID Workshop ($($m.packageId))"; continue }
    foreach ($pub in $list) {
        $keep += [pscustomobject]@{ id = $pub.id; name = $pub.name; pct = $pct; note = $note }
    }
}
# Un meme ID peut couvrir deux packageId (ex. variante 1.7) : une seule entree.
$keep = @($keep | Group-Object id | ForEach-Object { $_.Group[0] } | Sort-Object name)

$expected = ($keep | ForEach-Object {
    '  [' + (ConvertTo-Json $_.id) + ', ' + (ConvertTo-Json $_.name -Compress) + ']'
}) -join ",`n"

$js = @"
// Collection Steam « $($fam[0].name) » ($folder) : $($keep.Count) mods attendus, generes le $(Get-Date -Format 'yyyy-MM-dd').
// A coller dans la console de la page « Modifier la collection » (.../sharedfiles/managecollection/?id=...),
// connecte en proprietaire. Affiche le diff ; ne modifie rien tant que collectionApply() n'est pas appele.
(() => {
  const EXPECTED = [
$expected
  ];
  if (!/\/sharedfiles\/managecollection\//.test(location.pathname) || typeof AddSpecifiedChildToCollection !== 'function') {
    console.error('Ouvrir la page « Modifier la collection » (managecollection) en tant que proprietaire.');
    return;
  }
  const sleep = ms => new Promise(r => setTimeout(r, ms));
  const want = new Map(EXPECTED);
  const current = () => new Map([...document.querySelectorAll('#sortable_items [id^=sharedfile_], #sortable_child_collections [id^=sharedfile_]')]
    .map(e => [e.id.replace('sharedfile_', ''), (e.querySelector('.workshopItemTitle, .collectionChildTitle') || e).textContent.trim().split('\n')[0]]));
  // Entree cliquable de l'ajout (publies, favoris, abonnements) : seul moyen d'ajouter depuis cette page.
  const choice = id => document.querySelector('.itemChoice[id$="_' + id + '"]');
  const plan = () => {
    const cur = current();
    const add = EXPECTED.filter(([id]) => !cur.has(id));
    return {
      cur,
      add: add,
      direct: add.filter(([id]) => !choice(id)),
      remove: [...cur].filter(([id]) => !want.has(id)),
    };
  };
  const show = () => {
    const p = plan();
    console.log('%c' + document.title, 'font-weight:bold');
    console.log('Attendus : ' + EXPECTED.length + ' | dans la collection : ' + p.cur.size);
    console.log('A AJOUTER (' + p.add.length + ', dont ' + p.direct.length + ' absents des listes de la page, ajoutes par requete directe) :');
    p.add.forEach(([id, n]) => console.log('  + ' + id + '  ' + n + (choice(id) ? '' : '  [direct]')));
    console.log('A RETIRER (' + p.remove.length + ') :'); p.remove.forEach(([id, n]) => console.log('  - ' + id + '  ' + n));
    const subs = document.querySelectorAll('#MySubscribedItems .itemChoice').length;
    if (subs >= 999) console.warn('La liste Abonnements compte ' + subs + ' entrees : plafond probable, des abonnements peuvent manquer.');
    return p;
  };
  window.collectionDiff = show;
  window.collectionApply = async ({ add = true, remove = true, delay = 700 } = {}) => {
    const p = show();
    const n = (add ? p.add.length : 0) + (remove ? p.remove.length : 0);
    if (!n) { console.log('Rien a faire.'); return; }
    if (!confirm(n + ' modification(s) sur cette collection : ' + (add ? p.add.length : 0) + ' ajout(s), ' + (remove ? p.remove.length : 0) + ' retrait(s). Continuer ?')) return;
    // Hors des listes (plafond de 999 abonnements) : meme requete que la page, envoyee directement.
    const addDirect = async id => {
      const r = await `$J.post('https://steamcommunity.com/sharedfiles/addchild', { id: new URLSearchParams(location.search).get('id'), childid: id, sessionid: g_sessionID });
      if (r && r.success == 1) `$J(r.fileType == 2 ? '#sortable_child_collections' : '#sortable_items').append(r.html);
      else console.warn('Echec (success=' + (r && r.success) + ') pour ' + id);
    };
    if (add) for (const [id, name] of p.add) {
      if (choice(id)) AddSpecifiedChildToCollection(choice(id).id, id); else await addDirect(id);
      console.log('+ ' + name); await sleep(delay);
    }
    if (remove) for (const [id, name] of p.remove) { RemoveChildFromCollection(id); console.log('- ' + name); await sleep(delay); }
    await sleep(1500);
    console.log('Termine. Controle :'); show();
  };
  show();
  console.log('Pour appliquer : await collectionApply()   (options : {add:false} ou {remove:false})');
})();
"@

$outDir = Join-Path $root 'Collections'
New-Item -ItemType Directory -Force $outDir | Out-Null
$out = Join-Path $outDir "collection_$short.js"
[IO.File]::WriteAllText($out, $js, (New-Object Text.UTF8Encoding($false)))
Write-Host "Ecrit : $out ($($keep.Count) mods)"
if ($fallback.Count) { Write-Host 'Repli de version :'; $fallback | ForEach-Object { Write-Host "  ! $_" } }
if ($skipped.Count) { Write-Host 'Ecartes :'; $skipped | ForEach-Object { Write-Host "  - $_" } }
if ($regNotes.Count) { Write-Host 'Registre, lignes non retenues :'; $regNotes | ForEach-Object { Write-Host "  - $_" } }
$keep | Where-Object { $_.note } | ForEach-Object { Write-Host "  (inclus, $($_.note)) $($_.name)" }
