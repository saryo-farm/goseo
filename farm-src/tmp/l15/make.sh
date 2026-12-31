set -e
# 라벨 인쇄 프로그램: final2.il 이 현재 원본(직접 고치는 IL). PrintFix·InkCenter 는 C#로 고친 뒤
#   mcs → monodis → final2.il 의 해당 class 를 갈아끼움
cd /tmp/l15
python3 calm_patch.py   # 1.7: 차분한 모양 + 판 올리기 → final3.il
python3 /tmp/ph/build/fixrefs.py final3.il >/dev/null
ilasm /exe /output:new.exe final3.il | tail -1
python3 graft.py            # /tmp/l14/orig.exe 의 .rsrc(아이콘·버전)를 붙여 라벨인쇄프로그램.exe 생성
python3 /tmp/ph/build/pefix.py /tmp/l15/라벨인쇄프로그램.exe
