[CmdletBinding()]
param(
  [switch]$OpenProposal
)

$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $Root

function Write-Section {
  param([string]$Message)
  Write-Host ""
  Write-Host "== $Message ==" -ForegroundColor Cyan
}

function Write-Ok {
  param([string]$Message)
  Write-Host "[ok] $Message" -ForegroundColor Green
}

function Write-Warn {
  param([string]$Message)
  Write-Host "[warn] $Message" -ForegroundColor Yellow
}

Write-Section "ProposalMaker setup"
Write-Host "Repo root: $Root"

Write-Section "Required files"
$requiredFiles = @(
  "proposal_template.html",
  "BBT_Proposal_ITB_TMS_202605.html",
  "BBT_Proposal_ITB_TMS_202605_P1.html",
  "BBT_Proposal_ITB_TMS_202605_P2.html",
  "bbt_logo_transparent.png",
  "CLAUDE.md",
  "bbt-business-developer.md",
  "bbt-proposal-designer.md"
)

$missing = @()
foreach ($file in $requiredFiles) {
  if (Test-Path -LiteralPath $file) {
    Write-Ok $file
  } else {
    $missing += $file
    Write-Warn "$file is missing"
  }
}

if ($missing.Count -gt 0) {
  throw "Setup stopped because required files are missing: $($missing -join ', ')"
}

Write-Section "Workspace folders"
$folders = @("exports", "work")
foreach ($folder in $folders) {
  if (!(Test-Path -LiteralPath $folder)) {
    New-Item -ItemType Directory -Path $folder | Out-Null
    Write-Ok "created $folder"
  } else {
    Write-Ok "$folder already exists"
  }
}

Write-Section "Git"
if (Get-Command git -ErrorAction SilentlyContinue) {
  $branch = git branch --show-current 2>$null
  $remote = git remote get-url origin 2>$null
  if ($branch) { Write-Ok "branch: $branch" } else { Write-Warn "not inside a Git branch" }
  if ($remote) { Write-Ok "origin: $remote" } else { Write-Warn "no origin remote configured" }
  $status = git status --short 2>$null
  if ($status) {
    Write-Warn "working tree has local changes"
    $status
  } else {
    Write-Ok "working tree clean"
  }
} else {
  Write-Warn "Git is not installed or not on PATH"
}

Write-Section "Browser/PDF support"
$chromeSearchPaths = @()
if ($env:ProgramFiles) {
  $chromeSearchPaths += (Join-Path $env:ProgramFiles "Google\Chrome\Application\chrome.exe")
}
if (${env:ProgramFiles(x86)}) {
  $chromeSearchPaths += (Join-Path ${env:ProgramFiles(x86)} "Google\Chrome\Application\chrome.exe")
}
if ($env:LocalAppData) {
  $chromeSearchPaths += (Join-Path $env:LocalAppData "Google\Chrome\Application\chrome.exe")
}

$chromeCandidates = @($chromeSearchPaths | Where-Object { Test-Path -LiteralPath $_ })

if ($chromeCandidates.Count -gt 0) {
  $chromeExe = $chromeCandidates[0]
  Write-Ok "Chrome found: $chromeExe"
  Write-Host "PDF render example:"
  Write-Host "  & `"$chromeExe`" --headless=new --disable-gpu --no-pdf-header-footer --print-to-pdf=`"$Root\exports\proposal.pdf`" `"$Root\BBT_Proposal_ITB_TMS_202605.html`""
} else {
  Write-Warn "Chrome was not found. Install Chrome if you need headless PDF export."
}

Write-Section "Optional tools"
if (Get-Command graphify -ErrorAction SilentlyContinue) {
  Write-Ok "graphify available"
} elseif (Get-Command npx -ErrorAction SilentlyContinue) {
  Write-Warn "graphify not found globally, but npx is available"
  Write-Host "Use npx graphify if you need to refresh graphify-out."
} else {
  Write-Warn "graphify/npx not found. This does not block proposal editing."
}

Write-Section "Ready"
Write-Ok "Environment check complete."
Write-Host "Open BBT_Proposal_ITB_TMS_202605.html in a browser, or edit proposal_template.html for future proposals."

if ($OpenProposal) {
  Invoke-Item (Join-Path $Root "BBT_Proposal_ITB_TMS_202605.html")
}
