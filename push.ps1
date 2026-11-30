# push.ps1 - stage, commit and push the vaults repo (single branch).
#
# Usage:
#   .\push.ps1 [-m "message"] [git-add options/pathspecs...]
#
# Examples:
#   .\push.ps1                       # git add -A
#   .\push.ps1 -m "update notes"     # custom commit message
#   .\push.ps1 notes/ fundamentals/  # stage only these paths
#   .\push.ps1 -u                    # only already-tracked files
#
# Everything except -m/--message is passed straight to `git add`.
# Staged files that are binary or larger than 1MB are unstaged and a
# warning is printed for each one.

$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$Branch  = if ($env:VAULT_BRANCH) { $env:VAULT_BRANCH } else { 'main' }
$Remote  = if ($env:VAULT_REMOTE) { $env:VAULT_REMOTE } else { 'origin' }
$MaxSize = 1MB

Set-Location -LiteralPath $PSScriptRoot

# Run git, fail the script on non-zero exit.
function Invoke-Git {
    & git @args
    if ($LASTEXITCODE -ne 0) { throw "git $($args -join ' ') failed (exit $LASTEXITCODE)" }
}

# --- parse args: pull out -m, forward the rest to git add -------------------
$msg = ''
$addArgs = New-Object System.Collections.Generic.List[string]
for ($i = 0; $i -lt $args.Count; $i++) {
    $a = [string]$args[$i]
    if ($a -in '-m', '-Message', '--message') {
        if ($i + 1 -ge $args.Count) { throw "$a needs a value" }
        $msg = [string]$args[++$i]
    }
    elseif ($a -like '--message=*') { $msg = $a.Substring(10) }
    else { $addArgs.Add($a) }
}
if ($addArgs.Count -eq 0) { $addArgs.Add('-A') }
if (-not $msg) { $msg = 'vault: update ' + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss') }

# --- repo / single-branch checks -------------------------------------------
& git rev-parse --is-inside-work-tree *> $null
if ($LASTEXITCODE -ne 0) {
    Write-Host "Not a git repository; initialising on branch '$Branch'."
    Invoke-Git init -b $Branch | Out-Null
}

$current = (& git symbolic-ref --short HEAD 2>$null)
if (-not $current) {
    Write-Error "Detached HEAD; run: git switch $Branch"
}
if ($current -ne $Branch) {
    Write-Error "On branch '$current', but this vault uses only '$Branch'. Run: git switch $Branch (or set `$env:VAULT_BRANCH)"
}

$others = @(& git for-each-ref --format='%(refname:short)' refs/heads | Where-Object { $_ -ne $Branch })
if ($others.Count -gt 0) {
    Write-Warning "Extra local branches exist (vault should have only '$Branch'): $($others -join ', ')"
}

& git remote get-url $Remote *> $null
if ($LASTEXITCODE -ne 0) {
    Write-Error "Remote '$Remote' is not configured. Run: git remote add $Remote <github-url>"
}

# --- stage ------------------------------------------------------------------
Invoke-Git add @addArgs

# --- unstage binary / oversized files, with warnings ------------------------
# numstat prints "-<TAB>-<TAB>path" for binary files.
$excluded = 0
$lines = @(& git -c core.quotepath=off diff --cached --numstat --no-renames --diff-filter=ACM)
foreach ($line in $lines) {
    if (-not $line) { continue }
    $parts = $line -split "`t", 3
    if ($parts.Count -lt 3) { continue }
    $added = $parts[0]
    $path  = $parts[2]

    $reason = ''
    if ($added -eq '-') {
        $reason = 'binary file'
    }
    else {
        $size = [int64](& git cat-file -s ":$path" 2>$null)
        if ($size -gt $MaxSize) {
            $reason = 'larger than 1MB ({0}MB)' -f [math]::Ceiling($size / 1MB)
        }
    }

    if ($reason) {
        Write-Warning "excluded '$path' - $reason"
        Invoke-Git reset -q -- $path
        $excluded++
    }
}

# --- commit -----------------------------------------------------------------
& git diff --cached --quiet
if ($LASTEXITCODE -eq 0) {
    Write-Host 'Nothing new to commit.'
}
else {
    Invoke-Git commit -q -m $msg
    Write-Host "Committed: $msg"
}

# --- push -------------------------------------------------------------------
Invoke-Git push -u $Remote $Branch

if ($excluded -gt 0) {
    Write-Warning "Done, with $excluded file(s) excluded (see warnings above)."
}