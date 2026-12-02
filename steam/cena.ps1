$ErrorActionPreference = 'Stop'

$dane = Invoke-RestMethod -Uri 'https://store.steampowered.com/api/appdetails?appids=620&cc=pl' -UseBasicParsing -TimeoutSec 20

$cena = $dane.'620'.data.price_overview
if (-not $cena) {
    throw 'Brak ceny w odpowiedzi Steam.'
}

Write-Output "$($cena.final / 100) $($cena.currency)"
