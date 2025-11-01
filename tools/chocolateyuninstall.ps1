$binPath = "$env:ChocolateyInstall\bin"
$shortcut = Join-Path $binPath 'quickup.ps1'

if (Test-Path $shortcut) {
  Remove-Item $shortcut -Force
  Write-Host "Removed Quickup command shortcut."
}