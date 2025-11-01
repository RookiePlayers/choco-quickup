$ErrorActionPreference = 'Stop'

$installDir = "$env:ChocolateyInstall\lib\quickup"
$target = Join-Path $installDir 'setup_workspace.ps1'
$url = 'https://raw.githubusercontent.com/RookiePlayers/Quickup/main/setup_workspace.ps1'

Write-Host "Downloading Quickup setup script..."
Invoke-WebRequest $url -OutFile $target -UseBasicParsing

Write-Host "Adding Quickup to PATH..."
$binPath = "$env:ChocolateyInstall\bin"
$shortcut = Join-Path $binPath 'quickup.ps1'

# Create a wrapper script
"powershell -NoProfile -ExecutionPolicy Bypass -File `"$target`" @args" | Out-File -FilePath $shortcut -Encoding ascii

Write-Host "✅ Quickup installed. Use 'quickup' to launch."