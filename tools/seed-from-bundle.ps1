# Kopiert alle gebuendelten Themesets (ausser manifest.json) als versionierte Pack-Dateien in den Katalog.
# ID kommt aus dem 'id'-Feld JEDER Datei (nicht aus dem Dateinamen), damit Pack-Dateiname == {id}-v1.json.
param(
    [string]$BundleRoot = "D:/Claude/Obsidian/FLIPPO-Desktop/src/Flippo.App/Assets/ThemeSets",
    [string]$PacksDir   = "D:/Claude/flippo-content/catalog/v1/packs"
)

New-Item -ItemType Directory -Force -Path $PacksDir | Out-Null

$files = Get-ChildItem -Path $BundleRoot -Recurse -Filter *.json |
         Where-Object { $_.Name -ne "manifest.json" }

$copied = 0
foreach ($f in $files) {
    $json = Get-Content -Raw -Encoding UTF8 $f.FullName | ConvertFrom-Json
    $id = $json.id
    if ([string]::IsNullOrWhiteSpace($id)) {
        Write-Warning "Keine 'id' in $($f.FullName) - uebersprungen."
        continue
    }
    $dest = Join-Path $PacksDir "$id-v1.json"
    Copy-Item -Path $f.FullName -Destination $dest -Force
    $copied++
}
Write-Host "Kopiert: $copied Pack-Dateien nach $PacksDir"
