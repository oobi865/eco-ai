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
; Park theme (same park as the macOS DMG background): welcome/finish side
; image + header strip, cropped from installer/macos/background.png artwork.
; Bitmaps sit next to this .nsi file; NSIS MUI sizes: 164x314 and 150x57.
!define MUI_WELCOMEFINISHPAGE_BITMAP "welcome.bmp"
!define MUI_UNWELCOMEFINISHPAGE_BITMAP "welcome.bmp"
!define MUI_HEADERIMAGE
!define MUI_HEADERIMAGE_BITMAP "header.bmp"
!define MUI_HEADERIMAGE_UNBITMAP "header.bmp"
!define MUI_WELCOMEPAGE_TITLE "Welcome to eco.ai"
!define MUI_WELCOMEPAGE_TEXT "Smarter AI. Less energy. One ecosystem.$\r$\n$\r$\nThis wizard will plant eco.ai on your computer - in the park, not in a boring grey box.$\r$\n$\r$\nClick Next to continue."
!define MUI_FINISHPAGE_TITLE "eco.ai is planted!"
!define MUI_FINISHPAGE_TEXT "eco.ai has been installed. Leafy is home. Click Finish to close this wizard."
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
