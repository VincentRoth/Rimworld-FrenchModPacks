<#
.SYNOPSIS
    Relevé de la dette de traduction : écarts aux règles de Conventions.md dans les textes déjà traduits.

.DESCRIPTION
    Lit TranslationExtractTool\out\<packageId>\Languages\French (lecture seule) et Families.json, et relève
    sur les entrées traduites (hors TODO et commentaires) :
      - Syntaxe : raccourcis non développés (§, }P{), {X_gender ? ...} sans « : », accolades ou crochets
        non appariés, « S'[X_pronoun] » (donnerait « S'elle »), « [X_objective] a » (donnerait « la a »),
        TODO laissé dans un texte ;
      - Termes : vie-morte, stellique, cataphractaire, pion, méca, mechanitor ou mécanitor (officiel : méchanitor), « mécha » hors famille Aoba,
        message des navettes au masculin, tiret long ;
      - Majuscules des libellés (label en majuscule, hors types affichés tels quels, Conventions §2) ;
      - Descriptions de recherche à l'infinitif, jobString au nom (« Fabrication de… ») ;
      - Accord au genre du colon : participe après un symbole de colon, sans {X_gender ? ...} ;
      - Formes des PawnKind : pluriel identique au singulier, féminin identique au masculin.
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
        'Exosuit.SlotDef','WalkerGear.SlotDef','Fortified.FFF_CamoDef','XmlExtensions.SettingsMenuDef',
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
                if ($v -match $tr.r) { if ($tr.n -eq 'tiret long') { Add-Finding 'Tiret long' $tr.n $mod $type $rel $k $v } else { Add-Finding 'Termes' $tr.n $mod $type $rel $k $v } }
            }
            if (-not $isAoba -and $v -match '(?i)\bméchas?\b') { Add-Finding '« mécha » hors série Aoba' 'mécha hors famille Aoba (mécanoïde)' $mod $type $rel $k $v }
            if ($field -eq 'cooldownEndedMessage' -and $v -match 'prêt') { Add-Finding 'Termes' 'navette : tournure neutre « peut de nouveau décoller »' $mod $type $rel $k $v }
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
    }
}

# ---------- output
$dir = Split-Path $Csv -Parent
if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir | Out-Null }
$findings | Export-Csv $Csv -Delimiter ';' -Encoding UTF8 -NoTypeInformation
Write-Host ("Mods relevés : {0}, entrées traduites lues : {1}" -f $nMods, $nEntries)
Write-Host ("Cas gardés (Dette_gardes.csv) ignorés : {0}" -f $keptCount)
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
        $keep = @($keptRows | Where-Object { $keptSeen["$($_.point)|$($_.packageId.ToLowerInvariant())|$($_.cle)"] })
        $keep | Export-Csv $keptFile -Delimiter ';' -Encoding UTF8 -NoTypeInformation
        Write-Host ("Dette_gardes.csv : {0} entrées retirées, {1} gardées" -f ($keptRows.Count - $keep.Count), $keep.Count)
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
