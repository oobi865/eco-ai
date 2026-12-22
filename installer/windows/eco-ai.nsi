; eco.ai Windows installer (NSIS)
; Build from repo root:  makensis /DVERSION=0.1.0 installer\windows\eco-ai.nsi
; Expects the Tauri-built app at src-tauri\target\release\eco-ai.exe
; Produces dist\eco.ai-<version>-setup.exe
; Inno Setup alternative: the same layout maps 1:1 to an .iss script
; ([Setup]/[Files]/[Icons]/[Run]) if the team prefers Inno later.

Unicode True
!include "MUI2.nsh"

!ifndef VERSION
  !define VERSION "0.1.0"
!endif

Name "eco.ai"
OutFile "..\..\dist\eco.ai-${VERSION}-setup.exe"
; Per-user install: no admin prompt, matches Tauri's currentUser NSIS mode.
InstallDir "$LOCALAPPDATA\Programs\eco.ai"
InstallDirRegKey HKCU "Software\eco.ai" "InstallDir"
RequestExecutionLevel user
SetCompressor /SOLID lzma

!define MUI_ABORTWARNING
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "English"

Section "eco.ai" SecMain
  SetOutPath "$INSTDIR"
  File "..\..\src-tauri\target\release\eco-ai.exe"
  ; WebView2 is preinstalled on current Windows 10/11; if eco.ai later needs
  ; the bootstrapper, download/embed MicrosoftEdgeWebview2Setup.exe here.

  WriteRegStr HKCU "Software\eco.ai" "InstallDir" "$INSTDIR"
  WriteUninstaller "$INSTDIR\uninstall.exe"

  CreateDirectory "$SMPROGRAMS\eco.ai"
  CreateShortcut "$SMPROGRAMS\eco.ai\eco.ai.lnk" "$INSTDIR\eco-ai.exe"
  CreateShortcut "$DESKTOP\eco.ai.lnk" "$INSTDIR\eco-ai.exe"

  ; Add/Remove Programs entry
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\eco.ai" "DisplayName" "eco.ai"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\eco.ai" "DisplayVersion" "${VERSION}"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\eco.ai" "Publisher" "Ahmed A Hakami"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\eco.ai" "UninstallString" "$INSTDIR\uninstall.exe"
SectionEnd

Section "Uninstall"
  Delete "$INSTDIR\eco-ai.exe"
  Delete "$INSTDIR\uninstall.exe"
  Delete "$SMPROGRAMS\eco.ai\eco.ai.lnk"
  RMDir "$SMPROGRAMS\eco.ai"
  Delete "$DESKTOP\eco.ai.lnk"
  DeleteRegKey HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\eco.ai"
  DeleteRegKey HKCU "Software\eco.ai"
  RMDir "$INSTDIR"
SectionEnd
