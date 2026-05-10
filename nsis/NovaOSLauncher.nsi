OutFile "setup.exe"
InstallDir "$PROGRAMFILES\NovaOSLauncher"
Page directory
Page instfiles
Section
  SetOutPath "$INSTDIR"
  File /r "..\README.md"
  CreateShortCut "$DESKTOP\NovaOS Docs.lnk" "$WINDIR\notepad.exe" "$INSTDIR\README.md"
SectionEnd
