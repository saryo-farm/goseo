set -e
# 사료 파일 정리 프로그램: 원본 v1.2(/tmp/sy/sy.exe → sy.il)에 patch.py 로 고친 곳을 넣고 PrefixRule.cs 를 붙임
cd /tmp/sy/b
[ -f /tmp/sy/sy.il ] || monodis --output=/tmp/sy/sy.il /tmp/sy/sy.exe
mcs -target:library -out:pr.dll -nostdlib -lib:/usr/lib/mono/4.5-api -r:mscorlib.dll -r:System.dll -r:System.Core.dll -r:System.Drawing.dll -r:System.Windows.Forms.dll -codepage:utf8 PrefixRule.cs 2>&1 | grep -v warning || true
monodis --output=pr.il pr.dll
if grep -q " at D_" pr.il; then echo "PrefixRule HAS STATIC ARRAY DATA - avoid new[]{...} initialisers"; exit 1; fi
python3 patch.py
python3 /tmp/ph/build/fixrefs.py final.il
ilasm /exe /output:new.exe final.il | tail -1
python3 graft.py
python3 /tmp/ph/build/pefix.py /tmp/sy/b/사료파일정리프로그램.exe
