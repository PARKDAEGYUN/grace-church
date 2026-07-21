$ErrorActionPreference = 'Stop'
$base = 'http://localhost:8080'
$jsonPath = Join-Path $PSScriptRoot 'intro-pages.json'
$pages = Get-Content $jsonPath -Raw -Encoding UTF8 | ConvertFrom-Json

$session = New-Object Microsoft.PowerShell.Commands.WebRequestSession
$loginBody = '{"username":"admin","password":"admin123"}'
Invoke-WebRequest -Uri "$base/api/auth/login" -Method POST -Body $loginBody -ContentType 'application/json; charset=utf-8' -WebSession $session | Out-Null

foreach ($prop in $pages.PSObject.Properties) {
  $slug = $prop.Name
  $page = $prop.Value
  $body = @{ title = $page.title; bodyHtml = $page.bodyHtml } | ConvertTo-Json -Compress -Depth 5
  $utf8 = New-Object System.Text.UTF8Encoding $false
  $bytes = $utf8.GetBytes($body)
  Invoke-WebRequest -Uri "$base/api/pages/$slug" -Method PUT -Body $bytes -ContentType 'application/json; charset=utf-8' -WebSession $session | Out-Null
  Write-Host "Updated $slug"
}

Write-Host 'Done'
