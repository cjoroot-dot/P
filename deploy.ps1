# Publish D:\DS\P to cjoroot-dot/P (GitHub Pages)
# Usage: .\deploy.ps1 -Message "what changed"
param(
  [string]$Message = "update site"
)

$ErrorActionPreference = 'Stop'
$gitDir = Join-Path $env:LOCALAPPDATA 'Programs\_devtools\git\cmd'
$ghDir  = Join-Path $env:LOCALAPPDATA 'Programs\_devtools\gh'
$env:Path = "$gitDir;$ghDir;$env:Path"
$env:GIT_TERMINAL_PROMPT = '0'

Set-Location $PSScriptRoot

git add -A
$staged = git diff --cached --name-only
if (-not $staged) {
  Write-Output 'nothing to commit'
  exit 0
}

git -c user.name='cjoroot-dot' -c user.email='cjoroot-dot@users.noreply.github.com' commit -m $Message | Out-Host
git push origin HEAD:main | Out-Host

$sha = git rev-parse --short HEAD
Write-Output "pushed $sha -> https://cjoroot-dot.github.io/P/"
