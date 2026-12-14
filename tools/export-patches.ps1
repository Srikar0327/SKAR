# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

<#
  Refreshes SKAR's patches from a working copy of the source.

  -Source is the Firefox source folder that contains "mach" and, inside it,
  the Thunderbird "comm" folder. Only the product folders listed below are
  exported, so notes, test scripts and other loose files in the working copy
  never end up in the patches.

  Usage:  .\tools\export-patches.ps1 -Source "D:\path\to\source"
#>
param(
  [Parameter(Mandatory = $true)][string]$Source
)

$ErrorActionPreference = "Stop"
$Repo = Split-Path -Parent $PSScriptRoot
$Patches = Join-Path $Repo "patches"
$Comm = Join-Path $Source "comm"
New-Item -ItemType Directory -Force -Path $Patches | Out-Null

if (-not (Test-Path (Join-Path $Source "mach"))) { throw "No 'mach' in $Source - is this the source folder?" }
if (-not (Test-Path (Join-Path $Comm "mail"))) { throw "No 'comm\mail' in $Source." }

function Export-Patch {
  param([string]$Dir, [string]$Out, [string[]]$Folders)

  # New files SKAR added inside the product folders (not yet known to git).
  $new = @(git -C $Dir ls-files --others --exclude-standard -- $Folders)
  if ($LASTEXITCODE -ne 0) { throw "git ls-files failed in $Dir" }
  if ($new.Count -gt 0) {
    git -C $Dir add --intent-to-add -- $new
    if ($LASTEXITCODE -ne 0) { throw "git add failed in $Dir" }
  }
  try {
    git -C $Dir diff HEAD --binary --output="$Out" -- $Folders
    if ($LASTEXITCODE -ne 0) { throw "git diff failed in $Dir" }
  }
  finally {
    # Put git's index back exactly as it was.
    if ($new.Count -gt 0) { git -C $Dir reset -q -- $new }
  }
  $size = [math]::Round((Get-Item $Out).Length / 1KB)
  Write-Host ("  {0}: {1} new files, {2} KB" -f (Split-Path -Leaf $Out), $new.Count, $size)
}

Write-Host "Exporting SKAR patches..."
Export-Patch -Dir $Comm -Out (Join-Path $Patches "thunderbird.patch") `
  -Folders @("mail", "mailnews", "calendar", "chat")
Export-Patch -Dir $Source -Out (Join-Path $Patches "firefox.patch") `
  -Folders @("browser", "toolkit", "widget", "dom", "netwerk", "layout", "gfx", "xpcom", "modules")

$fx = (git -C $Source rev-parse HEAD).Trim()
$tb = (git -C $Comm rev-parse HEAD).Trim()
$upstream = @(
  "# The source versions SKAR's patches apply to.",
  "firefox     https://github.com/mozilla-firefox/firefox            $fx",
  "thunderbird https://github.com/thunderbird/thunderbird-desktop  $tb"
)
Set-Content -Path (Join-Path $Patches "UPSTREAM.txt") -Value $upstream -Encoding ascii

Write-Host "Done. Patches are in $Patches"
