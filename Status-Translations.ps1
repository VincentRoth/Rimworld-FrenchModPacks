<#
.SYNOPSIS
    Etat d'avancement des traductions par famille (et par mod avec -Detail).

.DESCRIPTION
    Lit Families.json et TranslationExtractTool\out\<packageId>\Languages\French (lecture seule) :
    pour chaque mod, compte les entrees (DefInjected + Keyed), celles deja traduites (valeur differente du
    placeholder TODO, liste complete) et celles restant a traduire. Aucune ecriture, sauf -Csv.
    Les entrees laissees en anglais a dessein (Inventaire\Textes_gardes.csv) ne sont pas comptees, sauf les lignes
    dont le fichier est « * » seul (mod entier garde : ses entrees restent comptees).

.PARAMETER WithKept
    Compte aussi les entrees de Inventaire\Textes_gardes.csv.

.PARAMETER Detail
    Affiche aussi une ligne par mod.

.PARAMETER Only
    Familles a afficher (liste, prefixe FrenchPack_ facultatif), ex. -Only CeleTech,Other.

.PARAMETER Csv
    Ecrit le detail par mod dans ce fichier CSV.

.EXAMPLE
    .\Status-Translations.ps1
    .\Status-Translations.ps1 -Detail -Only CeleTech
#>
[CmdletBinding()]
param(
    [string]$OutRoot,
    [string]$Placeholder = 'TODO',
    [string[]]$Only,
    [switch]$Detail,
    [string]$Csv,
    [switch]$WithKept
)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
if (-not $OutRoot) { $OutRoot = Join-Path (Split-Path $root -Parent) 'TranslationExtractTool\out' }
$families = Get-Content (Join-Path $root 'Families.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$onlyList = @($Only | ForEach-Object { $_ -split '[,;]' } | ForEach-Object { $_.Trim() } | Where-Object { $_ } |
    ForEach-Object { if ($_ -like 'FrenchPack_*') { $_ } else { "FrenchPack_$_" } })

# An entry left empty is translated when the English text is empty too (EN: comment above it).
function Test-EmptyEnglish($el) {
    $n = $el.PreviousSibling
    while ($n -and $n.NodeType -ne 'Element') {
        if ($n.NodeType -eq 'Comment' -and $n.Value.Trim().StartsWith('EN:')) { return $n.Value.Trim().Substring(3).Trim() -eq '' }
        $n = $n.PreviousSibling
    }
    return $false
}
# Texts kept in English on purpose (Inventaire\Textes_gardes.csv : packageId;fichier;cle;...) are not counted, except a line
# whose fichier is a bare "*" (whole mod kept): that mod still shows its untranslated entries.
$keptPath = Join-Path $root 'Inventaire\Textes_gardes.csv'
$kept = @()
if (-not $WithKept -and (Test-Path $keptPath)) {
    $kept = @(Import-Csv $keptPath -Delimiter ';' -Encoding UTF8 | Where-Object { $_.packageId -and "$($_.fichier)".Trim() -ne '*' } |
        ForEach-Object { [pscustomobject]@{ packageId = $_.packageId.Trim().ToLowerInvariant(); fichier = "$($_.fichier)".Trim()
            cle = $(if ("$($_.cle)".Trim()) { "$($_.cle)".Trim() } else { '*' }) } })
}
$script:keptCount = 0
function Test-Kept([string]$packageId, [string]$relFr, [string]$key) {
    $p = $packageId.ToLowerInvariant()
    foreach ($k in $kept) { if ($k.packageId -eq $p -and $relFr -like $k.fichier -and $key -like $k.cle) { return $true } }
    return $false
}

function Count-Mod([string]$packageId) {
    $dir = Join-Path $OutRoot "$packageId\Languages\French"
    $total = 0; $done = 0
    $modKept = @($kept | Where-Object { $_.packageId -eq $packageId.ToLowerInvariant() }).Count -gt 0
    if (-not (Test-Path $dir)) { return [pscustomobject]@{ Total = 0; Done = 0; Missing = $true } }
    # conditional variants of the mod (out\<id>\Variantes\<X>\Languages\French) count with it
    $dirs = @($dir) + @(Get-ChildItem (Join-Path $OutRoot "$packageId\Variantes") -Directory -ErrorAction SilentlyContinue |
        ForEach-Object { Join-Path $_.FullName 'Languages\French' } | Where-Object { Test-Path $_ })
    foreach ($d in $dirs) { foreach ($f in Get-ChildItem $d -Recurse -Filter *.xml) {
        try { $doc = New-Object System.Xml.XmlDocument; $doc.Load($f.FullName) } catch { continue }
        $rel = $f.FullName.Substring($d.Length).TrimStart('\')
        foreach ($el in $doc.DocumentElement.ChildNodes) {
            if ($el.NodeType -ne 'Element') { continue }
            if ($modKept) {
                $key = if ($el.Name -eq 'rep' -and $el.SelectSingleNode('path')) { $el.SelectSingleNode('path').InnerText } else { $el.Name }
                if (Test-Kept $packageId $rel $key) { $script:keptCount++; continue }
            }
            $total++
            if ($el.Name -eq 'rep' -and $el.SelectSingleNode('trans')) {   # key that is not a valid XML name (extractor, LangXml)
                $v = $el.SelectSingleNode('trans').InnerText.Trim()
                if (-not (($v -eq $Placeholder) -or ($v -eq '' -and -not (Test-EmptyEnglish $el)))) { $done++ }
                continue
            }
            $lis = @($el.ChildNodes | Where-Object { $_.NodeType -eq 'Element' -and $_.Name -eq 'li' })
            if ($lis.Count -gt 0) { $todo = @($lis | Where-Object { $_.InnerText.Trim() -eq $Placeholder }).Count -gt 0 }
            else { $todo = ($el.InnerText.Trim() -eq $Placeholder) -or ($el.InnerText.Trim() -eq '' -and -not (Test-EmptyEnglish $el)) }
            if (-not $todo) { $done++ }
        }
    } }
    [pscustomobject]@{ Total = $total; Done = $done; Missing = $false }
}

function Pct($d, $t) { if ($t -eq 0) { '-' } else { '{0,5:N1} %' -f (100.0 * $d / $t) } }

$rows = @(); $famRows = @()
foreach ($fam in $families) {
    if ($onlyList.Count -gt 0 -and $onlyList -notcontains $fam.folder) { continue }
    $ft = 0; $fd = 0; $mt = 0; $mdone = 0
    foreach ($m in $fam.mods) {
        $c = Count-Mod $m.packageId
        $ft += $c.Total; $fd += $c.Done; $mt++
        if ($c.Total -gt 0 -and $c.Done -eq $c.Total) { $mdone++ }
        $rows += [pscustomobject]@{
            Famille = $fam.folder -replace '^FrenchPack_', ''; Mod = $m.name; PackageId = $m.packageId
            Total = $c.Total; Traduites = $c.Done; Restantes = $c.Total - $c.Done
            Avancement = (Pct $c.Done $c.Total); Extraction = $(if ($c.Missing) { 'ABSENTE' } else { '' })
        }
    }
    $famRows += [pscustomobject]@{
        Famille = $fam.folder -replace '^FrenchPack_', ''; Mods = $mt; 'Mods finis' = $mdone
        Total = $ft; Traduites = $fd; Restantes = $ft - $fd; Avancement = (Pct $fd $ft)
    }
}

$famRows | Format-Table -AutoSize
$tt = ($famRows | Measure-Object Total -Sum).Sum; $td = ($famRows | Measure-Object Traduites -Sum).Sum
Write-Host ("Total : {0} entrees, {1} traduites, {2} restantes ({3})" -f $tt, $td, ($tt - $td), (Pct $td $tt))
if ($script:keptCount -gt 0) { Write-Host ("Entrees gardees en anglais a dessein, non comptees : {0} (Inventaire\Textes_gardes.csv ; -WithKept pour les compter)" -f $script:keptCount) }
if ($Detail) { $rows | Sort-Object Famille, @{ Expression = 'Restantes'; Descending = $true } | Format-Table Famille, Mod, Total, Traduites, Restantes, Avancement, Extraction -AutoSize }
if ($Csv) { $rows | Export-Csv -Path $Csv -NoTypeInformation -Encoding UTF8; Write-Host "CSV : $Csv" }
