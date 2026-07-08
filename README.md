# flippo-content

Statischer Content-Katalog für **FLIPPO Desktop** (C2). Kein Server-Code — GitHub Pages liefert
`catalog/v1/index.json` + versionierte, immutable Pack-Dateien (`catalog/v1/packs/{id}-v{n}.json`)
im Themeset-Format. Der Index wird manuell mit `tools/build-index.ps1` neu gebaut.

- Basis-URL: https://solutionworxug.github.io/flippo-content/
- Index: https://solutionworxug.github.io/flippo-content/catalog/v1/index.json

## Neuen Content einspielen
1. Pack-JSON (Themeset-Format) nach `catalog/v1/packs/{id}-v{n}.json` legen (versioniert, nie überschreiben).
2. `powershell -File tools/build-index.ps1` ausführen.
3. `index.json` + neue Packs committen und pushen.
