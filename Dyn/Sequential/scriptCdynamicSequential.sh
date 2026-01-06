#!/bin/bash

param1="$1"
param2="$2"
param3="$3"
param4="$4"
param5="$5"
param6="$6"

scriptDir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
grandparentFolder="$(dirname "$(dirname "$scriptDir")")"
outCsvPath="${grandparentFolder}/outC.csv"

if [ ! -f "$outCsvPath" ]; then
    echo "Tip Matrice,Tip alocare,Nr threads,Timp executie" > "$outCsvPath"
fi

suma=0

for ((i=0; i<param3; i++)); do
    a=$("${param1}" "$param4" "$param5" "$param6" 2>&1)
    suma=$(awk -v s="$suma" -v a="$a" 'BEGIN {printf "%.6f", s + a}')
done

media=$(awk -v s="$suma" -v n="$param3" 'BEGIN {printf "%.2f", s / n}')

echo "Timp de executie mediu: $media"
echo ""

echo "${param2},Dynamic,Sequential,${media}" >> "$outCsvPath"