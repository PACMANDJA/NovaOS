# NovaOS Windows + DOS Installers

## DOS / DOSBox (`setup.exe`)
- File: `dos/SETUP.EXE.BAT`
- Runs in MS-DOS/FreeDOS/DOSBox as a compatibility launcher.
- Copies NovaOS payload into `C:\NOVAOS` and prepares a simple boot handoff file.

Build a DOS-compatible `setup.exe` wrapper using Bat To Exe Converter or a similar tool.

## Windows setup (`setup32.exe`)
- Source: `setup32/setup32.nsi`
- Build command:
  ```bash
  makensis windows-installer/setup32/setup32.nsi
  ```
- Supports Windows 7, 8, 8.1, 10, 11 (subject to admin rights and BCD availability).
- UI provides two install modes:
  - **Upgrade**: keep personal files, replace Windows system boot path.
  - **Fresh Install**: full wipe intent written for installer stage.

The installer stages `out/NovaOS.iso` and adds a reboot boot menu entry `NovaOS Installer`.
