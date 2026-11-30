<#
.SYNOPSIS
  Installs the Claude Power Pack plugins into Claude Code.

.EXAMPLE
  .\install.ps1                         # everything except "backend"
  .\install.ps1 -Only design,security   # just those categories
  .\install.ps1 -Skip taskmaster        # everything but one plugin
  .\install.ps1 -Repo someone/claude-power-pack   # use the GitHub copy instead of this folder
  .\install.ps1 -DryRun                 # print the commands, change nothing
#>
[CmdletBinding()]
param(
  [string]$Repo = $PSScriptRoot,
  [string[]]$Only = @(),
  [string[]]$Skip = @(),
  [switch]$IncludeBackend,
  [switch]$DryRun,
  [switch]$Yes
)
$ErrorActionPreference = 'Stop'
$Marketplace = 'claude-power-pack'
$NamePattern = '^[a-z0-9][a-z0-9-]{0,63}$'
$Categories = @('workflow', 'design', 'security', 'research', 'writing', 'backend')

# Repo must be an existing local folder or a plain GitHub owner/name.
if (-not (Test-Path -LiteralPath $Repo -PathType Container) -and $Repo -notmatch '^[A-Za-z0-9][A-Za-z0-9_.-]*/[A-Za-z0-9][A-Za-z0-9_.-]*$') {
  Write-Error "-Repo must be a local folder or a GitHub 'owner/name'. Got: $Repo"
}
foreach ($c in $Only) { if ($Categories -notcontains $c) { Write-Error "Unknown category '$c'. Use: $($Categories -join ', ')" } }

$plugins = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'plugins.txt') |
  Where-Object { $_ -and -not $_.StartsWith('#') } |
  ForEach-Object {
    $name, $cat = $_.Trim() -split '\s+'
    if ($name -notmatch $NamePattern -or $Categories -notcontains $cat) { Write-Error "Bad line in plugins.txt: $_" }
    [pscustomobject]@{ Name = $name; Category = $cat }
  }

$selected = $plugins | Where-Object {
  ($Only.Count -eq 0 -or $Only -contains $_.Category) -and
  ($Skip -notcontains $_.Name) -and
  ($_.Category -ne 'backend' -or $IncludeBackend -or $Only -contains 'backend')
}
if (-not $selected) { Write-Error 'Nothing selected.' }

Write-Host "Claude Power Pack will install $(@($selected).Count) plugins from their original GitHub repos (pinned commits):" -ForegroundColor Cyan
$selected | ForEach-Object { Write-Host ("  {0,-24} {1}" -f $_.Name, $_.Category) }
Write-Host "Plugins can run code on your machine (hooks, MCP servers). Review SECURITY.md first." -ForegroundColor Yellow

if ($DryRun) {
  Write-Host "`n[dry run] claude plugin marketplace add $Repo"
  $selected | ForEach-Object { Write-Host "[dry run] claude plugin install $($_.Name)@$Marketplace" }
  exit 0
}

if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
  Write-Error "The 'claude' CLI was not found on PATH. Install Claude Code first: https://code.claude.com"
}
if (-not $Yes) {
  $answer = Read-Host 'Continue? [y/N]'
  if ($answer -notmatch '^(y|yes)$') { Write-Host 'Cancelled.'; exit 1 }
}

& claude plugin marketplace add $Repo
if ($LASTEXITCODE -ne 0) { Write-Error "Could not add the marketplace from $Repo." }

$failed = @()
foreach ($p in $selected) {
  Write-Host "-> $($p.Name)" -ForegroundColor Cyan
  & claude plugin install "$($p.Name)@$Marketplace"
  if ($LASTEXITCODE -ne 0) { $failed += $p.Name }
}

$ok = @($selected).Count - $failed.Count
Write-Host "`nInstalled $ok of $(@($selected).Count). Restart Claude Code to load them." -ForegroundColor Green
if ($failed.Count) { Write-Host "Failed: $($failed -join ', ')" -ForegroundColor Red; exit 1 }
