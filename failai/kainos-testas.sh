#!/usr/bin/env bash

PASS=0
FAIL=0
S=./kaina.sh
#1 tikrinam su 0
OUT=$( "$S" 0 2>/dev/null )

if [ "$OUT" -eq 0 ]; then
	echo "✅Pirmas testas su argumentu 0 sekmingas"
	#PASS=$((PASS + 1))
else
	echo "❌Pirmas testas su argumentu 0 nesekmingas"
	#FAIL=$((FAIL + 1))
	exit 1
fi

OUT=$( "$S" 30 2>/dev/null )
#2 tikrinam su 30
if [ "$OUT" -eq 0 ]; then
	echo "✅Antras testas su argumentu 30 sekmingas"
else
	echo "❌Antras testas su argumentu 30 nesekmingas"
	exit 1
fi



OUT=$( "$S" 31 2>/dev/null )
#3 tikrinam su 31
if [ "$OUT" -eq 2 ]; then
        echo "✅Trecias testas su argumentu 31 sekmingas"
else
        echo "❌Trecias testas su argumentu 31 nesekmingas"
        exit 1
fi



OUT=$( "$S" 120 2>/dev/null )
#4 tikrinam su 120
if [ "$OUT" -eq 2 ]; then
        echo "✅Ketvirtas testas su argumentu 120 sekmingas"
else
        echo "❌Ketvirtas testas su argumentu 120 nesekmingas"
        exit 1
fi




OUT=$( "$S" 121 2>/dev/null )
#5 tikrinam su 121
if [ "$OUT" -eq 5 ]; then
        echo "✅Penktas testas su argumentu 121 sekmingas"
else
        echo "❌Penktas testas su argumentu 121 nesekmingas"
        exit 1
fi




OUT=$( "$S" 2>&1 )
#6 tikrinam be argumento
if [ "$OUT" == "Naudojimas: ./kaina.sh MINUTES" ]; then
	echo "✅Sestas testas be argumento sekmingas"
else
	echo "❌Sestas testas be argumento nesekmingas"
	exit 1
fi
#Jeigu nei vienas exit nebuvo paliestas

echo "Kainos patikros pavyko"
exit 0
