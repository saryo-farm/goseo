# 우리들의 동물농장 — 만드는 재료와 방법

이 폴더는 "우리들의 동물농장" 다섯 프로그램과 설치 파일을 **다시 만들고 고치기 위한 재료**입니다.
내려받기 페이지는 `../farm/` (https://saryo-farm.github.io/goseo/farm/) 입니다.
쓰는 사람은 이 폴더를 볼 필요가 없습니다.

## 현재 판 (2026-12-31)

| 동물 | 프로그램 | 판 | 재료 폴더 | 만드는 방법 |
|---|---|---|---|---|
| 토끼 | 용량 맞춤 변환 프로그램 | 2.0 | `tmp/rab` | C# 화면 + 옛 엔진 IL 합치기 |
| 강아지 | 사료 파일 정리 프로그램 | 1.4 | `tmp/sy` | 원본 IL에 패치 + C# 도우미 |
| 고양이 | 사진 뷰어 & 보정 프로그램 | 1.7 | `tmp/ph` | C# 화면 + 옛 엔진 IL 합치기 (+CatBoost) |
| 양 | PDF JPG 변환 프로그램 | 2.3 | `tmp/sh` | 원본 2.1 IL + C# 도우미(SheepBoost) 연결 |
| 망아지 | 라벨 인쇄 프로그램 | 1.7 | `tmp/l15` | IL(final2.il)을 직접 고침 |
| — | 설치 첫 화면 (헛간 문) | 1.0 | `tmp/intro` | C# 단독 |
| — | 설치 파일 | 1.0.16 | `tmp/nsis` | NSIS |

지금 내보낸 exe 들은 `tmp/cmp/da24974f/우리들의 동물농장/` 에 있습니다 (사용법 txt 포함).
사진 뷰어 1.6 부터는 파일 버전 정보도 1.6.0.0 으로 맞춤.

## 처음 준비

```
bash farm-src/restore.sh          # farm-src/tmp/* 를 /tmp 로 복사 (스크립트들이 /tmp/... 절대 경로를 씀)
apt: mono-devel (mcs, monodis, ilasm), nsis (makensis), xvfb xdotool imagemagick, poppler-utils
pip: pefile pillow numpy scipy cairocffi fonttools
글꼴: NanumSquareRound (설치 첫 화면 그림 글자), 한글 글꼴
dotnet 8 SDK: 검사 도구(tmp/srm) — NuGet 이 막혀 있으면 csc 로 직접 컴파일해 둔 dll 을 그대로 씀
```

## 다시 만들기

```
bash /tmp/rab/build/make.sh   && python3 /tmp/ph/build/pefix.py /tmp/rab/build/용량맞춤변환프로그램.exe
bash /tmp/sy/b/make.sh        # → /tmp/sy/b/사료파일정리프로그램.exe
bash /tmp/ph/build/make.sh    # → /tmp/ph/build/사진뷰어보정프로그램.exe
bash /tmp/l15/make.sh         # → /tmp/l15/라벨인쇄프로그램.exe (final2.il + calm_patch.py → final3.il)
bash /tmp/sh/b/make.sh        # → /tmp/sh/b/PDF_JPG변환프로그램.exe
bash /tmp/intro/make.sh       # → /tmp/intro/farmintro.exe (→ /tmp/nsis/intro/ 로 복사)
# 고친 exe 를 /tmp/cmp/da24974f/우리들의 동물농장/ 에 넣고 사용법 txt 도 고친 뒤
bash /tmp/nsis/make.sh        # farm.nsi 의 1.0.xx 를 먼저 올릴 것 → /tmp/nsis/우리들의 동물농장 설치.exe
```

2026-12-29 에 위 스크립트로 다시 만들어 보니 내보낸 exe 와 크기·구역 배치가 똑같이 나왔습니다.

### 판 올리기
- 토끼: `src/MainForm.cs` 의 `AppVersion`, `build/merge.py` 의 어셈블리 버전 바이트·`.ver`, `build/graft.py` 의 문자열·FIXEDFILEINFO.
- 강아지: `b/patch.py` (Version 상수, 어셈블리 특성, 화면 문자열 "1.x"), `b/graft.py`.
- 고양이: `ph/build/make.sh` 가 graft.py 를 토끼 것에서 sed 로 만듦 — 거기 숫자 바꾸기. `src/Viewer.cs` 의 판 문자열.
- 라벨: `final2.il` 안의 문자열·`.ver`, `graft.py`.
- 양: `b/patch.py` 의 VER_OLD/VER_NEW 와 어셈블리 버전 바이트, `b/graft.py`, `SheepBoost.cs` 의 보고서 제목.
- 판마다 사용법 txt 맨 위 제목과 「○○에서 바뀐 점」 항목을 고칠 것.

## 모양 고르기 (귀여운 · 차분한) — 2026-12-31

- 공통 코드 `tmp/calm/src/FarmCalm.cs` (namespace FarmCalm). 리플렉션만 써서 다섯 프로그램 모두에 같은 소스를 붙임.
  설정: `%APPDATA%\우리들의 동물농장\look.txt` (calm / cute), 다섯 프로그램 공유. 오류 기록 `look_error.txt`.
- 연결 (`tmp/calm/apply.py`, 각 빌드 스크립트가 import):
  - `add_init`: 진입점 맨 앞 `Calm.Init("<동물>")` (고양이는 SafeMain.cs 에 직접).
  - `patch_th_resource`: `Themed.Th.Resource(name)` 맨 앞 — 차분한 모양이면 `badge.png` 대신 아이콘. HeaderPanel 로 가는 것은 `badge.png|head`(남색 네모), 나머지는 큰 회색 동그라미.
  - `patch_th_setters` / `patch_outside_th_sets`: 프로그램이 `Th.Init(...)` 이나 직접 `stsfld Th::Point` 등으로 색을 정한 직후 `Calm.Reapply()`.
  - 토끼는 색 표가 `SizeFitResizer.Theme`(initonly 를 merge.py 에서 뗌), 그림은 `Theme.get_Mascot` 앞 `RabbitBig()`, 머리띠는 `RabbitHead()`.
- 창이 뜬 뒤(Application.Idle) 머리띠(HeaderPanel 또는 토끼 Header)에 `LookToggle` 을 붙이고, 차분한 모양이면 코드에 직접 적힌 바탕색도 `CalmOf`(색상 213°, 채도 낮춤)로 바꿈.
- 바꾸면 다시 켤 때 적용(`Application.Restart` 선택). 실행 중에 색을 바꾸지 않는 것은 일부러 — 만들 때 정해진 색이 섞여 반쯤 바뀌는 것을 피하려고.
- 시안: `tmp/calm/calm.py` (스크린샷 → 차분한 시안), 화면 시험 `tmp/calm/shot.sh <exe> <이름> cute|calm`.
- 판 올리기 때 토끼는 버전 글자 길이가 같아야 함(.rsrc 문자열 바꾸기): 1.9.3 → 2.0 으로 올린 까닭.

## 원본 소스 없이 고치는 방법 (IL 왕복)

1. `monodis --output=x.il x.exe` → IL 텍스트.
2. 새 기능은 C# 로 써서 `mcs -target:library -nostdlib -lib:/usr/lib/mono/4.5-api -r:mscorlib.dll -r:System.dll ...` 로 컴파일하고 monodis 해서 class 를 IL 끝에 붙임.
3. 원래 코드에는 IL 몇 줄만 끼워 넣어 새 class 를 부름 (예: 강아지 `patch.py`).
4. `ilasm /exe` → 새 exe. 아이콘·버전 정보는 원본 exe 의 `.rsrc` 를 그대로 떼어 붙임(graft.py: 자원 RVA 옮기기, 버전 문자열 고치기, subsystem=2).
5. `pefix.py`: DllCharacteristics 0x8540(NX·ASLR·TS aware) + PE 체크섬. 백신 오진을 줄임.

### monodis 함정 (다 겪은 것)
1. 16진 64자리 필드 이름이 따옴표 없이 나옴 → 따옴표로 감싸기.
2. `.data` 덩어리(정적 배열 초기값)가 빠짐 → pefile 로 원본 exe 의 D_xxxx RVA 에서 꺼내 넣기.
   새로 쓰는 C# 에는 `new[]{'='}` 같은 배열 초기화를 쓰지 말 것 (`IndexOf('=')` 등으로 피함).
3. ldobj/stobj/initobj/box/sizeof 뒤 `/` 다음의 `<...>` 중첩 형식 이름 → 따옴표.
4. **형식 참조를 mono 기준 위치로 찍음** (예: `[mscorlib]Queue`1`). 윈도우 .NET Framework 에서는 `[System]` 에 있음 →
   `fixrefs.py` 로 /usr/lib/mono/4.5-api 기준으로 고침. 안 하면 윈도우에서 TypeLoadException 으로 안 열림(사진 뷰어 1.5.1 사고).
5. 새 C# 는 반드시 `-nostdlib -lib:/usr/lib/mono/4.5-api` (또는 `-sdk:4.5`) 로 컴파일.

### 검사 (내보내기 전에 꼭)
```
cd /tmp/srm
dotnet tref.dll <exe> /usr/lib/mono/4.5-api   # 형식 참조가 .NET 4.5 에 있는지 → bad=0
dotnet mchk.dll <exe> /usr/lib/mono/4.5-api   # 멤버 참조 → bad=0
dotnet srm.dll  <exe>                         # 메서드 본문·토큰 → errors=0
dotnet jit.dll  <exe>                         # 모든 메서드 JIT (DllNotFound = 윈도우 전용 dll, 정상)
```
화면 시험: `Xvfb :9x &` + `DISPLAY=:9x mono <exe>` + `xdotool` 클릭 + `import -window root` 스크린샷.
강아지는 `mono 사료파일정리프로그램.exe --cli folder <dir> auto dry` 로 글자 화면 시험 가능.
라벨은 `l15/runfont.sh` (PDF 600dpi 래스터를 `l14/measure.py` 로 칸 중심 오차 측정).
Wine 은 이 환경에서 망가져 있어 설치 파일 실행 시험은 못 함.

## 프로그램별 메모

- **토끼**: `build/split.py` 가 옛 rab.il 을 엔진(SfrEngine)·데이터로 나눠 둠. 화면은 전부 `src/MainForm.cs`.
  진행 글씨는 Label 대신 직접 그리는 `TextLine` (잘림 방지). 설정 키는 `_v191` 접미사(옛 체크 기본값 무시용).
  저장 위치 두 RadioButton 은 서로 다른 줄에 있어 CheckedChanged 에서 서로 끄도록 직접 처리(1.9.3).
- **강아지**: `Planner::Folderize` 의 규칙 0=자동, 1=목록, 2=그대로, 3=앞에서 N글자(PrefixRule). 화면 줄 추가·자릿수/마디 줄 이동은 `PrefixRule.Attach`.
  설정 `%APPDATA%\SaryoTool\prefix_rule.txt`.
- **고양이 1.6**: `src/CatBoost.cs` — 「이 사진 저장/모든 사진 저장」을 대신함(merge.py 가 MainForm 생성자 끝에 `CatBoost.Attach(Form)`, `SaveRun` 맨 앞에 `CatBoost.SaveRun(Form, List<Photo>)` 를 끼움).
  MainForm 은 PhEngine.dll 에 없어서 CatBoost 는 리플렉션으로 필드(btnSaveAll·lblStatus·prog·busy·tip·trkBw)와 메서드(Opt·SetEnabled·UpdateItem·Btn·SaveSettings)를 씀 — 이름을 바꾸면 안 됨.
  저장은 `Pipeline.SaveOne(Photo, Options)` 를 사진마다 여러 스레드로. 건너뛰기 판단은 SaveOne 과 같은 이름 규칙(_보정컬러|_보정흑백\\이름[_쪽].형식).
  판 올리기: merge.py 의 바이트·`.ver`·Version·문자열(1.4→1.6), make.sh 의 graft sed.
- **고양이**: 시작점은 `SafeMain` (오류 나면 창과 `사진뷰어보정프로그램_오류.txt`). 생성자에서 CreateGraphics 금지.
  mono 에서 ScrollableControl/AutoScroll 이 죽어서 작은 그림 줄은 직접 스크롤.
- **양**: 원본 2.1 을 그대로 두고 `vis.py` 로 필요한 멤버만 public 으로 바꾼 뒤 `SheepBoost.cs` 를 붙임.
  연결 지점(patch.py): MainForm 생성자 끝 `Attach`, `MainForm.Run()` 맨 앞에서 `SheepBoost.Run` 으로 넘김(원래 일괄 변환은 안 씀),
  PageView.OnPaint 의 ret 앞 `PaintOverlay`, OnMouseDown/DoubleClick 맨 앞 `OverlayDown/OverlayDouble`(true 면 원래 동작 생략), OnMouseMove 맨 앞 `OverlayMove`.
  PageView 의 마우스·그리기 override 는 base 를 부르지 않아 이벤트가 안 옴 → 그래서 IL 에 직접 끼움.
  일괄 변환은 PDF 단위로 여러 스레드(코어·남은 메모리 기준 최대 4), 쪽마다 `Extractor.DoPage` — 쪽 단위로 중지 가능.
  설정 `%APPDATA%\PdfJpgTool\boost.txt` (skipdone), 오류 기록 `boost_error.txt`.
  시험: `/tmp/sh/h/H.cs` 같은 하네스로 MainForm 을 띄우고 AddPaths(리플렉션) → btnRun.PerformClick().
- **라벨**: 인쇄는 프린터 PHYSICALOFFSET 을 빼서 위치 보정(PrintFix), 글자는 잉크 경계 상자로 가운데 맞춤(InkCenter).
  LS-3181 부전지: 위 12mm, 양옆 15.5mm, 53×10mm, 세로 간격 10mm (폼텍 공식 규격).
- **설치 첫 화면**: 종료 코드 0=풀어 주기(설치 계속), 2=그만, 그 밖=오류 → 설치 파일은 원래 환영 화면으로 넘어감.
  `--frames <dir> <fps> <초>` 로 장면을 png 로 뽑을 수 있음. GDI+ 반투명 그리기는 Rectangle 오버로드만 쓸 것(점 3개 오버로드는 libgdiplus 에서 안 그려짐).

## 내보내기 규칙

- 고친 파일은 이름에 판이나 날짜·시각을 넣어 구분 (예: `_20261223-1340`).
- **zip 은 반드시 `/tmp/winzip.py` 로** (UTF-8 이름 표시, 리눅스 부가 정보 없음).
  Info-ZIP `zip` 으로 만들면 윈도우 11 기본 압축 풀기가 「올바르지 않습니다」 하고 거부함 (2026-12-21 사고).
- 메일은 exe 든 zip 을 막으므로 GitHub 페이지로 나눔.

## 내려받기 페이지 고치기

1. 새 zip 을 `farm/files/` 에 새 이름으로 넣고 옛 것은 지움.
2. `farm/index.html` 의 링크(href·download 이름), 크기, 동물 카드의 판, 맨 아래 「○월 ○일판」 고치기.
3. 이 표(현재 판)와 `tmp/` 재료도 함께 고쳐 올리기.
