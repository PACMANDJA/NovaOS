param(
  [ValidateSet('upgrade','fresh')][string]$Mode,
  [string]$IsoPath
)
$ErrorActionPreference = 'Stop'
Write-Host "Preparing NovaOS install mode: $Mode"

$staging = 'C:\NovaOS-Staging'
New-Item -ItemType Directory -Path $staging -Force | Out-Null
Copy-Item $IsoPath "$staging\NovaOS.iso" -Force

if ($Mode -eq 'upgrade') {
  Write-Host 'Upgrade mode selected: preserve user files partition where possible.'
  Set-Content -Path "$staging\install-mode.conf" -Value 'MODE=UPGRADE'
} else {
  Write-Host 'Fresh mode selected: full wipe requested.'
  Set-Content -Path "$staging\install-mode.conf" -Value 'MODE=FRESH'
}

bcdedit /copy {current} /d "NovaOS Installer" | Out-File "$staging\bcd-guid.txt"
$guid=(Get-Content "$staging\bcd-guid.txt" | Select-String -Pattern '{.*}').Matches.Value
if ($guid) {
  bcdedit /set $guid path \EFI\BOOT\BOOTX64.EFI
  bcdedit /set $guid device partition=C:
  bcdedit /displayorder $guid /addlast
}
Write-Host 'Setup staged. Reboot and choose NovaOS Installer from boot menu.'
