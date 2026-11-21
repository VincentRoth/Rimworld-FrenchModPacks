<#
.SYNOPSIS
    Builds Officiel.csv: the official French translation of RimWorld (Core and DLCs), as English -> French pairs.

.DESCRIPTION
    Read-only for the game: the "French (Français).tar" archive of each Data\<DLC>\Languages folder is
    unpacked into a temporary folder (deleted afterwards).
      - DefInjected: the English text is the "EN:" comment the official files put above each entry;
      - Keyed: the English text comes from Data\<DLC>\Languages\English\Keyed (same key).
    Rule lists (<li>) are skipped; only texts up to -MaxLength characters are kept (names, labels, short UI
    texts), long descriptions are left out. Output: ';' separated, UTF-8 with BOM, sorted by English text.
    Column "variantes": number of different French texts for the same English text and field
    (> 1 = the official translation is not consistent, to check before reusing it).

.PARAMETER GamePath
    RimWorld folder (default: Steam install).

.PARAMETER MaxLength
    Longest English text kept (default 80).

.EXAMPLE
    .\New-Officiel.ps1
    Import-Csv .\Officiel.csv -Delimiter ';' | Where-Object anglais -eq 'vacsuit'
#>
[CmdletBinding()]
param(
    [string]$GamePath = 'C:\Program Files (x86)\Steam\steamapps\common\RimWorld',
    [int]$MaxLength = 80,
    [string]$OutFile
)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
if (-not $OutFile) { $OutFile = Join-Path $root 'Officiel.csv' }
$dlcs = 'Core', 'Royalty', 'Ideology', 'Biotech', 'Anomaly', 'Odyssey'
$tmp = Join-Path ([IO.Path]::GetTempPath()) ('RimOfficialFr_' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Force $tmp | Out-Null

function Get-EnglishKeyed([string]$dir) {
    $d = @{}
    foreach ($f in Get-ChildItem $dir -Recurse -Filter *.xml -ErrorAction SilentlyContinue) {
        try { $x = New-Object System.Xml.XmlDocument; $x.Load($f.FullName) } catch { continue }
        foreach ($n in $x.DocumentElement.ChildNodes) { if ($n.NodeType -eq 'Element') { $d[$n.Name] = $n.InnerText } }
    }
    $d
}

$rows = New-Object System.Collections.Generic.List[object]
try {
    foreach ($dlc in $dlcs) {
        $lang = Join-Path $GamePath "Data\$dlc\Languages"
        $tar = Get-ChildItem $lang -Filter 'French*.tar' -ErrorAction SilentlyContinue | Select-Object -First 1
        if (-not $tar) { Write-Warning "[$dlc] archive française introuvable"; continue }
        $dest = Join-Path $tmp $dlc
        New-Item -ItemType Directory -Force $dest | Out-Null
        & tar.exe -xf $tar.FullName -C $dest
        if ($LASTEXITCODE -ne 0) { Write-Warning "[$dlc] échec de l'extraction"; continue }
        $enKeyed = Get-EnglishKeyed (Join-Path $lang 'English\Keyed')
        $n0 = $rows.Count; $noEn = 0
        foreach ($f in Get-ChildItem $dest -Recurse -Filter *.xml) {
            $type = if ($f.FullName -match '\\DefInjected\\([^\\]+)\\') { $Matches[1] } elseif ($f.FullName -match '\\Keyed\\') { 'Keyed' } else { continue }
            try { $x = New-Object System.Xml.XmlDocument; $x.Load($f.FullName) } catch { Write-Warning "XML illisible : $($f.Name)"; continue }
            $en = $null
            foreach ($n in $x.DocumentElement.ChildNodes) {
                if ($n.NodeType -eq 'Comment') {
                    $c = $n.Value.Trim()
                    if ($c.StartsWith('EN:')) { $en = $c.Substring(3).Trim() }
                    continue
                }
                if ($n.NodeType -ne 'Element') { continue }
                $key = $n.Name
                $hasLi = @($n.ChildNodes | Where-Object { $_.NodeType -eq 'Element' }).Count -gt 0
                $english = if ($type -eq 'Keyed') { $enKeyed[$key] } else { $en }
                $en = $null
                if ($hasLi) { continue }
                $fr = $n.InnerText.Trim()
                if (-not $english) { $noEn++; continue }
                $english = $english.Trim()
                if (-not $fr -or $english.Length -gt $MaxLength -or $english.Contains('<li>')) { continue }
                $field = if ($type -eq 'Keyed') { '' } else { ($key -split '\.')[-1] }
                $rows.Add([pscustomobject]@{ anglais = $english; francais = $fr; champ = $field; type = $type; cle = $key; dlc = $dlc; variantes = 1 })
            }
        }
        Write-Host ("[{0}] {1} textes ({2} entrées sans anglais connu)" -f $dlc, ($rows.Count - $n0), $noEn)
    }
}
finally { Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue }

# same English and field translated differently
foreach ($g in $rows | Group-Object { $_.anglais.ToLowerInvariant() + '|' + $_.champ }) {
    $v = @($g.Group | ForEach-Object { $_.francais.ToLowerInvariant() } | Select-Object -Unique).Count
    foreach ($r in $g.Group) { $r.variantes = $v }
}
$rows | Sort-Object { $_.anglais.ToLowerInvariant() }, champ, dlc |
    Export-Csv -Path $OutFile -Delimiter ';' -NoTypeInformation -Encoding UTF8
$inc = @($rows | Where-Object variantes -gt 1 | ForEach-Object { $_.anglais.ToLowerInvariant() + '|' + $_.champ } | Select-Object -Unique).Count
Write-Host "Officiel.csv : $($rows.Count) textes, $inc textes anglais traduits de plusieurs façons (colonne variantes)."
