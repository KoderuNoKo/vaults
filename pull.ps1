# pull.ps1 - pull the latest changes for the vaults repo (single branch).
#
# Usage: .\pull.ps1 [extra git pull options]

$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$Branch = if ($env:VAULT_BRANCH) { $env:VAULT_BRANCH } else { 'main' }
$Remote = if ($env:VAULT_REMOTE) { $env:VAULT_REMOTE } else { 'origin' }

Set-Location -LiteralPath $PSScriptRoot

$current = (& git symbolic-ref --short HEAD 2>$null)
if ($current -ne $Branch) {
    $shown = if ($current) { $current } else { 'detached HEAD' }
    Write-Error "On '$shown', but this vault uses only '$Branch'. Run: git switch $Branch"
}

& git pull @args $Remote $Branch
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }