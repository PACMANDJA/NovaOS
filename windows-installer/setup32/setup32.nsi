!include "MUI2.nsh"
Name "NovaOS Setup32"
OutFile "setup32.exe"
InstallDir "$PROGRAMFILES\NovaOSSetup"
RequestExecutionLevel admin

!insertmacro MUI_PAGE_WELCOME
Page custom InstallModePage InstallModePageLeave
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_LANGUAGE "English"

Var InstallMode

Function InstallModePage
  nsDialogs::Create 1018
  Pop $0
  ${If} $0 == error
    Abort
  ${EndIf}
  ${NSD_CreateLabel} 0 0 100% 24u "Choose installation type"
  Pop $1
  ${NSD_CreateRadioButton} 0 28u 100% 12u "Upgrade (keep personal files, remove Windows system files)"
  Pop $2
  ${NSD_SetState} $2 ${BST_CHECKED}
  ${NSD_CreateRadioButton} 0 44u 100% 12u "Fresh Install (erase all data and install NovaOS)"
  Pop $3
  nsDialogs::Show
FunctionEnd

Function InstallModePageLeave
  ${NSD_GetState} $2 $4
  ${If} $4 == ${BST_CHECKED}
    StrCpy $InstallMode "upgrade"
  ${Else}
    StrCpy $InstallMode "fresh"
  ${EndIf}
FunctionEnd

Section "Install"
  SetOutPath "$INSTDIR"
  File /r "..\..\out\NovaOS.iso"
  File ".\postinstall.ps1"
  File /r "..\assets\*.*"

  DetailPrint "Selected mode: $InstallMode"
  nsExec::ExecToLog 'powershell -ExecutionPolicy Bypass -File "$INSTDIR\postinstall.ps1" -Mode $InstallMode -IsoPath "$INSTDIR\NovaOS.iso"'
SectionEnd
