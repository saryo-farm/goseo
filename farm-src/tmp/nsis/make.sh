set -e
# 설치 파일. payload/ 에 다섯 프로그램과 사용법을 넣고, farm.nsi 의 버전(1.0.xx)을 올린 뒤 실행
cd /tmp/nsis
for f in "/tmp/cmp/da24974f/우리들의 동물농장/"*.exe; do cp "$f" payload/; done
cp "/tmp/cmp/da24974f/우리들의 동물농장/사용법/"*.txt payload/사용법/
LC_ALL=C.UTF-8 makensis -V2 farm.nsi
# zip 은 반드시 윈도우 방식으로: python3 /tmp/winzip.py <out.zip> <부모폴더> <넣을 이름>
