set -e
# 설치 첫 화면(헛간 문 열기). gen.py 는 NanumSquareRound 글꼴과 cairocffi 필요 (pip install cairocffi)
cd /tmp/intro
[ -d res ] || python3 gen.py
R=$(for f in res/*; do b=$(basename $f); echo -n " -resource:$f,$b"; done)
mcs -target:winexe -out:farmintro.exe -win32icon:farm.ico -codepage:utf8 -optimize+ -nostdlib -lib:/usr/lib/mono/4.5-api -r:mscorlib.dll -r:System.dll -r:System.Drawing.dll -r:System.Windows.Forms.dll $R FarmIntro.cs
python3 /tmp/ph/build/pefix.py /tmp/intro/farmintro.exe
cp farmintro.exe /tmp/nsis/intro/
# 미리보기: mono farmintro.exe --frames fr 30 8   (fr/f0000.png …)
