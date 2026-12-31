# 사용: shot.sh <exe> <이름> <cute|calm> [인자]
EXE="$1"; NAME="$2"; MODE="$3"; shift 3
D=$((RANDOM%50+150)); Xvfb :$D -screen 0 1600x1200x24 >/dev/null 2>&1 & XP=$!; sleep 2
H=/tmp/calmhome_$NAME_$MODE; rm -rf $H; mkdir -p "$H/.config/우리들의 동물농장"
[ "$MODE" = calm ] && echo calm > "$H/.config/우리들의 동물농장/look.txt"
DISPLAY=:$D HOME=$H LC_ALL=C.UTF-8 mono "$EXE" "$@" >/tmp/calm/$NAME-$MODE.log 2>&1 & PID=$!
sleep 14; DISPLAY=:$D import -window root /tmp/calm/shot-$NAME-$MODE.png; convert /tmp/calm/shot-$NAME-$MODE.png -trim +repage /tmp/calm/shot-$NAME-$MODE.png
cat "$H/.config/우리들의 동물농장/look_error.txt" 2>/dev/null | head -5
kill $PID $XP 2>/dev/null; sleep 1
