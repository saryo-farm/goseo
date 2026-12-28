set -e
# PDF JPG 변환 프로그램: 원본 2.1(/tmp/sh/sh.exe)을 IL로 풀고, SheepBoost.cs 를 붙여 2.2로
cd /tmp/sh/b
[ -f /tmp/sh/sh.il ] || monodis --output=/tmp/sh/sh.il /tmp/sh/sh.exe
[ -f badge.png ] || monodis --mresources /tmp/sh/sh.exe
python3 prep.py                       # → base.il (따옴표·.data 고침)
python3 vis.py base.il pub.il         # SheepBoost 가 쓰는 멤버를 public 으로
cp pub.il pubtmp.il && python3 /tmp/ph/build/fixrefs.py pubtmp.il >/dev/null
ilasm /exe /output:pub.exe pubtmp.il | tail -1
cp pub.exe PdfJpg.dll; cp pub.exe PdfJpg.exe
mcs -target:library -out:sb.dll -codepage:utf8 -nostdlib -lib:/usr/lib/mono/4.5-api -r:mscorlib.dll -r:System.dll -r:System.Core.dll -r:System.Drawing.dll -r:System.Windows.Forms.dll -r:pub.exe SheepBoost.cs 2>&1 | grep -v warning || true
MONO_PATH=/tmp/sh/b monodis --output=sb.il sb.dll
if grep -q " at D_" sb.il; then echo "SheepBoost HAS STATIC ARRAY DATA"; exit 1; fi
python3 patch.py                      # 연결 지점·판 올리기 → final.il
python3 /tmp/ph/build/fixrefs.py final.il
ilasm /exe /output:new.exe final.il | tail -1
python3 graft.py                      # 아이콘·버전 정보(.rsrc) 붙이기
python3 /tmp/ph/build/pefix.py "/tmp/sh/b/PDF_JPG변환프로그램.exe"
