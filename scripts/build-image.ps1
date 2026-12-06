[CmdletBinding()]
param()

$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$linuxRoot = & wsl.exe wslpath -a $root
if ($LASTEXITCODE -ne 0) { throw 'Install WSL and Debian first.' }
& wsl.exe bash -lc "cd '$linuxRoot' && bash scripts/build-image.sh"
if ($LASTEXITCODE -ne 0) { throw 'SkyOS build failed.' }
