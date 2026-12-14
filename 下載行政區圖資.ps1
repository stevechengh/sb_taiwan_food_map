$ErrorActionPreference = 'Stop'
$url = 'https://geo.maderaojen.me/datasets/tw-counties/releases/v1/2026-08-07.1/data.geojson'
$expected = '25a1ef2fcd0c09f5dabe070fbd64490e0084cba8795c2724a9be335e2d6a183e'
$tmp = Join-Path $PSScriptRoot 'counties.geojson.tmp'
try {
    Invoke-WebRequest -Uri $url -OutFile $tmp -UseBasicParsing
    if ((Get-FileHash $tmp -Algorithm SHA256).Hash.ToLowerInvariant() -ne $expected) { throw 'GeoJSON SHA256 mismatch; file not installed.' }
    Move-Item -LiteralPath $tmp -Destination (Join-Path $PSScriptRoot 'counties.geojson') -Force
    Write-Host 'OK: counties.geojson. Upload it with index.html to GitHub Pages.'
} finally { if (Test-Path $tmp) { Remove-Item -LiteralPath $tmp -Force } }
