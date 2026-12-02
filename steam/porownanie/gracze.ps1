param([int]$AppId)
$ErrorActionPreference = 'Stop'
$dane = Invoke-RestMethod -Uri "https://api.steampowered.com/ISteamUserStats/GetNumberOfCurrentPlayers/v1/?appid=$AppId" -UseBasicParsing -TimeoutSec 20
Write-Output "AppID: $AppId | Gracze online: $($dane.response.player_count)"
