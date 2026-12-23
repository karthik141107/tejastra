$ErrorActionPreference = 'Stop'
$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$BundledNode = 'C:\Users\karth\.gemini\antigravity\scratch\tools\nodejs'

if (-not (Get-Command npm -ErrorAction SilentlyContinue)) {
  if (Test-Path (Join-Path $BundledNode 'npm.cmd')) {
    $env:PATH = "$BundledNode;$env:PATH"
    Write-Host "Using bundled Node.js from $BundledNode" -ForegroundColor Cyan
  } else {
    throw "Node.js/npm not found. Install Node.js 20+ from https://nodejs.org/ and re-run."
  }
}

Write-Host "Starting LandPast API (http://localhost:8080) and Web (http://localhost:5173)..." -ForegroundColor Green

Start-Process powershell -ArgumentList @(
  '-NoExit',
  '-Command',
  "`$env:PATH = '$BundledNode;' + `$env:PATH; Set-Location '$RepoRoot'; npm run dev:api"
)

Start-Process powershell -ArgumentList @(
  '-NoExit',
  '-Command',
  "`$env:PATH = '$BundledNode;' + `$env:PATH; Set-Location '$RepoRoot'; npm run dev:web"
)

Start-Sleep -Seconds 3
Start-Process 'http://localhost:5173'
Write-Host "Opened http://localhost:5173 in your browser. Close the two PowerShell windows to stop." -ForegroundColor Yellow
