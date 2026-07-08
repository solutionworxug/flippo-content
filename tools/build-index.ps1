# Baut catalog/v1/index.json aus allen Pack-Dateien unter catalog/v1/packs/.
# Manuell bei Content-Aenderungen ausfuehren (kein CI - YAGNI).
# PS5.1-kompatibel: Get-FileHash statt [SHA256]::HashData (nicht in .NET 4.8 verfuegbar).
param(
    [string]$CatalogRoot = "D:/Claude/flippo-content/catalog/v1"
)

$packsDir = Join-Path $CatalogRoot "packs"
$indexPath = Join-Path $CatalogRoot "index.json"

$packs = @()
foreach ($f in (Get-ChildItem -Path $packsDir -Filter *.json | Sort-Object Name)) {
    $sha = (Get-FileHash -Algorithm SHA256 -Path $f.FullName).Hash.ToLowerInvariant()

    $json = Get-Content -Raw -Encoding UTF8 $f.FullName | ConvertFrom-Json

    # packVersion aus dem Dateinamen-Suffix "-v{n}.json"; Fallback 1.
    $packVersion = 1
    if ($f.BaseName -match '-v(\d+)$') { $packVersion = [int]$Matches[1] }

    $packs += [ordered]@{
        id             = $json.id
        kind           = "themeset"
        title          = $json.title
        sourceLanguage = $json.sourceLanguage
        targetLanguage = $json.targetLanguage
        packVersion    = $packVersion
        entryCount     = @($json.entries).Count
        sizeBytes      = $f.Length
        sha256         = $sha
        url            = "packs/$($f.Name)"
        tags           = @()
    }
}

$index = [ordered]@{
    formatVersion  = 1
    catalogVersion = 1
    generatedAt    = (Get-Date).ToUniversalTime().ToString("yyyy-MM-ddTHH:mm:ssZ")
    packs          = $packs
}

# UTF-8 ohne BOM schreiben (GitHub Pages / Content-Type application/json).
$outJson = $index | ConvertTo-Json -Depth 6
[System.IO.File]::WriteAllText($indexPath, $outJson, (New-Object System.Text.UTF8Encoding($false)))
Write-Host "Index geschrieben: $indexPath ($($packs.Count) Packs)"
