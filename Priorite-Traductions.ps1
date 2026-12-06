<#
.SYNOPSIS
    Classe les mods du pack par urgence de traduction : textes que le jeu fige dans la sauvegarde.

.DESCRIPTION
    Lit Families.json et TranslationExtractTool\out\<packageId>\Languages\French (et Variantes), en lecture seule.
    Retient les entrees encore a TODO et celles marquees « ATTENTION : texte EN modifie » (traduction perimee),
    et les range par categorie de texte :

      Scenario   ScenarioDef : nom, resume, description et textes du scenario sont copies dans la sauvegarde
                 (Scenario.ExposeData).
      Quete      QuestScriptDef : nom, description et lettres de la quete, resolus a sa creation (Quest.ExposeData).
      Lettre     champs letter*/ *message* des defs (IncidentDef.letterText, deathMessage...) et cles Keyed
                 dont le nom contient Letter, Message ou Msg : le texte des lettres et des messages est copie dans
                 l'archive (Letter/ChoiceLetter/Message.ExposeData).
      Noms       textes generes une fois puis gardes : RulePackDef (generateurs de noms, titres d'oeuvres d'art,
                 factions, colonies), rulesStrings de toute def (titres et descriptions des livres, noms et
                 descriptions d'ideologie, rituels), FactionDef.fixedName, TaleDef (Faction, Ideo, Book,
                 CompArt, Precept_Ritual.ExposeData).
      Mots       fichiers de mots (Languages\French\Strings\**\*.txt), lignes encore a TODO : prenoms, noms de
                 famille, mots des generateurs.
      Journal    InteractionDef et RulePackDef du journal de combat : le texte du journal n'est PAS fige (il est
                 regenere a l'affichage depuis la def, LogEntry/PlayLogEntry_Interaction), mais il s'affiche en
                 anglais tant qu'il manque. Compte a part, poids faible.

    Verifie dans le code du jeu 1.7 le 06/12/2026. Les categories reposent sur le type de def et le nom du champ :
    un texte de mod affiche par un code C# sans ces indices (Keyed generique) n'est pas reconnu.

    Affichage par categorie (un mod apparait dans chaque categorie ou il a des entrees), mods tries par nombre
    d'entrees ; -ParMod affiche plutot une ligne par mod, triee par entrees figees (Scenario + Quete + Lettre +
    Noms + Mots), puis Journal.
    Sorties (Inventaire\work) : Priorites_traduction_par_categorie.csv (une ligne par categorie et par mod),
    Priorites_traduction.csv (une ligne par mod, une colonne par categorie) et Priorites_traduction_detail.csv
    (une ligne par entree, avec l'anglais).

.PARAMETER Only
    Familles a traiter (liste, prefixe FrenchPack_ facultatif), ex. -Only Progression,Aoba.

.PARAMETER Mod
    packageId a traiter (liste), ex. -Mod ferny.progressionbionics.

.PARAMETER Top
    Nombre de mods affiches par categorie (ou au total avec -ParMod) ; defaut 40, 0 = tous.

.PARAMETER ParMod
    Affiche une ligne par mod (colonnes par categorie) au lieu des listes par categorie.

.PARAMETER Exclude
    packageId ignores en plus de la liste des textes gardes.

.PARAMETER KeptPath
    Textes laisses en anglais a dessein (defaut Inventaire\Textes_gardes.csv : packageId ; fichier = chemin sous
    Languages\French, jokers permis, ex. Strings\Names\*.txt ou * ; cle = cle XML, jokers permis, vide = toutes ;
    raison ; source). Ils ne sont pas comptes ; le total ignore est affiche.

.PARAMETER WithKept
    Compte aussi les textes gardes.

.PARAMETER NoAttention
    Ne compte que les TODO (ignore les traductions marquees ATTENTION).

.EXAMPLE
    .\Priorite-Traductions.ps1
    .\Priorite-Traductions.ps1 -Only Progression -Top 0
#>
[CmdletBinding()]
param(
    [string]$OutRoot,
    [string]$Placeholder = 'TODO',
    [string[]]$Only,
    [string[]]$Mod,
    [int]$Top = 40,
    [switch]$NoAttention,
    [string[]]$Exclude,
    [string]$CsvPath,
    [string]$DetailPath,
    [string]$CategoryPath,
    [switch]$ParMod,
    [string]$KeptPath,
    [switch]$WithKept
)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
if (-not $OutRoot) { $OutRoot = Join-Path (Split-Path $root -Parent) 'TranslationExtractTool\out' }
$work = Join-Path $root 'Inventaire\work'
if (-not $CsvPath) { $CsvPath = Join-Path $work 'Priorites_traduction.csv' }
if (-not $DetailPath) { $DetailPath = Join-Path $work 'Priorites_traduction_detail.csv' }
if (-not $CategoryPath) { $CategoryPath = Join-Path $work 'Priorites_traduction_par_categorie.csv' }

$families = Get-Content (Join-Path $root 'Families.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$onlyList = @($Only | ForEach-Object { $_ -split '[,;]' } | ForEach-Object { $_.Trim() } | Where-Object { $_ } |
    ForEach-Object { if ($_ -like 'FrenchPack_*') { $_ } else { "FrenchPack_$_" } })
$modList = @($Mod | ForEach-Object { $_ -split '[,;]' } | ForEach-Object { $_.Trim().ToLowerInvariant() } | Where-Object { $_ })

# Texts kept in English on purpose (proper names, user decisions): Inventaire\Textes_gardes.csv
# (packageId;fichier;cle;raison;source ; fichier = path under Languages\French, cle = XML key, wildcards allowed, empty cle = all).
if (-not $KeptPath) { $KeptPath = Join-Path $root 'Inventaire\Textes_gardes.csv' }
$kept = @()
if (Test-Path $KeptPath) {
    $kept = @(Import-Csv $KeptPath -Delimiter ';' -Encoding UTF8 | Where-Object { $_.packageId } |
        ForEach-Object { [pscustomobject]@{ packageId = $_.packageId.Trim().ToLowerInvariant(); fichier = "$($_.fichier)".Trim()
            cle = $(if ("$($_.cle)".Trim()) { "$($_.cle)".Trim() } else { '*' }) } })
}
function Test-Kept([string]$packageId, [string]$relFr, [string]$key) {
    if ($WithKept) { return $false }
    $p = $packageId.ToLowerInvariant()
    foreach ($k in $kept) {
        if ($k.packageId -eq $p -and $relFr -like $k.fichier -and $key -like $k.cle) { return $true }
    }
    return $false
}
$keptLines = 0; $keptFiles = 0; $keptEntries = 0

$categories = @('Scenario', 'Quete', 'Lettre', 'Noms', 'Mots', 'Journal')
$frozen = @('Scenario', 'Quete', 'Lettre', 'Noms', 'Mots')

# Category of an entry from its def type (DefInjected folder) and its key; $null = not a priority text.
function Get-Category([string]$section, [string]$defType, [string]$key) {
    $field = if ($key.Contains('.')) { $key.Substring($key.IndexOf('.') + 1) } else { '' }
    if ($section -eq 'Keyed') {
        if ($key -match '(?i)letter|message|msg') { return 'Lettre' }
        return $null
    }
    $t = $defType -replace '^.*\.', ''          # namespace prefix of mod def types (VEF.Abilities.AbilityDef)
    if ($t -eq 'ScenarioDef') { return 'Scenario' }
    if ($t -eq 'QuestScriptDef') { return 'Quete' }
    if ($t -eq 'InteractionDef') { return 'Journal' }
    if ($t -eq 'RulePackDef' -and $key -match '(?i)^[^.]*(combat|battle|logentry|maneuver|transition|damage|interaction)') { return 'Journal' }
    if ($field -match '(?i)letter|message') { return 'Lettre' }
    if ($t -in @('RulePackDef', 'TaleDef')) { return 'Noms' }
    if ($field -match '(?i)(^|\.)(rulesStrings|rulesRaw|rulesFiles)$|(^|\.)fixedName$') { return 'Noms' }
    return $null
}

function Get-Comments($el) {
    $list = @()
    $n = $el.PreviousSibling
    while ($n -and $n.NodeType -ne 'Element') {
        if ($n.NodeType -eq 'Comment') { $list += $n.Value.Trim() }
        $n = $n.PreviousSibling
    }
    $list
}

$rows = New-Object System.Collections.Generic.List[object]
$detail = New-Object System.Collections.Generic.List[object]
foreach ($fam in $families) {
    if ($onlyList.Count -gt 0 -and $onlyList -notcontains $fam.folder) { continue }
    $famName = $fam.folder -replace '^FrenchPack_', ''
    foreach ($m in $fam.mods) {
        $pid_ = $m.packageId
        if ($modList.Count -gt 0 -and $modList -notcontains $pid_.ToLowerInvariant()) { continue }
        if (@($Exclude | ForEach-Object { $_ -split '[,;]' } | ForEach-Object { $_.Trim().ToLowerInvariant() }) -contains $pid_.ToLowerInvariant()) { continue }
        $base = Join-Path $OutRoot "$pid_\Languages\French"
        if (-not (Test-Path $base)) { continue }
        $dirs = @($base) + @(Get-ChildItem (Join-Path $OutRoot "$pid_\Variantes") -Directory -ErrorAction SilentlyContinue |
            ForEach-Object { Join-Path $_.FullName 'Languages\French' } | Where-Object { Test-Path $_ })
        $count = @{}; foreach ($c in $categories) { $count[$c] = 0 }
        $todoAll = 0
        foreach ($d in $dirs) {
            foreach ($f in Get-ChildItem $d -Recurse -Filter *.xml) {
                $rel = $f.FullName.Substring($d.Length).TrimStart('\')
                $parts = $rel -split '\\'
                $section = $parts[0]
                $defType = if ($section -eq 'DefInjected' -and $parts.Count -gt 2) { $parts[1] } else { '' }
                if ($section -notin @('DefInjected', 'Keyed')) { continue }
                try { $doc = New-Object System.Xml.XmlDocument; $doc.Load($f.FullName) } catch { continue }
                foreach ($el in $doc.DocumentElement.ChildNodes) {
                    if ($el.NodeType -ne 'Element') { continue }
                    if ($el.Name -eq 'rep') {
                        $key = "$($el.SelectSingleNode('path').InnerText)"; $valNode = $el.SelectSingleNode('trans')
                        $isTodo = $valNode -and $valNode.InnerText.Trim() -eq $Placeholder
                    } else {
                        $key = $el.Name
                        $lis = @($el.ChildNodes | Where-Object { $_.NodeType -eq 'Element' -and $_.Name -eq 'li' })
                        if ($lis.Count -gt 0) { $isTodo = @($lis | Where-Object { $_.InnerText.Trim() -eq $Placeholder }).Count -gt 0 }
                        else { $isTodo = $el.InnerText.Trim() -eq $Placeholder }
                    }
                    if ($isTodo) { $todoAll++ }
                    $comments = Get-Comments $el
                    $isAtt = (-not $NoAttention) -and -not $isTodo -and @($comments | Where-Object { $_ -like 'ATTENTION*' }).Count -gt 0
                    if (-not ($isTodo -or $isAtt)) { continue }
                    if (Test-Kept $pid_ $rel $key) { $keptEntries++; if ($isTodo) { $todoAll-- }; continue }
                    $cat = Get-Category $section $defType $key
                    if (-not $cat) { continue }
                    $count[$cat]++
                    $en = @($comments | Where-Object { $_ -like 'EN:*' } | Select-Object -First 1)
                    $enText = if ($en.Count) { ($en[0].Substring(3).Trim() -replace '\s+', ' ') } else { '' }
                    if ($enText.Length -gt 300) { $enText = $enText.Substring(0, 300) + '…' }
                    $detail.Add([pscustomobject]@{
                        Famille = $famName; PackageId = $pid_; Mod = $m.name; Categorie = $cat
                        Etat = $(if ($isTodo) { 'TODO' } else { 'ATTENTION' })
                        Fichier = (Join-Path ($d.Substring($OutRoot.Length).TrimStart('\') -replace '\\Languages\\French$', '') $rel)
                        Cle = $key; Entrees = 1; Anglais = $enText
                    })
                }
            }
            $strings = Join-Path $d 'Strings'
            if (Test-Path $strings) {
                foreach ($f in Get-ChildItem $strings -Recurse -Filter *.txt) {
                    $n = @(Get-Content $f.FullName -Encoding UTF8 | Where-Object { $_ -match "^\s*$Placeholder\b" }).Count
                    if ($n -gt 0) {
                        $relS = $f.FullName.Substring($d.Length).TrimStart('\')
                        if (Test-Kept $pid_ $relS '') {
                            $keptLines += $n; $keptFiles++; continue
                        }
                        $count['Mots'] += $n; $todoAll += $n
                        $detail.Add([pscustomobject]@{
                            Famille = $famName; PackageId = $pid_; Mod = $m.name; Categorie = 'Mots'; Etat = 'TODO'
                            Fichier = (Join-Path ($d.Substring($OutRoot.Length).TrimStart('\') -replace '\\Languages\\French$', '') $f.FullName.Substring($d.Length).TrimStart('\'))
                            Cle = "$n lignes"; Entrees = $n; Anglais = ''
                        })
                    }
                }
            }
        }
        $fz = 0; foreach ($c in $frozen) { $fz += $count[$c] }
        $rows.Add([pscustomobject]@{
            Famille = $famName; PackageId = $pid_; Mod = $m.name
            Figees = $fz; Scenario = $count['Scenario']; Quete = $count['Quete']; Lettre = $count['Lettre']
            Noms = $count['Noms']; Mots = $count['Mots']; Journal = $count['Journal']; TodoTotal = $todoAll
        })
    }
}

$sorted = @($rows | Sort-Object @{ Expression = 'Figees'; Descending = $true }, @{ Expression = 'Journal'; Descending = $true },
    @{ Expression = 'TodoTotal'; Descending = $true })
$prio = @($sorted | Where-Object { $_.Figees -gt 0 -or $_.Journal -gt 0 })
New-Item -ItemType Directory -Force $work | Out-Null
$sorted | Export-Csv -Path $CsvPath -NoTypeInformation -Encoding UTF8 -Delimiter ';'
$detail | Sort-Object Famille, PackageId, Categorie, Fichier | Export-Csv -Path $DetailPath -NoTypeInformation -Encoding UTF8 -Delimiter ';'

# One line per (category, mod): a mod appears under every category where it has entries.
$labels = @{ Scenario = 'Scenarios'; Quete = 'Quetes'; Lettre = 'Lettres et messages'; Noms = 'Noms et textes generes';
    Mots = 'Fichiers de mots'; Journal = 'Journal (non fige)' }
$byCat = New-Object System.Collections.Generic.List[object]
foreach ($g in ($detail | Group-Object Categorie, PackageId)) {
    $first = $g.Group[0]
    $todo = ($g.Group | Where-Object { $_.Etat -eq 'TODO' } | Measure-Object Entrees -Sum).Sum
    $att = ($g.Group | Where-Object { $_.Etat -eq 'ATTENTION' } | Measure-Object Entrees -Sum).Sum
    $byCat.Add([pscustomobject]@{
        Ordre = [array]::IndexOf($categories, $first.Categorie); Categorie = $first.Categorie
        Famille = $first.Famille; PackageId = $first.PackageId; Mod = $first.Mod
        Entrees = [int]$todo + [int]$att; TODO = [int]$todo; ATTENTION = [int]$att
        Fichiers = (@($g.Group | ForEach-Object { Split-Path $_.Fichier -Leaf } | Sort-Object -Unique) -join ', ')
    })
}
$byCatSorted = @($byCat | Sort-Object Ordre, @{ Expression = 'Entrees'; Descending = $true }, PackageId)
$byCatSorted | Select-Object Categorie, Famille, PackageId, Mod, Entrees, TODO, ATTENTION, Fichiers |
    Export-Csv -Path $CategoryPath -NoTypeInformation -Encoding UTF8 -Delimiter ';'

if ($ParMod) {
    $shown = if ($Top -gt 0) { @($prio | Select-Object -First $Top) } else { $prio }
    $shown | Format-Table Famille, PackageId, Figees, Scenario, Quete, Lettre, Noms, Mots, Journal, TodoTotal -AutoSize
} else {
    foreach ($c in $categories) {
        $list = @($byCatSorted | Where-Object { $_.Categorie -eq $c })
        if ($list.Count -eq 0) { continue }
        $tot = ($list | Measure-Object Entrees -Sum).Sum
        Write-Host ''
        Write-Host ("== {0} : {1} mods, {2} entrees ==" -f $labels[$c], $list.Count, $tot)
        $shownCat = if ($Top -gt 0) { @($list | Select-Object -First $Top) } else { $list }
        $shownCat | Format-Table Famille, PackageId, Entrees, TODO, ATTENTION, @{ Label = 'Fichiers'; Expression = { if ($_.Fichiers.Length -gt 60) { $_.Fichiers.Substring(0, 57) + '...' } else { $_.Fichiers } } } -AutoSize | Out-Host
        if ($Top -gt 0 -and $list.Count -gt $Top) { Write-Host ("  ... et {0} autres mods (voir le CSV par categorie)" -f ($list.Count - $Top)) }
    }
}
$sum = @{}; foreach ($c in $categories) { $sum[$c] = [int]($prio | Measure-Object $c -Sum).Sum }
Write-Host ("Mods avec des textes figes a traduire : {0} (sur {1} lus) ; entrees figees : {2} (scenario {3}, quete {4}, lettre {5}, noms {6}, mots {7}) ; journal : {8}" -f `
    @($prio | Where-Object { $_.Figees -gt 0 }).Count, $rows.Count, [int]($prio | Measure-Object Figees -Sum).Sum,
    $sum['Scenario'], $sum['Quete'], $sum['Lettre'], $sum['Noms'], $sum['Mots'], $sum['Journal'])
if ($keptFiles -gt 0 -or $keptEntries -gt 0) { Write-Host ("Textes gardes en anglais a dessein, non comptes : {0} entrees XML, {1} fichiers de mots ({2} lignes) ({3} ; -WithKept pour les compter)" -f $keptEntries, $keptFiles, $keptLines, $KeptPath) }
if (-not $NoAttention) { Write-Host 'Comptes : entrees a TODO + traductions marquees ATTENTION (texte anglais modifie). -NoAttention : TODO seuls.' }
Write-Host "Par categorie : $CategoryPath"
Write-Host "Par mod       : $CsvPath"
Write-Host "Detail        : $DetailPath"
