set -e
cd /tmp/ph/build
mcs -target:library -out:viewer.dll -codepage:utf8 -nostdlib -lib:/usr/lib/mono/4.5-api -r:mscorlib.dll -r:System.dll -r:PhEngine.dll -r:System.Windows.Forms.dll -r:System.Drawing.dll -r:System.Core.dll ../src/Viewer.cs ../src/SafeMain.cs ../src/CatBoost.cs /tmp/calm/src/FarmCalm.cs 2>&1 | grep -v warning || true
monodis --output=viewer.il viewer.dll
python3 merge.py
python3 fixrefs.py final.il
ilasm /exe /output:merged.exe final.il | tail -1
sed -e "s#/tmp/rab/rab.exe#/tmp/ph/ph.exe#; s#/tmp/rab/build/merged.exe#/tmp/ph/build/merged.exe#; s#\[('1.8.0.0','1.9.3.0')\]#[('1.4.0.0','1.7.0.0')]#; s#(1<<16|8)#(1<<16|4)#; s#(1<<16|9)); struct.pack_into('<I',rsrc,i+o+4,(3<<16))#(1<<16|7))#; s#/tmp/rab/build/용량맞춤변환프로그램.exe#/tmp/ph/build/사진뷰어보정프로그램.exe#" /tmp/ph/build/graft_template.py > graft.py
python3 graft.py
python3 /tmp/ph/build/pefix.py /tmp/ph/build/사진뷰어보정프로그램.exe
