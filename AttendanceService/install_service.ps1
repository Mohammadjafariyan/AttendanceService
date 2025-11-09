# ========== Configuration ==========
$serviceName = "SystemEventService"
$nssmUrl = "https://nssm.cc/release/nssm-2.24.zip"
$nssmDir = "C:\Program Files\nssm"
$configDir = "C:\ProgramData\SystemEventService"
$configFile = "$configDir\config.json"
$exePath = "$PSScriptRoot\dist\system_event_service.exe"
# ===================================

Write-Host "`n=== Installing $serviceName ===`n"

# 1. Ask for national code
$nationalCode = Read-Host "Enter your national code"
if ([string]::IsNullOrWhiteSpace($nationalCode)) {
    Write-Host "National code is required. Aborting."
    exit 1
}

# 2. Save config
if (-not (Test-Path $configDir)) {
    New-Item -ItemType Directory -Force -Path $configDir | Out-Null
}
@{"nationalCode" = $nationalCode} | ConvertTo-Json | Set-Content -Path $configFile -Encoding UTF8
Write-Host "Saved national code to $configFile"

# 3. Ensure NSSM is installed
if (-not (Test-Path "$nssmDir\nssm.exe")) {
    Write-Host "Downloading NSSM..."
    $zipFile = "$env:TEMP\nssm.zip"
    Invoke-WebRequest -Uri $nssmUrl -OutFile $zipFile
    Expand-Archive -Path $zipFile -DestinationPath $env:TEMP\nssm -Force
    New-Item -ItemType Directory -Force -Path $nssmDir | Out-Null
    Copy-Item "$env:TEMP\nssm\nssm-2.24\win64\nssm.exe" $nssmDir -Force
}

# 4. Install the service
& "$nssmDir\nssm.exe" install $serviceName $exePath
& "$nssmDir\nssm.exe" set $serviceName AppStopMethodSkip 0
& "$nssmDir\nssm.exe" set $serviceName AppStopParameters "shutdown"

# 5. Start the service
& "$nssmDir\nssm.exe" start $serviceName

Write-Host "`n✅ $serviceName installed and running."
Write-Host "A log will be written to C:\ProgramData\SystemEventService\service.log`n"
