# Good News USA — newspaper agent-team installer for Claude Code
# ------------------------------------------------------------------
# ONE-COMMAND install (paste into PowerShell):
#   irm https://raw.githubusercontent.com/ELEVAREL/goodnews-studio/main/install.ps1 | iex
#
# Or, from a local copy of this folder:
#   powershell -ExecutionPolicy Bypass -File .\install.ps1
#
# Installs the 55 studio agents + operating docs + skills into ~/.claude, and wires
# the newspaper operating instructions into ~/.claude/CLAUDE.md.
# NO API keys, NO client data, NO key vault — just the helpers.

$ErrorActionPreference = 'Stop'
function Say($msg, $color = 'Cyan') { Write-Host $msg -ForegroundColor $color }

Say ""
Say "==================================================" 'DarkCyan'
Say "  Good News USA  ->  Claude Code agent installer"  'White'
Say "==================================================" 'DarkCyan'

# --- resolve ~/.claude ---
$home_     = if ($HOME) { $HOME } else { $env:USERPROFILE }
$claude    = Join-Path $home_ '.claude'
$agentsDst = Join-Path $claude 'agents'
$skillsDst = Join-Path $claude 'skills'
New-Item -ItemType Directory -Force -Path $claude, $agentsDst, $skillsDst | Out-Null
Say "Target: $claude" 'Gray'

# --- get the studio: from a local copy if run from one, else download from GitHub ---
$tmp = $null
if ($PSScriptRoot -and (Test-Path (Join-Path $PSScriptRoot 'agents')) -and (Test-Path (Join-Path $PSScriptRoot 'skills'))) {
  $root = $PSScriptRoot
  Say "Installing from local copy: $root" 'Cyan'
} else {
  $tmp = Join-Path ([System.IO.Path]::GetTempPath()) ("goodnews-studio-" + [guid]::NewGuid().ToString('N'))
  New-Item -ItemType Directory -Force -Path $tmp | Out-Null
  $zip = Join-Path $tmp 'studio.zip'
  $url = 'https://codeload.github.com/ELEVAREL/goodnews-studio/zip/refs/heads/main'
  Say "Downloading the newspaper team from GitHub..." 'Cyan'
  try { $ProgressPreference = 'SilentlyContinue' } catch {}
  Invoke-WebRequest -Uri $url -OutFile $zip
  Expand-Archive -Path $zip -DestinationPath $tmp -Force
  $root = Join-Path $tmp 'goodnews-studio-main'
}

# --- back up anything already there ---
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
foreach ($d in @($agentsDst, $skillsDst)) {
  if ((Get-ChildItem -Path $d -Force -ErrorAction SilentlyContinue | Measure-Object).Count -gt 0) {
    $bak = "$d.backup-$stamp"
    Copy-Item -Path $d -Destination $bak -Recurse -Force
    Say "Backed up existing $(Split-Path $d -Leaf) -> $bak" 'Yellow'
  }
}

# --- copy agents + skills ---
Say "Installing agents + operating docs..." 'Cyan'
Copy-Item -Path (Join-Path $root 'agents/*') -Destination $agentsDst -Recurse -Force
Say "Installing skills..." 'Cyan'
Copy-Item -Path (Join-Path $root 'skills/*') -Destination $skillsDst -Recurse -Force

# --- wire the newspaper operating instructions into CLAUDE.md (idempotent) ---
$claudeMd    = Join-Path $claude 'CLAUDE.md'
$snippetPath = Join-Path $root 'CLAUDE-SNIPPET.md'
$marker      = '# Good News USA'
$already = (Test-Path $claudeMd) -and (Select-String -Path $claudeMd -SimpleMatch $marker -Quiet)
if ($already) {
  Say "Newspaper instructions already in CLAUDE.md - left as-is." 'Yellow'
} else {
  $snippet = Get-Content $snippetPath -Raw
  Add-Content -Path $claudeMd -Value "`n$snippet"
  Say "Wrote newspaper operating instructions -> $claudeMd" 'Green'
}

# --- counts + cleanup ---
$agentCount = (Get-ChildItem -Path $agentsDst -Filter '*.md' -File | Measure-Object).Count
$skillCount = (Get-ChildItem -Path $skillsDst -Directory | Measure-Object).Count
if ($tmp) { Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue }

Say ""
Say "  Done!" 'Green'
Say "  $agentCount agent files + operating docs -> $agentsDst" 'Green'
Say "  $skillCount skills -> $skillsDst" 'Green'
Say ""
Say "Next steps:" 'White'
Say "  1. Restart Claude Code so it loads the new agents." 'Gray'
Say "  2. Just ask it in plain English, e.g.:" 'Gray'
Say "       'help me write this month's cover story'" 'Gray'
Say "       'make a quarter-page ad for a client'" 'Gray'
Say "       'draft this week's Facebook posts for the paper'" 'Gray'
Say ""
