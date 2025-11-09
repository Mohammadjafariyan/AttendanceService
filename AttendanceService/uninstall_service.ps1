$nssmDir = "C:\Program Files\nssm"
$serviceName = "SystemEventService"

if (Test-Path "$nssmDir\nssm.exe") {
    & "$nssmDir\nssm.exe" stop $serviceName
    & "$nssmDir\nssm.exe" remove $serviceName confirm
    Write-Host "$serviceName removed."
} else {
    Write-Host "NSSM not found."
}
