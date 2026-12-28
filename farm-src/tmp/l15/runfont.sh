# $1 exe $2 font file $3 outdir $4 extra ascent (em)
rm -rf $3; mkdir -p $3/fonts $3/cache; cp /tmp/l14/t3/in.csv $3/
python3 /tmp/l15/mkfont.py "$2" $3/fonts/gulim.ttf ${4:-0}
cat > $3/fonts.conf <<XML
<?xml version="1.0"?><!DOCTYPE fontconfig SYSTEM "fonts.dtd"><fontconfig>
<include ignore_missing="yes">/etc/fonts/fonts.conf</include>
<dir>$3/fonts</dir><cachedir>$3/cache</cachedir>
</fontconfig>
XML
FONTCONFIG_FILE=$3/fonts.conf HOME=$3 LC_ALL=C.UTF-8 timeout 120 mono "$1" --cli LS-3181 0 $3/in.csv $3/out.pdf 1 1 noborder >/dev/null 2>&1
(cd $3 && rm -f pg-*.png && pdfimages -png out.pdf pg)
python3 /tmp/l14/measure.py $3/pg-000.png 15.5 12 53 10 10 0 3 27 | head -1
