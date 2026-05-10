@echo off
REM NovaOS DOS/FreeDOS setup launcher for MS-DOS or DOSBox
cls
echo ========================================
echo            NovaOS DOS Setup
echo ========================================
echo.
echo This tool prepares your machine for NovaOS install media.
echo It writes a temporary chainload boot entry and copies setup files.
echo.
choice /c YN /m "Continue"
if errorlevel 2 goto end

if not exist C:\NOVAOS mkdir C:\NOVAOS
xcopy /E /I /Y .\payload C:\NOVAOS\payload >nul
copy /Y .\boot\grub\grub.cfg C:\NOVAOS\grub.cfg >nul

echo timeout 8> C:\BOOT.INI.NOVAOS
echo title NovaOS Setup>> C:\BOOT.INI.NOVAOS
echo chainloader C:\NOVAOS\grub.cfg>> C:\BOOT.INI.NOVAOS

echo.
echo Files copied to C:\NOVAOS
echo Reboot and choose NovaOS from your boot manager.
:end
echo Done.
