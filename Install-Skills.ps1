param(
  [string[]]$Skill,
  [string]$Destination
)
$ErrorActionPreference = 'Stop'
if (-not $Destination) {
  if ($env:CODEX_HOME) { $Destination = Join-Path $env:CODEX_HOME 'skills' }
  else { $Destination = Join-Path ([Environment]::GetFolderPath('UserProfile')) '.codex\skills' }
}
$root = $PSScriptRoot
$manifest = Get-Content -LiteralPath (Join-Path $root 'manifest.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$selected = @($manifest.skills)
if ($Skill) {
  foreach ($wanted in $Skill) { if (-not ($selected | Where-Object { $_.folder -eq $wanted })) { throw "Unknown skill: $wanted" } }
  $selected = @($selected | Where-Object { $Skill -contains $_.folder })
}
# Verify every selected package before copying anything.
foreach ($item in $selected) {
  if ($item.folder -notmatch '^[a-z0-9][a-z0-9-]*$') { throw 'Invalid skill folder in manifest.' }
  $source = [IO.Path]::GetFullPath((Join-Path (Join-Path $root 'skills') $item.folder))
  $prefix = $source + [IO.Path]::DirectorySeparatorChar
  foreach ($file in $item.files) {
    $p = [IO.Path]::GetFullPath((Join-Path $source $file.path))
    if (-not $p.StartsWith($prefix, [StringComparison]::OrdinalIgnoreCase)) { throw 'Unsafe file path.' }
    if (-not (Test-Path -LiteralPath $p -PathType Leaf)) { throw "Missing file: $($item.folder)/$($file.path)" }
    if ((Get-FileHash -LiteralPath $p -Algorithm SHA256).Hash.ToLowerInvariant() -ne $file.sha256) {
      throw "Checksum mismatch: $($item.folder)/$($file.path). Download a fresh copy."
    }
  }
}
New-Item -ItemType Directory -Force -Path $Destination | Out-Null
$installed = 0
$skipped = 0
foreach ($item in $selected) {
  $target = Join-Path $Destination $item.folder
  if (Test-Path -LiteralPath $target) { Write-Output "SKIP (already exists): $($item.folder)"; $skipped++; continue }
  $source = Join-Path (Join-Path $root 'skills') $item.folder
  $stage = Join-Path $Destination ($item.folder + '.install-' + [guid]::NewGuid().ToString('N'))
  Copy-Item -LiteralPath $source -Destination $stage -Recurse
  Move-Item -LiteralPath $stage -Destination $target
  Write-Output "INSTALLED: $($item.folder)"
  $installed++
}
Write-Output "Finished. Installed: $installed; skipped: $skipped; destination: $Destination"
Write-Output 'Start a new Codex task. External plugins, services and dependencies must be configured separately.'

