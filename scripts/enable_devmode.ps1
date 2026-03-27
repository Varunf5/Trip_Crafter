$path = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\AppModelUnlock'
if (-not (Test-Path $path)) {
    New-Item -Path $path -Force | Out-Null
}
New-ItemProperty -Path $path -Name 'AllowDevelopmentWithoutDevLicense' -PropertyType DWord -Value 1 -Force
Write-Output 'Developer Mode enabled (registry key written)'
