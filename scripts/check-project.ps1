[CmdletBinding()]
param(
    [string]$ConfigPath = (Join-Path $PSScriptRoot '..\config\skyos.toml')
)

$requiredPaths = @(
    $ConfigPath,
    (Join-Path $PSScriptRoot '..\README.md'),
    (Join-Path $PSScriptRoot '..\docs\ARCHITECTURE.md'),
    (Join-Path $PSScriptRoot '..\docs\ROADMAP.md')
)

$missing = $requiredPaths | Where-Object { -not (Test-Path -LiteralPath $_) }
if ($missing) {
    $missing | ForEach-Object { Write-Error "Missing required SkyOS file: $_" }
    exit 1
}

$config = Get-Content -LiteralPath $ConfigPath -Raw
foreach ($key in @('name = "SkyOS"', 'architecture = "x86_64"', 'boot_mode = "uefi"')) {
    if ($config -notmatch [regex]::Escape($key)) {
        Write-Error "SkyOS configuration is missing: $key"
        exit 1
    }
}

Write-Output 'SkyOS project structure and essential release settings look good.'
