$ErrorActionPreference = 'Stop'
$plik = 'odprawa.txt'

& ./steam/gracze.ps1 | Set-Content -LiteralPath $plik -Encoding UTF8
& ./steam/nowosci.ps1 | Add-Content -LiteralPath $plik -Encoding UTF8
& ./steam/opinie.ps1 | Add-Content -LiteralPath $plik -Encoding UTF8
