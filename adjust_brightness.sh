#!/bin/bash

TEMP_IMG="/tmp/ambient_light.jpg"
TEMP_COULEUR=4500  # 6500 = normal (bleu), 4500 = soft, 3000 = très chaud/orange

fswebcam -r 160x120 --frames 5 -v $TEMP_IMG > /dev/null 2>&1

LUM=$(convert $TEMP_IMG -colorspace Gray -format "%[fx:100*mean]" info:)
LUM_INT=${LUM%.*}

if [ "$LUM_INT" -lt 10 ]; then LUM_INT=10; fi
if [ "$LUM_INT" -gt 90 ]; then LUM_INT=90; fi

brightnessctl set ${LUM_INT}% -n 500

redshift -P -O $TEMP_COULEUR > /dev/null 2>&1

notify-send "Mode Yeux Protégés" "Lumière : ${LUM_INT}% | Mode : Soft" -i display-brightness -t 2000

rm $TEMP_IMG
