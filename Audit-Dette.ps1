<#
.SYNOPSIS
    Relevé de la dette de traduction : écarts aux règles de Conventions.md dans les textes déjà traduits.

.DESCRIPTION
    Lit TranslationExtractTool\out\<packageId>\Languages\French (lecture seule) et Families.json, et relève
    sur les entrées traduites (hors TODO et commentaires) :
      - Encodage (08/12/2026) : texte mal décodé (UTF-8 lu en Windows-1252 : « Ã© », « Ã  », « â€™ »,
        « Â« », « Å“ ») ou octets invalides (U+FFFD), dans les XML et les fichiers de mots (Strings\*.txt) ;
      - Syntaxe : raccourcis non développés (§, }P{), {X_gender ? ...} sans « : », accolades ou crochets
        non appariés, « S'[X_pronoun] » (donnerait « S'elle »), « [X_objective] a » (donnerait « la a »),
        TODO laissé dans un texte ;
      - Termes : vie-morte, stellique, cataphractaire, pion, méca (sauf mods où le glossaire le valide), mechanitor ou mécanitor (officiel : méchanitor), « mécha » hors famille Aoba,
        message des navettes au masculin, tiret long ;
      - Majuscules des libellés (label en majuscule, hors types affichés tels quels, Conventions §2) ;
      - Descriptions de recherche à l'infinitif, jobString au nom (« Fabrication de… ») ;
      - Article des opérations (08/12/2026) : recette « installer / retirer » à l'article défini
        (officiel : « Installe un bras bionique. », « Retire une glande d'armure. ») ;
      - Accord au genre du colon : participe après un symbole de colon, sans {X_gender ? ...} ;
      - Formes des PawnKind : pluriel identique au singulier, féminin identique au masculin ;
      - Scénarios (07/12/2026) : nom (label, scenario.name) en minuscule ; scenario.name différent de label au même anglais ;
      - Termes lus dans l'anglais (commentaire « EN: ») : « void » traduit « vide » (officiel Anomaly : néant ;
        le vide spatial reste « vide » : anglais qui parle de l'espace et symboles de gènes ignorés) ; « ancient » traduit « antique » (« ancien » ; Antiquité,
        religions et « Danger antique » officiel exceptés) ;
      - Glossaire (07/12/2026) : terme de plusieurs mots du Glossaire.csv (validé ou officiel) présent dans
        l'anglais, dont le terme français manque dans la traduction. Chaque ligne ne vaut que pour les mods
        de sa colonne « mods » (Core, DLC ou vide : partout) ; les noms introuvables sont listés à la fin.
        Lignes globales : colonne portee = « générique » (noms forgés de matériaux et ressources, un mot admis)
        ou français égal à la colonne officiel ; il suffit alors d'un de leurs mots ;
      - Glossaire, terme écarté : terme refusé dans une remarque (« pas « … » », « « … » écarté »), quand
        l'anglais contient le terme de la ligne (sauf mods où une autre ligne valide ce mot : « mécha » Aoba) ;
      - Officiel : même anglais court, même type et même champ qu'un texte officiel unique, traduit autrement ;
      - Cohérence entre mods : même libellé anglais court (label, verb…, sans texte officiel) traduit
        autrement que dans la majorité des mods ; « sans majorité » : variantes à égalité.
    Les cas déjà relus et gardés volontairement sont dans Dette_gardes.csv (point, decision, packageId,
    type, cle, valeur) et ne sont pas remontés (sauf -IncludeKept). Une détection est une piste, pas une
    erreur sûre : relire chaque cas avant de corriger (Dette.md, Methode.md).
    N'écrit que le CSV du relevé (et Dette_gardes.csv avec -AddToKept).

.PARAMETER OutRoot
    Dossier out de l'extracteur (par défaut ..\TranslationExtractTool\out).

.PARAMETER Only
    packageId ou familles à relever (liste, préfixe FrenchPack_ facultatif), ex. -Only 'lts.i,Aoba'.

.PARAMETER Csv
    Fichier du relevé (par défaut Inventaire\work\Dette_releve.csv).

.PARAMETER IncludeKept
    Remonte aussi les cas listés dans Dette_gardes.csv (colonne garde = oui).

.PARAMETER AddToKept
    Ajoute les cas relevés à Dette_gardes.csv avec la décision -KeptReason. À n'utiliser qu'après avoir
    relu tous les cas du relevé et corrigé les vrais écarts.

.EXAMPLE
    .\Audit-Dette.ps1
    .\Audit-Dette.ps1 -Only 'telardo.romanceontherim,Aoba'
#>
[CmdletBinding()]
param(
    [string]$OutRoot,
    [string[]]$Only,
    [string]$Csv,
    [switch]$IncludeKept,
    [switch]$AddToKept,
    [string]$KeptReason = 'gardé après relecture',
    [switch]$PruneKept
)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
if (-not $OutRoot) { $OutRoot = Join-Path (Split-Path $root -Parent) 'TranslationExtractTool\out' }
if (-not $Csv) { $Csv = Join-Path $root 'Inventaire\work\Dette_releve.csv' }
$keptFile = Join-Path $root 'Dette_gardes.csv'

# ---------- families: packageId -> family folder
$families = Get-Content (Join-Path $root 'Families.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$familyOf = @{}
foreach ($f in $families) { foreach ($m in $f.mods) { $familyOf[$m.packageId.ToLowerInvariant()] = $f.folder } }

$onlyList = @($Only | ForEach-Object { $_ -split '[,;]' } | ForEach-Object { $_.Trim() } | Where-Object { $_ })
$onlyMods = @{}; $onlyFams = @{}
foreach ($o in $onlyList) {
    $fo = if ($o -like 'FrenchPack_*') { $o } else { "FrenchPack_$o" }
    if ($families | Where-Object { $_.folder -eq $fo }) { $onlyFams[$fo] = 1 } else { $onlyMods[$o.ToLowerInvariant()] = 1 }
}

# ---------- kept cases
$kept = @{}; $keptRows = @()
if (Test-Path $keptFile) {
    $keptRows = @(Import-Csv $keptFile -Delimiter ';' -Encoding UTF8)
    foreach ($r in $keptRows) { $kept["$($r.point)|$($r.packageId.ToLowerInvariant())|$($r.cle)"] = $r.decision }
}

# ---------- rules
# Types whose label is shown as is (capital letter wanted), Conventions §2 « Interfaces des mods ».
$capsTypes = @{}
foreach ($t in @('WorkTypeDef','StatCategoryDef','ConceptDef','ScenarioDef','StorytellerDef','FactionDef','DifficultyDef',
        'TipSetDef','BackstoryDef','Vehicles.UpgradeTreeDef','Vehicles.VehicleTurretDef','Vehicles.IndicatorDef',
        'Exosuit.SlotDef','WalkerGear.SlotDef','Fortified.FFF_CamoDef','Fortified.CompanyDef','XmlExtensions.SettingsMenuDef',
        'ModSettingsFramework.ModOptionCategoryDef','USAC.USACProductDef','VBE.BackgroundImageDef',
        'Sandy_Detailed_RPG_Inventory.ItemSlotDef','PawnTableDef','AchievementsExpanded.AchievementDef',
        'AchievementsExpanded.AchievementTabDef','AlphaPrefabs.PrefabCategoryDef','VSEWW.ModifierDef',
        'SmashTools.Animations.AnimationParameterDef')) { $capsTypes[$t] = 1 }
$pawnSym = '[\[{](?:PAWN|SUBJECT|INITIATOR|RECIPIENT|ANYPAWN|OTHERPAWN|ASKER|ANIMAL|initiator|recipient)_'
$participle = '\b(?:est|était|a été|sera|reste|semble|devient|se sent|paraît|suis|me sens|ai été|s''est) (?:\S+(?:é|i|u|eux|if|ain|ier))[\s.,!]'
$termRules = @(
    @{ n = 'vie-morte (Glossaire : résurrection)'; r = '(?i)vie-morte|mort-vie' },
    @{ n = 'stellique / cataphractaire (officiel : stellaire, cataphracte)'; r = '(?i)stellique|cataphractaire' },
    @{ n = 'pion (officiel : colon)'; r = '(?i)\bpions?\b' },
    @{ n = 'méca (mécanoïde, ou mécha dans Aoba)'; r = '(?i)\b(?:bio)?mécas?\b' },
    @{ n = 'mechanitor laissé en anglais ou mécanitor (officiel : méchanitor)'; r = '(?<![A-Za-z_é])mechanitors?(?![A-Za-z_])|(?i)mécanitor' },
    @{ n = 'griffe motorisée (officiel : griffe énergétique)'; r = '(?i)griffes? motoris' },
    @{ n = 'chaleur neurale (officiel : échauffement neuronal)'; r = '(?i)chaleur neurale' },
    @{ n = 'psylien (officiel : lien psychique)'; r = '(?i)psylien' },
    @{ n = 'acidificateur de mort (officiel : dispositif dissolvant post-mortem)'; r = '(?i)acidificateur de mort' },
    @{ n = 'carburant chimique (officiel : chemfuel)'; r = '(?i)carburant chimique' },
    @{ n = 'cryptosommeil (officiel : hypersommeil)'; r = '(?i)cryptosommeil' },
    @{ n = 'antivide (officiel : anti-vide)'; r = '(?i)antivide' },
    @{ n = 'luciférium (officiel : luciferium)'; r = '(?i)luciférium' },
    @{ n = 'cellule d''énergie vanométrique (officiel : pile vanométrique)'; r = '(?i)cellules? d''énergie vanom' },
    @{ n = 'élision manquée de « de »'; r = '(?i)de (?:assez|artefact|échauffement)' },
    @{ n = 'psylanceur (Royalty : psycho-sensible)'; r = '(?i)psylanc' },
    @{ n = 'psyconcentration (officiel : concentration psychique)'; r = '(?i)psyconcentration' },
    @{ n = 'tiret long'; r = '—' }
)

$enRx = [regex]::new('<!-- EN: (.*?) -->(?:\s*<!--(?:(?!-->)[\s\S])*-->)*\s*<([A-Za-z0-9_.\-]+)>', 'Compiled')

# ---------- glossary (Glossaire.csv, statut validé / officiel): English term -> expected French term(s)
# "a / b / c" pairs with "x / y / z" when the counts match. A French term is found when each of its words
# (articles and prepositions left out) appears by its stem (word minus its last 2 letters: plural, feminine).
$glossary = @{}
$stop = @{}; foreach ($w in 'de','du','des','la','le','les','l','d','à','au','aux','en','et','par','pour','un','une','sur','dans','e') { $stop[$w] = 1 }
# Scope: a row applies to the mods named in its "mods" column (name or packageId containing the name; aliases
# below); a row of the base game or a DLC, or without mods, applies everywhere. A term chosen for one mod
# (« the corps » → « le Corps » in DMS) would otherwise be reported in every mod using the English words.
$modKeys = @{}
foreach ($f in $families) { foreach ($m in $f.mods) { $modKeys[$m.packageId.ToLowerInvariant()] = (($m.name + ' ' + $m.packageId).ToLowerInvariant() -replace '[^a-z0-9]', '') } }
# A name of the "mods" column matches a mod when the whole name is in its name or packageId, or else when each of
# its words is (« DMS Expedition », « VFE Settlers » : abbreviations below; several spellings per abbreviation).
$alias = @{ 'dms' = @('deadmanswitch', 'dms'); 'vpe' = @('vpsycast', 'vpe', 'psycast'); 'vfe' = @('vanillafactionsexpanded', 'vfe')
    'vre' = @('vanillaracesexpanded', 'vre'); 'vqe' = @('vanillaquestsexpanded', 'vqe'); 'vge' = @('gravship', 'vge'); 'vve' = @('vanillavehiclesexpanded', 'vve')
    'epoe' = @('expandedprosthetics', 'epoe'); 've' = @('vanilla', 've'); 'fsf' = @('frozensnowfox', 'fsf'); 'vce' = @('vanillacooking', 'vce', 'vcook')
    'vte' = @('vanillatraitsexpanded', 'vte'); 'aoba' = @('aoba'); 'mo' = @('mo'); 'vbe' = @('vanillabooks', 'vbe', 'vbooks') }
$globalRx = '(?i)^\s*$|\b(?:core|royalty|ideology|biotech|anomaly|odyssey|officiel|jeu de base|général|plusieurs mods|tous)\b'
$unscoped = @{}
function Get-Scope([string]$mods) {
    if ($mods -match $globalRx) { return $null }   # everywhere
    $mods = $mods -replace '\(.*?\)', ''   # « Vanilla Animals Expanded (base, Endangered) »: not mod names
    $set = @{}
    foreach ($tok in ($mods -split '[,;/+]| et ')) {
        $raw = ($tok -replace '\(.*?\)', '').ToLowerInvariant()
        $t = $raw -replace '[^a-z0-9]', ''
        if ($t.Length -lt 2) { continue }
        $alts = if ($alias[$t]) { $alias[$t] } else { @($t) }
        $hit = @($modKeys.Keys | Where-Object { $key = $modKeys[$_]; @($alts | Where-Object { $key.Contains($_) }).Count })
        if (-not $hit.Count) {
            $words = @($raw -split '[^a-z0-9]+' | Where-Object { $_.Length -ge 2 -and $_ -notin 'the', 'and', 'of', 'with', 'mod', 'mods' })
            if ($words.Count -ge 2) {
                $hit = @($modKeys.Keys | Where-Object { $key = $modKeys[$_]
                    -not @($words | Where-Object { $w = $_; $alts = if ($alias[$w]) { $alias[$w] } else { @($w) }; -not @($alts | Where-Object { $key.Contains($_) }).Count }).Count })
            }
        }
        if ($hit.Count) { foreach ($h in $hit) { $set[$h] = 1 } } else { $script:unscoped[$tok.Trim()] = 1 }
    }
    return $set
}
$glossRows = @(Import-Csv (Join-Path $root 'Glossaire.csv') -Delimiter ';' -Encoding UTF8)
# « méca » validated in the glossary for some mods (« neurofibre méca », EBSG « mécas ×»): not flagged there
$mecaOk = @{}
foreach ($g in $glossRows) {
    if ($g.statut -in 'validé', 'officiel' -and $g.francais -match '(?i)\bmécas?\b') { $s = Get-Scope $g.mods; if ($s) { foreach ($m in $s.Keys) { $mecaOk[$m] = 1 } } }
}
foreach ($g in $glossRows) {
    if ($g.statut -notin 'validé', 'officiel') { continue }
    # French that is a note rather than a term (« noms validés le 30/11… », « carrelage marbré en {matériau} »)
    if ($g.francais -match '[{}0-9]|gardé en anglais') { continue }
    $scope = Get-Scope $g.mods
    # generic terms, checked in every mod (07/12/2026, user's request): rows marked « générique » in the portee column
    # (coined names of materials and resources that other mods reuse: deepchem, astrofuel, vaccolithe…; not common
    # words such as glass, sewage, prefab, which make false leads in descriptions), and the rows whose French is the
    # official term (a row that departs from the official term on purpose stays limited to its mods)
    $generic = $g.portee -match 'g.n.rique'
    # a generic or official term is found when one of its words is there (« capsules de récompense » for drop pods:
    # the same thing, worded for the context); a wholly different word is still reported (« astrocarburant », « vide »)
    $any = $generic -or ($g.officiel -and $g.officiel.Trim() -eq $g.francais.Trim())
    if ($any) { $scope = $null }
    if ($scope -ne $null -and $scope.Count -eq 0) { continue }   # mods of the row not found: not checked (listed at the end)
    $ens = @($g.anglais -split '\s+/\s+'); $frs = @($g.francais -split '\s+/\s+')
    if ($ens.Count -ne $frs.Count) { continue }
    # a list whose items share a word written once (« partie de main / de pied / de doigt en réseau ») cannot be paired
    if ($ens.Count -gt 1 -and @($frs | Where-Object { $_ -match "^(?:de|d'|du|des|en|à) " }).Count) { continue }
    for ($i = 0; $i -lt $ens.Count; $i++) {
        $e = ($ens[$i] -replace '\s*\([^)]*\)', '').Trim().ToLowerInvariant()
        $f = ($frs[$i] -replace '\([^)]*\)', '').Trim().ToLowerInvariant()
        # a qualifier in the English limits the term to a context when it is translated by one word
        # ("body part (reclaimed)" -> « pièce » in Reclaim, Reuse, Recycle only); "void touched (trait)" stays checked
        if ($ens[$i] -match '\(' -and $f -notmatch ' ') { continue }
        # one English word ("layer", "tile", "make") has several senses depending on the mod: too many false leads
        # (826 on 4 mods, 06/12/2026); terms of two words or more only
        # (except generic rows: coined names, one sense; a name kept in English, « deepchem », is checked too)
        if ($e -notmatch " " -and -not $generic) { continue }
        if ($e.Length -lt 4 -or $f.Length -lt 3 -or ($e -eq $f -and -not $generic) -or $e -match '[«»=,;:…"]' -or $f -match '[«»=,;:…"]' -or $e -notmatch '^[a-z][a-z'' -]*$') { continue }
        if (-not $glossary.ContainsKey($e)) { $glossary[$e] = New-Object System.Collections.Generic.List[object] }
        foreach ($fa in ($f -split '\s+ou\s+')) {   # « arme consciente ou arme liée »: either one
            $stems = @($fa -split "[\s'’-]+" | Where-Object { $_ -and -not $stop[$_] -and $_.Length -ge 3 } |
                ForEach-Object { if ($_.Length -ge 5) { $_.Substring(0, $_.Length - 2) } else { $_ } })
            if (-not $stems.Count) { continue }
            $same = $glossary[$e] | Where-Object { $_.fr -eq $fa } | Select-Object -First 1
            if (-not $same) { $glossary[$e].Add([pscustomobject]@{ fr = $fa; stems = $stems; scope = $scope; any = $any }) }
            else {
                if ($any) { $same.any = $true }
                if ($same.scope -ne $null) { if ($scope -eq $null) { $same.scope = $null } else { foreach ($k in $scope.Keys) { $same.scope[$k] = 1 } } }
            }
        }
    }
}
# Terms rejected in the glossary remarks (« pas « stellique » », « « fané » écarté », « remplace « … » »,
# « plutôt que « chien » »): reported only when the English of the entry has the row's English term, so a common
# rejected word (« chien », « nid ») is not reported everywhere.
$rejected = New-Object System.Collections.Generic.List[object]
foreach ($g in $glossRows) {
    if ($g.statut -notin 'validé', 'officiel', '') { continue }
    $note = (@($g.remarque, $g.contexte, $g.statut, $g.date) -join ' ')
    $bad = @()
    foreach ($m in [regex]::Matches($note, '(?i)(?:\bpas|\bjamais|\bremplace(?: l''usage)?|plutôt que|\bécarte|\bnon)\s+«\s*([^»]+?)\s*»')) { $bad += $m.Groups[1].Value }
    foreach ($m in [regex]::Matches($note, '«\s*([^»]+?)\s*»\s*(?:,[^«»]*)?\bécarté')) { $bad += $m.Groups[1].Value }
    $bad = @($bad | ForEach-Object { $_ -split '\s*/\s*|\s*,\s*' } | ForEach-Object { $_.Trim().ToLowerInvariant() } |
        Where-Object { $_.Length -ge 3 -and $g.francais.ToLowerInvariant() -notmatch [regex]::Escape($_) })
    # a term rejected by one row but validated by another for some mods (« mécha » : écarté for Core mechanoids,
    # chosen for the Aoba series) is not reported in those mods; validated everywhere: not reported at all
    $except = @{}
    foreach ($b in @($bad)) {
        $bRx = '(?i)(?<![\w-])' + [regex]::Escape($b) + '(?![\w-])'
        foreach ($o in $glossRows) {
            if ($o -eq $g -or $o.statut -notin 'validé', 'officiel' -or $o.francais -notmatch $bRx) { continue }
            $os = Get-Scope $o.mods
            if ($os -eq $null) { $bad = @($bad | Where-Object { $_ -ne $b }); break }
            foreach ($k in $os.Keys) { $except[$k] = 1 }
        }
    }
    if (-not $bad.Count) { continue }
    $ensR =@($g.anglais -split '\s*/\s*' | ForEach-Object { ($_ -replace '\s*\([^)]*\)', '').Trim() } | Where-Object { $_.Length -ge 3 })
    if (-not $ensR.Count) { continue }
    $rejected.Add([pscustomobject]@{
        en = [regex]::new('(?i)(?<![\w-])(?:' + (($ensR | ForEach-Object { [regex]::Escape($_) }) -join '|') + ')(?:s|es)?(?![\w-])')
        bad = [regex]::new('(?i)(?<![\w-])(?:' + (($bad | ForEach-Object { [regex]::Escape($_) }) -join '|') + ')(?![\w-])')
        # scope of the row (mods column); a qualifier in the English (« (schedule) », « (VVE) ») or a one-word
        # rejected term is only checked on short texts (labels), not in descriptions (« tout », « récupération »)
        scope = (Get-Scope $g.mods); except = $except; short = ($g.anglais.Contains('(') -or -not ($bad | Where-Object { $_.Contains(' ') }))
        label = "« $($g.anglais) » → « $($g.francais) », écarté : « $($bad -join ' », « ') »" })
}

$glossRx = $null
if ($glossary.Count) {
    $alt = ($glossary.Keys | Sort-Object Length -Descending | ForEach-Object { [regex]::Escape($_) }) -join '|'
    $glossRx = [regex]::new("(?<![\w-])($alt)(?:s|es)?(?![\w-])", 'IgnoreCase, Compiled')
}

# ---------- official translation (Officiel.csv): (type, field shape, English) -> official French texts
# Same key shape as --fill-official (OfficialFill.Shape: "defName.a.b.c" -> "a/c"); list items and Keyed left out.
function Get-Shape([string]$key) { $p = $key.Split('.'); if ($p.Length -le 2) { $p[-1] } else { $p[1] + '/' + $p[-1] } }
# (PowerShell 5.1 reads curly quotes as string delimiters: written as \u escapes in the regexes)
$normQ = '[' + [char]0x00AB + [char]0x00BB + [char]0x201C + [char]0x201D + '"]'; $normA = [string][char]0x2019; $normS = '[' + [char]0x00A0 + [char]0x202F + ']'
function Get-Norm([string]$s) { (($s -replace $normS, ' ' -replace $normQ, '"' -replace $normA, "'" -replace '\s+', ' ').Trim().TrimEnd('.')).ToLowerInvariant() }
$official = @{}
foreach ($o in (Import-Csv (Join-Path $root 'Officiel.csv') -Delimiter ';' -Encoding UTF8)) {
    if ($o.type -eq 'Keyed' -or $o.champ -match '^\d+$' -or $o.francais -match "`n") { continue }
    $ok = "$($o.type)|$(Get-Shape $o.cle)|$($o.anglais)"
    if (-not $official.ContainsKey($ok)) { $official[$ok] = New-Object System.Collections.Generic.List[string] }
    $official[$ok].Add($o.francais)
}
# official names of ancient things with « antique » (short labels: « barrière de béton antique », « garnison antique »)
$offAntiqueNames = @(Import-Csv (Join-Path $root 'Officiel.csv') -Delimiter ';' -Encoding UTF8 |
    Where-Object { $_.anglais -match '(?i)^ancient ' -and $_.francais -match '(?i)\bantiques?\b' -and $_.francais.Length -le 40 } |
    ForEach-Object { ($_.francais -replace '\s*\(.*$', '').Trim().ToLowerInvariant() } | Select-Object -Unique)
$offAntique = if ($offAntiqueNames.Count) { [regex]::new('(?i)(?:' + (($offAntiqueNames | ForEach-Object { [regex]::Escape($_) + 's?' }) -join '|') + ')', 'Compiled') } else { $null }
$offExcluded = @{}
foreach ($x in (Import-Csv (Join-Path $root 'Remplissage_exclusions.csv') -Delimiter ';' -Encoding UTF8)) { if ($x.source -eq 'officiel') { $offExcluded["$($x.type)|$($x.anglais)"] = 1 } }
# official phrases that hold a glossary term and are translated without it (« chemfuel powered generator » →
# « groupe électrogène »): a text with the phrase and its official translation is not reported for the term
$glossOff = @{}
if ($glossRx) {
    foreach ($ok in $official.Keys) {
        $oen = $ok.Substring($ok.LastIndexOf('|') + 1)
        foreach ($gm in $glossRx.Matches($oen)) {
            $term = $gm.Groups[1].Value.ToLowerInvariant()
            if ($oen.ToLowerInvariant() -eq $term) { continue }
            if (-not $glossOff.ContainsKey($term)) { $glossOff[$term] = @{} }
            foreach ($ofr in $official[$ok]) { $glossOff[$term][$oen.ToLowerInvariant()] = (Get-Norm $ofr) }
        }
    }
}
$glossFr = @{}   # English -> French validated in the glossary (a validated choice wins over the official text)
foreach ($g in (Import-Csv (Join-Path $root 'Glossaire.csv') -Delimiter ';' -Encoding UTF8)) { if ($g.anglais) { $glossFr[$g.anglais.ToLowerInvariant()] += @(Get-Norm $g.francais) } }

$findings = New-Object System.Collections.Generic.List[object]
function Add-Finding($point, $detail, $mod, $type, $file, $key, $value) {
    $k = "$point|$mod|$key"
    $isKept = $kept.ContainsKey($k)
    if ($isKept) { $script:keptSeen[$k] = 1 }
    if ($isKept -and -not $IncludeKept) { $script:keptCount++; return }
    $v = if ($value.Length -gt 200) { $value.Substring(0, 200) + '…' } else { $value }
    $findings.Add([pscustomobject]@{ point = $point; detail = $detail; famille = $familyOf[$mod]; packageId = $mod
        type = $type; fichier = $file; cle = $key; valeur = $v; garde = $(if ($isKept) { 'oui' } else { '' }) })
}
$keptCount = 0; $keptSeen = @{}
$cons = @{}
$consFields = 'label', 'labelShort', 'shortLabel', 'labelPlural', 'labelNoun', 'labelNounPretty', 'pawnLabel', 'pawnsPlural', 'gerundLabel', 'verb', 'gerund'

# ---------- broken encoding
# UTF-8 bytes decoded as Windows-1252 (C3 A9 shown as two characters instead of e-acute, E2 80 99 for the apostrophe,
# C5 93 for oe) or invalid bytes (U+FFFD). The regex is built from code points so that no typographic quote ends a PowerShell string.
# Windows-1252 characters of the bytes 0x80-0x9F, written as code points
$cp1252High = -join (@(0x20AC,0x201A,0x0192,0x201E,0x2026,0x2020,0x2021,0x02C6,0x2030,0x0160,0x2039,0x0152,0x017D,
    0x2018,0x2019,0x201C,0x201D,0x2022,0x2013,0x2014,0x02DC,0x2122,0x0161,0x203A,0x0153,0x017E,0x0178) | ForEach-Object { [char]$_ })
$mojibakeRx = [string][char]0xC3 + '[\x80-\xBF' + $cp1252High + ']|' + [char]0xC2 + '[\xA0-\xBF]|' + [char]0xE2 + [char]0x20AC + '|' + [char]0xC5 + '[' + [char]0x201C + [char]0x2019 + ']|' + [char]0xFFFD
function Get-MojibakeDetail([string]$text) {
    $m = [regex]::Match($text, $mojibakeRx)
    if ($m.Value -eq [string][char]0xFFFD) { return 'octets invalides (caractère de remplacement U+FFFD)' }
    $shown = $m.Value.Replace([string][char]0xA0, '[insécable]')
    try {
        $fixed = [Text.Encoding]::UTF8.GetString([Text.Encoding]::GetEncoding(1252).GetBytes($m.Value + $text.Substring($m.Index + $m.Length, [Math]::Min(1, $text.Length - $m.Index - $m.Length))))
        return "UTF-8 lu en Windows-1252 : « $shown » (probablement « $($fixed.Substring(0,1)) »)"
    } catch { return "UTF-8 lu en Windows-1252 : « $shown »" }
}

# ---------- scan
$mods = Get-ChildItem $OutRoot -Directory | Where-Object { Test-Path (Join-Path $_.FullName 'Languages\French') }
$nMods = 0; $nEntries = 0
foreach ($md in $mods) {
    $mod = $md.Name.ToLowerInvariant()
    $fam = $familyOf[$mod]
    if ($onlyList.Count -and -not ($onlyMods[$mod] -or ($fam -and $onlyFams[$fam]))) { continue }
    $nMods++
    $isAoba = $familyOf[$mod] -eq 'FrenchPack_Aoba'
    # base, then the conditional variants of the mod (Variantes\<X>\Languages\French)
    $frDirs = @(Join-Path $md.FullName 'Languages\French') + @(Get-ChildItem (Join-Path $md.FullName 'Variantes') -Directory -ErrorAction SilentlyContinue |
        ForEach-Object { Join-Path $_.FullName 'Languages\French' } | Where-Object { Test-Path $_ })
    foreach ($frDir in $frDirs) {
    foreach ($fi in (Get-ChildItem $frDir -Recurse -File -Filter *.xml)) {
        $rel = $fi.FullName.Substring($frDir.Length + 1)
        $type = if ($rel -match '^DefInjected\\([^\\]+)\\') { $Matches[1] } elseif ($rel -like 'Keyed\*') { 'Keyed' } else { '' }
        $txt = [IO.File]::ReadAllText($fi.FullName, [Text.Encoding]::UTF8)
        # English of each key: "<!-- EN: … -->" above it (other comments may sit between)
        $enOf = @{}
        foreach ($m in $enRx.Matches($txt)) { $enOf[$m.Groups[2].Value] = [Net.WebUtility]::HtmlDecode($m.Groups[1].Value) }
        $txt = [regex]::Replace($txt, '(?s)<!--.*?-->', '')
        $txt = [regex]::Replace($txt, '<rep><path>([^<]*)</path><trans>([^<]*)</trans></rep>', '<$1>$2</$1>')   # clé non valide en balise (extracteur)
        $vals = [ordered]@{}
        foreach ($m in [regex]::Matches($txt, '<([A-Za-z0-9_.\-]+)>([^<]*)</\1>')) {
            if ($m.Groups[1].Value -ne 'li') { $vals[$m.Groups[1].Value] = $m.Groups[2].Value }
        }
        foreach ($m in [regex]::Matches($txt, '<([A-Za-z0-9_.\-]+)>\s*((?:<li>[^<]*</li>\s*)+)</\1>')) {
            $i = 0
            foreach ($li in [regex]::Matches($m.Groups[2].Value, '<li>([^<]*)</li>')) { $vals["$($m.Groups[1].Value)[$i]"] = $li.Groups[1].Value; $i++ }
        }
        foreach ($k in $vals.Keys) {
            $v = $vals[$k]
            if ($v -eq 'TODO' -or $v -eq '') { continue }
            $nEntries++
            $field = if ($k -match '\.([A-Za-z]+)(?:\[\d+\])?$') { $Matches[1] } else { '' }
            # broken encoding (08/12/2026): UTF-8 read as Windows-1252 then saved again, or invalid UTF-8 bytes
            if ($v -cmatch $mojibakeRx) { Add-Finding 'Encodage' (Get-MojibakeDetail $v) $mod $type $rel $k $v }
            # syntax
            if ($v -match '§|\}P\{') { Add-Finding 'Syntaxe' 'raccourci non développé (§, }P{)' $mod $type $rel $k $v }
            foreach ($g in [regex]::Matches($v, '\{([A-Za-z]+)_gender\s*\?([^{}]*)\}')) {
                if ($g.Groups[2].Value -notmatch ':') { Add-Finding 'Syntaxe' '{X_gender ? …} sans « : »' $mod $type $rel $k $v }
            }
            if (([regex]::Matches($v, '\{')).Count -ne ([regex]::Matches($v, '\}')).Count) { Add-Finding 'Syntaxe' 'accolades non appariées' $mod $type $rel $k $v }
            if (([regex]::Matches($v, '\[')).Count -ne ([regex]::Matches($v, '\]')).Count) { Add-Finding 'Syntaxe' 'crochets non appariés' $mod $type $rel $k $v }
            if ($v -cmatch '(?:^|[\s(«])[Ss]''[\[{][A-Za-z]+_pronoun') { Add-Finding 'Syntaxe' 'S''[X_pronoun] (donne « S''elle »)' $mod $type $rel $k $v }
            if ($v -cmatch '[\[{][A-Za-z]+_objective[\]}] (?:a|ai|as|avait|ont) ') { Add-Finding 'Syntaxe' '[X_objective] devant l''auxiliaire (« la a »)' $mod $type $rel $k $v }
            if ($v -cmatch '\bTODO\b') { Add-Finding 'Syntaxe' 'TODO dans un texte' $mod $type $rel $k $v }
            # terms
            foreach ($tr in $termRules) {
                if ($v -match $tr.r) { if ($mecaOk[$mod] -and $tr.n -like 'méca *') { continue }; if ($tr.n -eq 'tiret long') { Add-Finding 'Tiret long' $tr.n $mod $type $rel $k $v } else { Add-Finding 'Termes' $tr.n $mod $type $rel $k $v } }
            }
            if (-not $isAoba -and $v -match '(?i)\bméchas?\b') { Add-Finding '« mécha » hors série Aoba' 'mécha hors famille Aoba (mécanoïde)' $mod $type $rel $k $v }
            if ($field -eq 'cooldownEndedMessage' -and $v -match 'prêt') { Add-Finding 'Termes' 'navette : tournure neutre « peut de nouveau décoller »' $mod $type $rel $k $v }
            # English-based checks (key with an "EN:" comment, list items excluded)
            $en = $enOf[$k]
            if ($en -and $type -and $type -ne 'Keyed' -and $k -notmatch '\[\d+\]$') {
                $offs = $official["$type|$(Get-Shape $k)|$en"]
                # left out (tried on 07/12/2026, 1 534 leads, mostly noise there): long texts (descriptions written for
                # their own def), official texts that differ between themselves (the wording depends on the def:
                # « Ingest {0} » = « Injecter » or « Prendre »), two forms of {X_gender ? …} (equivalent wordings),
                # gene symbols (name fragments)
                if ($offs -and -not $offExcluded["$type|$en"] -and $en.Length -le 60 -and $k -notmatch '\.symbol$' -and
                    @($offs | ForEach-Object { Get-Norm $_ } | Select-Object -Unique).Count -eq 1 -and
                    -not ($v -match '_gender' -and $offs[0] -match '_gender')) {
                    $nv = Get-Norm $v
                    $gl = $glossFr[$en.ToLowerInvariant()]
                    # agreement or plural only (« désirée » / « désiré », « armure » / « armures »): same wording
                    $loose = { param($s) ((Get-Norm $s) -replace '(?:es|e|s|x)\b', '') }
                    $lv = & $loose $v
                    $same = @($offs | Where-Object { (Get-Norm $_) -eq $nv -or (& $loose $_) -eq $lv }).Count
                    # pack conventions that differ from the official text on purpose: « mécha » in Aoba, shuttle message
                    $conv = ($isAoba -and $v -match '(?i)\bméchas?\b' -and $offs[0] -match '(?i)mécanoïde') -or $field -eq 'cooldownEndedMessage' -or $field -eq 'debugLabel' -or
                        # verb of the item (« Ingest {0} » = « Injecter » for the only official syringe), fuel of the def
                        $field -in 'ingestCommandString', 'ingestReportString' -or $en -eq 'Fuel'
                    if (-not $same -and -not $conv -and -not ($gl -and $gl -contains $nv)) {
                        Add-Finding 'Officiel' ("même anglais, même champ que l'officiel : « " + (($offs | Select-Object -Unique) -join ' » ou « ') + ' »') $mod $type $rel $k $v
                    }
                }
                # consistency between mods (07/12/2026): short labels with the same English, type and field; compared
                # after the scan. Texts with an official translation are left to the check above
                elseif (-not $offs -and $en.Length -le 40 -and $field -in $consFields -and $v -notmatch '[{\[]') {
                    $ck = "$type|$field|$($en.ToLowerInvariant())"
                    if (-not $cons.ContainsKey($ck)) { $cons[$ck] = New-Object System.Collections.Generic.List[object] }
                    $cons[$ck].Add([pscustomobject]@{ mod = $mod; type = $type; rel = $rel; k = $k; v = $v; n = ((Get-Norm $v) -replace '(?:es|e|s|x)\b', '') })
                }
            }
            if ($en) {
                foreach ($rj in $rejected) { if (($rj.scope -eq $null -or $rj.scope[$mod]) -and -not $rj.except[$mod] -and -not ($rj.short -and $en.Length -gt 60) -and $rj.bad.IsMatch($v) -and $rj.en.IsMatch($en)) { Add-Finding 'Glossaire, terme écarté' $rj.label $mod $type $rel $k $v } }
                # ancient: « ancien » (« mercenaires antiques » wrong); « antique » kept for Antiquity (« grec antique »,
                # « judaïsme antique ») and for the game's « Danger antique » (official Keyed; the official text says
                # « ancien » about 170 times, « antique » about 20); the names the official text gives with « antique »
                # (« réverbère antique », « mercenaires antiques », « cheminée antique »…: $offAntique) are kept
                if ($en -match '(?i)\bancient\b' -and $v -match '(?i)\bantiques?\b' -and -not ($offAntique -and $offAntique.IsMatch($v)) -and
                    $v -notmatch '(?i)\b(?:grecs?|grecques?|romains?|romaines?|égyptiens?|égyptiennes?|antiquité|classiques?|perses?|babylonien\w*|grèce|rome|égypte|\w+[iï]smes?)\b|\bantiques? (?:grecs?|grecques?|romains?|romaines?)|\bdangers? antiques?|à l''antique|\bcultures? antiques?') {
                    Add-Finding 'Termes' 'ancient traduit « antique » (« ancien », sauf Antiquité : « grec antique »)' $mod $type $rel $k $v
                }
                # void: « néant » is Anomaly's void (monolith, cult, grey dimension); the void of space stays « vide »,
                # and gene symbols (xenotype name fragments) are not checked
                if ($en -match '(?i)\bvoid\b' -and $v -match '(?i)\bvides?\b' -and $k -notmatch '\.symbolPack\.' -and
                    $en -notmatch '(?i)\b(?:space|stars?|vacuum|gravship|comet|asteroids?|hull|spacecraft)\b') {
                    Add-Finding 'Termes' 'void traduit « vide » (officiel Anomaly : néant)' $mod $type $rel $k $v
                }
                # validated glossary terms: the English term is in the text, its French term is not
                # gendered forms differ (« brebis », « bélier », « grande dame de guerre »)
                if ($glossRx -and $k -notmatch 'labelFemale|labelMale|leaderTitleFemale') {
                    $vl = $v.ToLowerInvariant()
                    $done = @{}
                    foreach ($gm in $glossRx.Matches($en)) {
                        $term = $gm.Groups[1].Value.ToLowerInvariant()
                        if ($done[$term]) { continue }; $done[$term] = 1
                        # the English kept as is: a mod name (« Repair Hubs », « Defensive Positions »)
                        if ($vl.Contains($term)) { continue }
                        $exp = @($glossary[$term] | Where-Object { $_.scope -eq $null -or $_.scope[$mod] })
                        if (-not $exp.Count) { continue }
                        $ok = $false
                        foreach ($e in $exp) { $miss = @($e.stems | Where-Object { -not $vl.Contains($_) }).Count; if ($miss -eq 0 -or ($e.any -and $miss -lt $e.stems.Count)) { $ok = $true; break } }
                        if (-not $ok -and $glossOff[$term]) { $enl = $en.ToLowerInvariant(); $vn = Get-Norm $v; foreach ($p in $glossOff[$term].Keys) { if ($enl.Contains($p) -and $vn.Contains($glossOff[$term][$p])) { $ok = $true; break } } }
                        if (-not $ok) { Add-Finding 'Glossaire' ("« $term » → « " + (($exp | ForEach-Object { $_.fr }) -join ' » ou « ') + ' »') $mod $type $rel $k $v }
                    }
                }
            }
            # scenarios: the list shows label / scenario.name as written (official: capital letter)
            if ($type -eq 'ScenarioDef' -and ($field -eq 'label' -or $k -match '\.scenario\.name$') -and $v -cmatch '^\p{Ll}') {
                Add-Finding 'Majuscules des scénarios' 'nom de scénario en minuscule (officiel : « Atterrissage forcé »)' $mod $type $rel $k $v
            }
            if ($type -eq 'ScenarioDef' -and $k -match '^(.*)\.scenario\.name$' -and $vals.Contains("$($Matches[1]).label") -and
                $vals["$($Matches[1]).label"] -ne 'TODO' -and $vals["$($Matches[1]).label"] -ne $v -and
                $enOf[$k] -and $enOf[$k] -eq $enOf["$($Matches[1]).label"]) {
                # PostLoad copies label only when scenario.name is empty: a name of the mod's own (VFEI2 Mercenaries / New Squad) is fine
                Add-Finding 'Scénarios' 'scenario.name différent de label au même anglais (corriger les deux)' $mod $type $rel $k $v
            }
            # capitals
            if ($field -eq 'label' -and -not $capsTypes[$type] -and -not ($type -eq 'RitualOutcomeEffectDef' -and $k -match 'outcomeChances') -and $type -ne 'Keyed' -and $v -ne 'Particule' -and $v -cmatch '^\p{Lu}\P{Lu}') {
                Add-Finding 'Majuscules des libellés' 'libellé en majuscule' $mod $type $rel $k $v
            }
            # research descriptions, recipe job strings
            if ($type -eq 'ResearchProjectDef' -and $field -eq 'description' -and $v -cmatch '^\p{L}+(?:er|ir|re)\b' -and
                $v -cnotmatch '^(?:Vous|Permet|Hiver|Fer|Laser|Cuir|Air|Super|Lumière|Poudre|Bière|Pierre|Matière|Guerre|Cuivre|Verre|Ancre|Sabre|Fibre|Titre|Plâtre|Arbre|Cadre)\b') {
                Add-Finding 'Descriptions de recherche' 'infinitif en tête (officiel : « Vous permet de… »)' $mod $type $rel $k $v
            }
            if ($type -eq 'RecipeDef' -and $field -eq 'jobString' -and $v -match '^\S+(?:tion|age|ment) d') { Add-Finding 'jobString' 'nom (officiel : 3e personne « Fabrique… »)' $mod $type $rel $k $v }
            # install / remove operations: indefinite article, as in the official majority (08/12/2026)
            if ($type -eq 'RecipeDef' -and $field -match '^(?:label|description|jobString)$' -and $v -cmatch '^(?:[Ii]nstaller?|[Rr]etirer?) (?:le|la|les|l'')(?:\s|(?<=l'')\S)') {
                Add-Finding 'Article des opérations' 'article défini (officiel : « Installe un / Retire une… »)' $mod $type $rel $k $v
            }
            # gender
            if (($v -cmatch $pawnSym -or ($type -eq 'ThoughtDef' -and $field -eq 'description' -and $v -cmatch '\b(?:Je|je|J''|j'')')) -and
                $v -notmatch '_gender \?' -and $v -match $participle) {
                Add-Finding 'Accord au genre du colon' 'participe sans {X_gender ? …}' $mod $type $rel ($k -replace '\[\d+\]$', '') $v
            }
        }
        # PawnKind forms
        if ($type -eq 'PawnKindDef') {
            foreach ($k in @($vals.Keys)) {
                if ($k -notmatch '^(.*)\.label$') { continue }
                $b = $Matches[1]; $lab = $vals[$k]
                if ($lab -eq 'TODO') { continue }
                foreach ($s in 'labelPlural', 'labelMalePlural', 'labelFemalePlural') {
                    if ($vals["$b.$s"] -eq $lab -and $lab -notmatch '[sxz»"]$' -and $lab -cnotmatch '^\S*[A-Z0-9-]{2,}') {
                        Add-Finding 'Formes des PawnKind' 'pluriel identique au singulier' $mod $type $rel "$b.$s" $lab
                    }
                }
                if ($vals["$b.labelFemale"] -eq $lab) { Add-Finding 'Formes des PawnKind' 'féminin identique au masculin' $mod $type $rel "$b.labelFemale" $lab }
            }
        }
    }
    # word files (Strings\**\*.txt): broken encoding only, text before the "//" comment
    foreach ($fi in (Get-ChildItem $frDir -Recurse -File -Filter *.txt -ErrorAction SilentlyContinue)) {
        $rel = $fi.FullName.Substring($frDir.Length + 1)
        $n = 0
        foreach ($line in [IO.File]::ReadAllLines($fi.FullName, [Text.Encoding]::UTF8)) {
            $n++
            $w = ($line -split '//', 2)[0].Trim()
            if ($w -eq '' -or $w -eq 'TODO') { continue }
            if ($w -cmatch $mojibakeRx) { Add-Finding 'Encodage' (Get-MojibakeDetail $w) $mod 'Strings' $rel "ligne $n" $w }
        }
    }
    }
}

# ---------- consistency between mods: the translation used by most mods (at least 2) wins; the others are reported.
# A tie, or a group where no translation is shared by 2 mods, is left out (no reference to follow).
foreach ($ck in $cons.Keys) {
    $grp = $cons[$ck]
    $byN = @($grp | Group-Object n | ForEach-Object { [pscustomobject]@{ n = $_.Name; mods = @($_.Group | ForEach-Object { $_.mod } | Select-Object -Unique); items = $_.Group } } |
        Sort-Object { $_.mods.Count } -Descending)
    if ($byN.Count -lt 2) { continue }
    if ($byN[0].mods.Count -lt 2 -or $byN[0].mods.Count -eq $byN[1].mods.Count) {
        $en = $ck.Substring($ck.LastIndexOf('|') + 1)
        $allMods = @($grp | ForEach-Object { $_.mod } | Select-Object -Unique)
        if ($allMods.Count -lt 2) { continue }
        $variants = ($byN | ForEach-Object { '« ' + $_.items[0].v + ' » (' + ($_.mods -join ', ') + ')' }) -join ' / '
        foreach ($it in $grp) { Add-Finding 'Cohérence entre mods, sans majorité' ("« $en » : $variants") $it.mod $it.type $it.rel $it.k $it.v }
        continue
    }
    $ref = $byN[0].items[0].v; $en = $ck.Substring($ck.LastIndexOf('|') + 1)
    foreach ($o in $byN[1..($byN.Count - 1)]) {
        foreach ($it in $o.items) {
            if ($byN[0].mods -contains $it.mod) { continue }   # the mod also has the common wording: two senses in one mod
            Add-Finding 'Cohérence entre mods' ("« $en » traduit « $ref » dans $($byN[0].mods.Count) mods") $it.mod $it.type $it.rel $it.k $it.v
        }
    }
}

# ---------- output
$dir = Split-Path $Csv -Parent
if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir | Out-Null }
$findings | Export-Csv $Csv -Delimiter ';' -Encoding UTF8 -NoTypeInformation
Write-Host ("Mods relevés : {0}, entrées traduites lues : {1}" -f $nMods, $nEntries)
Write-Host ("Cas gardés (Dette_gardes.csv) ignorés : {0}" -f $keptCount)
if ($unscoped.Count) { Write-Host ("Glossaire : mods de la colonne « mods » introuvables dans Families.json (lignes non contrôlées) : {0}" -f (($unscoped.Keys | Sort-Object) -join ', ')) }
if (-not $onlyList.Count) { $unused = @($kept.Keys | Where-Object { -not $keptSeen[$_] }).Count; if ($unused) { Write-Host ("Entrées de Dette_gardes.csv plus relevées (texte corrigé ou règle changée, à retirer) : {0}" -f $unused) } }
if ($findings.Count -eq 0) { Write-Host 'Aucun écart relevé.' }
else {
    $findings | Group-Object point, detail | Sort-Object Count -Descending |
        ForEach-Object { Write-Host ("{0,6}  {1}" -f $_.Count, $_.Name) }
    Write-Host "Détail : $Csv"
}

if ($PruneKept) {
    if ($onlyList.Count) { Write-Warning '-PruneKept ignoré avec -Only (il faut un relevé complet).' }
    else {
        # keep the raw lines (no BOM, minimal quoting, CRLF) so the diff only shows the removed rows
        $raw = [IO.File]::ReadAllLines($keptFile, [Text.Encoding]::UTF8)
        $keepLines = New-Object System.Collections.Generic.List[string]; $gone = New-Object System.Collections.Generic.List[string]
        $keepLines.Add($raw[0]); $gone.Add($raw[0]); $hdr = @(($raw[0] -split ';') -replace '^"|"$', '')
        foreach ($line in ($raw | Select-Object -Skip 1)) {
            if (-not $line.Trim()) { continue }
            $r = @(ConvertFrom-Csv -InputObject $line -Delimiter ';' -Header $hdr)[0]
            if ($keptSeen["$($r.point)|$($r.packageId.ToLowerInvariant())|$($r.cle)"]) { $keepLines.Add($line) } else { $gone.Add($line) }
        }
        $hadBom = ([IO.File]::ReadAllBytes($keptFile) | Select-Object -First 1) -eq 0xEF
        [IO.File]::WriteAllText($keptFile, (($keepLines -join "`r`n") + "`r`n"), (New-Object Text.UTF8Encoding $hadBom))
        $goneFile = Join-Path $root 'Inventaire\work\Dette_gardes_retirees.csv'
        [IO.File]::WriteAllText($goneFile, (($gone -join "`r`n") + "`r`n"), (New-Object Text.UTF8Encoding $true))
        Write-Host ("Dette_gardes.csv : {0} entrées retirées (liste : {1}), {2} gardées" -f ($gone.Count - 1), $goneFile, ($keepLines.Count - 1))
    }
}

if ($AddToKept -and $findings.Count) {
    $new = $findings | Where-Object { $_.garde -ne 'oui' } | Sort-Object point, packageId, cle -Unique |
        Select-Object point, @{ n = 'decision'; e = { $KeptReason } }, packageId, type, cle, valeur
    if (Test-Path $keptFile) {
        $lines = $new | ConvertTo-Csv -Delimiter ';' -NoTypeInformation | Select-Object -Skip 1
        [IO.File]::AppendAllText($keptFile, (($lines -join "`r`n") + "`r`n"), (New-Object Text.UTF8Encoding $false))
    } else { $new | Export-Csv $keptFile -Delimiter ';' -Encoding UTF8 -NoTypeInformation }
    Write-Host ("Ajoutés à Dette_gardes.csv : {0}" -f @($new).Count)
}
