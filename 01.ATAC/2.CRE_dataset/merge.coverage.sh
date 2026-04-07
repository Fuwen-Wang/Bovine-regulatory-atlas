###################################################################
# File Name: merge.sh
# Author: Fuwen Wang
# mail: wangfuwen2016@nwafu.edu.cn
# Created Time: Fri 21 Jun 2024 05:08:26 PM CST
#=============================================================
#!/bin/bash

FILES=($(cat $1))
OUTPUT_FILE="$2"

> "$OUTPUT_FILE"

awk 'BEGIN{OFS="\t"}{print $1, $2, $3, $4, $5}' "${FILES[0]}" > "$OUTPUT_FILE.tmp"

for ((i=0; i<${#FILES[@]}; i++)); do
    FILE="${FILES[i]}"
    awk '{for (i=6; i<=NF; i++) printf "%s%s", $i, (i==NF ? "\n" : "\t")}' "$FILE" > "$FILE.tmp"
    paste "$OUTPUT_FILE.tmp" "$FILE.tmp" > "$OUTPUT_FILE.tmp2" && mv "$OUTPUT_FILE.tmp2" "$OUTPUT_FILE.tmp"
    rm "$FILE.tmp"
done

mv "$OUTPUT_FILE.tmp" "$OUTPUT_FILE"

