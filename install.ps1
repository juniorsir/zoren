# Zoren Windows PowerShell Installer (x64 & ARM64)
$ErrorActionPreference = "Stop"

$Repo = if ($env:ZOREN_REPO) { $env:ZOREN_REPO } else { "juniorsir/zoren" }
$Version = if ($env:ZOREN_VERSION) { $env:ZOREN_VERSION } else { "v4.7.5" }

$ArchRaw = $env:PROCESSOR_ARCHITECTURE
$TargetArch = switch -Regex ($ArchRaw) {
    "ARM64" { "arm64" }
    default { "x86_64" }
}

$ZorenHome = Join-Path $env:USERPROFILE ".zoren"
$BinDir = Join-Path $ZorenHome "bin"
New-Item -ItemType Directory -Force -Path $BinDir | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $ZorenHome "std") | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $ZorenHome "plugins") | Out-Null

$ArchiveName = "zoren-$Version-windows-$TargetArch.zip"
$Url = "https://github.com/$Repo/releases/download/$Version/$ArchiveName"
$TmpZip = Join-Path $env:TEMP $ArchiveName

Write-Host "Installing Zoren $Version for windows-$TargetArch..."
try {
    Invoke-WebRequest -Uri $Url -OutFile $TmpZip -UseBasicParsing
    Expand-Archive -Path $TmpZip -DestinationPath $ZorenHome -Force
    Remove-Item $TmpZip -Force
} catch {
    Write-Warning "Prebuilt archive unavailable at $Url."
    Write-Host "You can build locally on Windows with Cargo or target Windows from Linux/macOS via:"
    Write-Host "  zoren build app.zor --target windows-x64"
    exit 1
}

$UserPath = [Environment]::GetEnvironmentVariable("Path", "User")
if ($UserPath -notlike "*$BinDir*") {
    [Environment]::SetEnvironmentVariable("Path", "$UserPath;$BinDir", "User")
    Write-Host "Added $BinDir to User PATH. Restart terminal to run 'zoren'."
}
Write-Host "Zoren $Version installed to $BinDir\zoren.exe"
