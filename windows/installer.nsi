; SPDX-License-Identifier: AGPL-3.0-or-later
Unicode true
!include "MUI2.nsh"
Name "Daily Diary"
OutFile "${OUT}"
InstallDir "$LOCALAPPDATA\Programs\Daily Diary"
RequestExecutionLevel user
SetCompressor /SOLID lzma
!define UKEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\DailyDiary"
!define MUI_ICON "${SRC}/resources/app/icon.ico"
!insertmacro MUI_PAGE_LICENSE "${SRC}/LICENSE-DAILY-DIARY.txt"
!insertmacro MUI_PAGE_INSTFILES
!define MUI_FINISHPAGE_RUN "$INSTDIR\DailyDiary.exe"
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "English"
Section
  SetOutPath "$INSTDIR"
  File /r "${SRC}/*"
  WriteUninstaller "$INSTDIR\Uninstall.exe"
  CreateShortcut "$SMPROGRAMS\Daily Diary.lnk" "$INSTDIR\DailyDiary.exe" "" "$INSTDIR\resources\app\icon.ico"
  CreateShortcut "$DESKTOP\Daily Diary.lnk" "$INSTDIR\DailyDiary.exe" "" "$INSTDIR\resources\app\icon.ico"
  WriteRegStr HKCU "${UKEY}" "DisplayName" "Daily Diary"
  WriteRegStr HKCU "${UKEY}" "DisplayVersion" "${VERSION}"
  WriteRegStr HKCU "${UKEY}" "UninstallString" '"$INSTDIR\Uninstall.exe"'
SectionEnd
Section "Uninstall"
  ; The diary itself, in AppData\Roaming\DailyDiary, is kept.
  nsExec::Exec 'schtasks /Delete /F /TN "Daily Diary reminder"'
  Delete "$SMPROGRAMS\Daily Diary.lnk"
  Delete "$DESKTOP\Daily Diary.lnk"
  RMDir /r "$LOCALAPPDATA\Programs\Daily Diary"
  DeleteRegKey HKCU "${UKEY}"
SectionEnd
