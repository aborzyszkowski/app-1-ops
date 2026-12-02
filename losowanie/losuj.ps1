$ErrorActionPreference = 'Stop'
Get-Content -LiteralPath (Join-Path $PSScriptRoot 'gry.txt') | Get-Random
