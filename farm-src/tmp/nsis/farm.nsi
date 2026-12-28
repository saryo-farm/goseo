Unicode true
SetCompressor /SOLID lzma
!include "MUI2.nsh"

Name "사료를 주세요! — 우리들의 동물농장"
OutFile "우리들의 동물농장 설치.exe"
InstallDir "$DOCUMENTS\우리들의 동물농장"
InstallDirRegKey HKCU "Software\BYC\우리들의 동물농장" "InstallDir"
RequestExecutionLevel user
BrandingText "사료를 주세요! · 우리들의 동물농장 · 만든이 BYC"
SetFont "맑은 고딕" 9
ShowInstDetails show
ShowUninstDetails show

VIProductVersion "1.0.14.0"
VIAddVersionKey /LANG=1042 "ProductName" "우리들의 동물농장"
VIAddVersionKey /LANG=1042 "FileDescription" "우리들의 동물농장 설치"
VIAddVersionKey /LANG=1042 "CompanyName" "BYC"
VIAddVersionKey /LANG=1042 "LegalCopyright" "만든이 BYC"
VIAddVersionKey /LANG=1042 "FileVersion" "1.0.14"
VIAddVersionKey /LANG=1042 "ProductVersion" "1.0.14"

!define MUI_ICON "payload\farm.ico"
!define MUI_UNICON "payload\farm.ico"
!define MUI_WELCOMEFINISHPAGE_BITMAP "welcome.bmp"
!define MUI_UNWELCOMEFINISHPAGE_BITMAP "welcome.bmp"
!define MUI_HEADERIMAGE
!define MUI_HEADERIMAGE_RIGHT
!define MUI_HEADERIMAGE_BITMAP "header.bmp"
!define MUI_HEADERIMAGE_UNBITMAP "header.bmp"
!define MUI_ABORTWARNING
!define MUI_CUSTOMFUNCTION_GUIINIT FarmGuiInit
!define MUI_ABORTWARNING_TEXT "동물 친구들이 헛간에서 기다리고 있어요.$\r$\n정말 그만둘까요?"

!define MUI_WELCOMEPAGE_TITLE "사료를 주세요!$\r$\n우리들의 동물농장에 어서 오세요"
!define MUI_WELCOMEPAGE_TITLE_3LINES
!define MUI_WELCOMEPAGE_TEXT "헛간 문을 열고 동물 친구들을 풀어 줄까요?$\r$\n$\r$\n  토끼 — 사진·PDF 용량을 쏙쏙 맞춰 줘요$\r$\n  강아지 — 사료 파일 이름을 척척 정리해요$\r$\n  고양이 — 사진을 보고 반듯하게 다듬어요$\r$\n  양 — PDF를 보고 돌리고 자르고 합쳐요$\r$\n  망아지 — 라벨을 콕콕 찍어 줘요$\r$\n$\r$\n내 문서에 동물농장을 짓고, 바탕 화면에 헛간 문을 달아 둘게요.$\r$\n(관리자 권한은 필요 없어요)$\r$\n$\r$\n[풀어 주기]를 눌러 주세요!"
!define MUI_PAGE_CUSTOMFUNCTION_PRE WelcomePre
!define MUI_PAGE_CUSTOMFUNCTION_SHOW WelcomeShow
!insertmacro MUI_PAGE_WELCOME

!define MUI_PAGE_HEADER_TEXT "동물 친구들을 풀어 주는 중…"
!define MUI_PAGE_HEADER_SUBTEXT "잠깐만요, 다들 신나서 헛간 밖으로 뛰어나가고 있어요."
!define MUI_INSTFILESPAGE_FINISHHEADER_TEXT "모두 풀려났어요!"
!define MUI_INSTFILESPAGE_FINISHHEADER_SUBTEXT "동물 친구들이 농장에 자리를 잡았어요."
!define MUI_PAGE_CUSTOMFUNCTION_SHOW InstShow
!insertmacro MUI_PAGE_INSTFILES

!define MUI_FINISHPAGE_TITLE "다 풀려났어요!$\r$\n이제 사료를 주세요!"
!define MUI_FINISHPAGE_TITLE_3LINES
!define MUI_FINISHPAGE_TEXT "토끼·강아지·고양이·양·망아지가 자리를 잡았어요.$\r$\n$\r$\n바탕 화면의 헛간 문을 열면 다들 기다리고 있어요.$\r$\n일거리(사료)가 생기면 언제든 주세요. 냠냠!$\r$\n사용법은 헛간 안 '사용법' 사료통에 있어요."
!define MUI_FINISHPAGE_BUTTON "고마워요"
!define MUI_FINISHPAGE_RUN
!define MUI_FINISHPAGE_RUN_TEXT "지금 헛간 들여다보기"
!define MUI_FINISHPAGE_RUN_FUNCTION OpenBarn
!define MUI_PAGE_CUSTOMFUNCTION_PRE FinishPre
!insertmacro MUI_PAGE_FINISH

!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES

!insertmacro MUI_LANGUAGE "Korean"

Var IntroOK

; 설치 파일을 열면 먼저 헛간 문이 열리고 동물 친구들이 퐁! 튀어나오는 첫 화면
; (종료 코드 0 = 풀어 주기, 2 = 다음에 할게요. 첫 화면이 안 뜨면 원래 환영 화면으로)
Function FarmGuiInit
  StrCpy $IntroOK "0"
  IfSilent intro_done
  InitPluginsDir
  File "/oname=$PLUGINSDIR\farmintro.exe" "intro\farmintro.exe"
  ClearErrors
  ExecWait '"$PLUGINSDIR\farmintro.exe"' $0
  IfErrors intro_done
  StrCmp $0 "2" 0 +2
    Quit
  StrCmp $0 "0" 0 intro_done
    StrCpy $IntroOK "1"
  intro_done:
FunctionEnd

Function WelcomePre
  StrCmp $IntroOK "1" 0 +2
    Abort
FunctionEnd

Function InstShow
  BringToFront
FunctionEnd

Function WelcomeShow
  BringToFront
  GetDlgItem $0 $HWNDPARENT 1
  SendMessage $0 ${WM_SETTEXT} 0 "STR:풀어 주기"
FunctionEnd

Function FinishPre
  File "/oname=$PLUGINSDIR\modern-wizard.bmp" "finish.bmp"
FunctionEnd

Function OpenBarn
  ExecShell "open" "$INSTDIR"
FunctionEnd

Section "동물농장" SecMain
  SetDetailsPrint none
  SetOutPath "$INSTDIR"
  ; 옛 이름·옛 위치 파일 정리
  Delete "$INSTDIR\사료사진보정프로그램.exe"
  Delete "$INSTDIR\사용법_*.txt"
  SetDetailsPrint both
  DetailPrint "헛간 문을 열었어요. 끼이익~"
  SetDetailsPrint none
  File "payload\farm.ico"

  File "payload\용량맞춤변환프로그램.exe"
  SetDetailsPrint both
  DetailPrint "토끼가 깡충깡충 뛰어나왔어요!  (용량 맞춤 변환)"
  SetDetailsPrint none
  File "payload\사료파일정리프로그램.exe"
  SetDetailsPrint both
  DetailPrint "강아지가 꼬리를 흔들며 달려 나왔어요!  (사료 파일 정리)"
  SetDetailsPrint none
  File "payload\사진뷰어보정프로그램.exe"
  SetDetailsPrint both
  DetailPrint "고양이가 기지개를 켜고 사뿐사뿐 나왔어요!  (사진 뷰어 & 보정)"
  SetDetailsPrint none
  File "payload\PDF_JPG변환프로그램.exe"
  SetDetailsPrint both
  DetailPrint "양이 폴짝 뛰어나왔어요. 메에~  (PDF JPG 변환)"
  SetDetailsPrint none
  File "payload\라벨인쇄프로그램.exe"
  SetDetailsPrint both
  DetailPrint "망아지가 다그닥다그닥 뛰어나왔어요!  (라벨 인쇄)"
  SetDetailsPrint none

  SetOutPath "$INSTDIR\사용법"
  File "payload\사용법\PDF_JPG변환프로그램_사용법.txt"
  File "payload\사용법\라벨인쇄프로그램_사용법.txt"
  File "payload\사용법\사료파일정리프로그램_사용법.txt"
  File "payload\사용법\사진뷰어보정프로그램_사용법.txt"
  File "payload\사용법\용량맞춤변환프로그램_사용법.txt"
  File "payload\사용법\feedbin.ico"
  SetDetailsPrint both
  DetailPrint "사료통에 사용법을 채웠어요."
  SetDetailsPrint none

  ; 폴더 아이콘 (헛간 / 사료통)
  WriteINIStr "$INSTDIR\desktop.ini" ".ShellClassInfo" "IconResource" "farm.ico,0"
  SetFileAttributes "$INSTDIR\desktop.ini" HIDDEN|SYSTEM
  SetFileAttributes "$INSTDIR" SYSTEM
  WriteINIStr "$INSTDIR\사용법\desktop.ini" ".ShellClassInfo" "IconResource" "feedbin.ico,0"
  SetFileAttributes "$INSTDIR\사용법\desktop.ini" HIDDEN|SYSTEM
  SetFileAttributes "$INSTDIR\사용법" SYSTEM

  SetOutPath "$INSTDIR"
  CreateShortCut "$DESKTOP\우리들의 동물농장.lnk" "$INSTDIR" "" "$INSTDIR\farm.ico" 0
  SetDetailsPrint both
  DetailPrint "바탕 화면에 헛간 문을 달았어요."
  SetDetailsPrint none

  CreateDirectory "$SMPROGRAMS\우리들의 동물농장"
  CreateShortCut "$SMPROGRAMS\우리들의 동물농장\용량 맞춤 변환 프로그램.lnk" "$INSTDIR\용량맞춤변환프로그램.exe"
  CreateShortCut "$SMPROGRAMS\우리들의 동물농장\사료 파일 정리 프로그램.lnk" "$INSTDIR\사료파일정리프로그램.exe"
  CreateShortCut "$SMPROGRAMS\우리들의 동물농장\사진 뷰어 & 보정 프로그램.lnk" "$INSTDIR\사진뷰어보정프로그램.exe"
  CreateShortCut "$SMPROGRAMS\우리들의 동물농장\PDF JPG 변환 프로그램.lnk" "$INSTDIR\PDF_JPG변환프로그램.exe"
  CreateShortCut "$SMPROGRAMS\우리들의 동물농장\라벨 인쇄 프로그램.lnk" "$INSTDIR\라벨인쇄프로그램.exe"
  CreateShortCut "$SMPROGRAMS\우리들의 동물농장\사용법.lnk" "$INSTDIR\사용법"
  CreateShortCut "$SMPROGRAMS\우리들의 동물농장\동물농장 지우기.lnk" "$INSTDIR\동물농장 지우기.exe"

  WriteUninstaller "$INSTDIR\동물농장 지우기.exe"
  WriteRegStr HKCU "Software\BYC\우리들의 동물농장" "InstallDir" "$INSTDIR"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\BYC_Farm" "DisplayName" "우리들의 동물농장"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\BYC_Farm" "DisplayIcon" "$INSTDIR\farm.ico"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\BYC_Farm" "DisplayVersion" "1.0.14"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\BYC_Farm" "Publisher" "BYC"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\BYC_Farm" "UninstallString" '"$INSTDIR\동물농장 지우기.exe"'
  WriteRegDWORD HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\BYC_Farm" "NoModify" 1
  WriteRegDWORD HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\BYC_Farm" "NoRepair" 1

  SetDetailsPrint both
  DetailPrint "모두 풀려났어요! 냠냠"
  System::Call 'shell32::SHChangeNotify(i 0x08000000, i 0, p 0, p 0)'
SectionEnd

Section "Uninstall"
  SetDetailsPrint both
  DetailPrint "동물 친구들이 집으로 돌아가요. 안녕~"
  SetDetailsPrint none
  Delete "$DESKTOP\우리들의 동물농장.lnk"
  RMDir /r "$SMPROGRAMS\우리들의 동물농장"
  Delete "$INSTDIR\용량맞춤변환프로그램.exe"
  Delete "$INSTDIR\사료파일정리프로그램.exe"
  Delete "$INSTDIR\사진뷰어보정프로그램.exe"
  Delete "$INSTDIR\PDF_JPG변환프로그램.exe"
  Delete "$INSTDIR\라벨인쇄프로그램.exe"
  SetFileAttributes "$INSTDIR\사용법" NORMAL
  Delete "$INSTDIR\사용법\desktop.ini"
  Delete "$INSTDIR\사용법\feedbin.ico"
  Delete "$INSTDIR\사용법\*_사용법.txt"
  RMDir "$INSTDIR\사용법"
  SetFileAttributes "$INSTDIR" NORMAL
  Delete "$INSTDIR\desktop.ini"
  Delete "$INSTDIR\farm.ico"
  Delete "$INSTDIR\동물농장 지우기.exe"
  RMDir "$INSTDIR"
  DeleteRegKey HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\BYC_Farm"
  DeleteRegKey HKCU "Software\BYC\우리들의 동물농장"
  SetDetailsPrint both
  DetailPrint "헛간을 깨끗이 치웠어요."
SectionEnd
