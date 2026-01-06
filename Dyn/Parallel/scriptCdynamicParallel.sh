#!/bin/bash

param1="$1"
param2="$2"
param3="$3"
param4="$4"
param5="$5"
param6="$6"
param7="$7"

scriptDir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
grandparentFolder="$(dirname "$(dirname "$scriptDir")")"
outCsvPath="${grandparentFolder}/outC.csv"

if [ ! -f "$outCsvPath" ]; then
    echo "Tip Matrice,Tip alocare,Nr threads,Timp executie" > "$outCsvPath"
fi

suma=0
difference=0

for ((i=0; i<param4; i++)); do
    a=$("${param1}" "$param3" "$param5" "$param6" "$param7" 2>&1)
    suma=$(awk -v s="$suma" -v a="$a" 'BEGIN {printf "%.6f", s + a}')

    fileA="${grandparentFolder}/Outputs/sequential.txt"
    fileB="${grandparentFolder}/Outputs/parallel.txt"

    if ! diff -q "$fileA" "$fileB" > /dev/null 2>&1; then
        difference=$((difference + 1))
    fi
done

media=$(awk -v s="$suma" -v n="$param4" 'BEGIN {printf "%.2f", s / n}')

if [ "$difference" -eq 0 ]; then
    echo "${param2},Dynamic,${param3},${media}" >> "$outCsvPath"
else
    echo "${param2},Dynamic,${param3},Diferente" >> "$outCsvPath"
    echo "Diferente"
fi

echo "Timp de executie mediu: $media"
echo ""