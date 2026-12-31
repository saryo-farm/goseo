set -e
cd /tmp/rab/build
mcs -target:library -out:ui.dll -codepage:utf8 -sdk:4.5 -r:SfrEngine.dll -r:System.Windows.Forms -r:System.Drawing -r:System.Core ../src/MainForm.cs /tmp/calm/src/FarmCalm.cs 2>&1 | grep -v "warning" || true
monodis --output=ui.il ui.dll
if grep -q " at D_" ui.il; then echo "UI HAS STATIC DATA"; exit 1; fi
python3 merge.py
ilasm /exe /output:merged.exe final.il | tail -1
python3 graft.py
