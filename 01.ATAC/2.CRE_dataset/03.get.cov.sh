###################################################################
# File Name: 04.get.cov.sh
# Author: Fuwen Wang
# mail: wangfuwen2016@nwafu.edu.cn
# Created Time: Sat 08 Jun 2024 10:39:12 PM CST
#=============================================================
#!/bin/bash
# usage:./calculate_coverage.sh bam_list.txt regions.bed output.txt

BAM_LIST=$1
BED=$2
OUTPUT=$3

header="chr\tstart\tend\tname\tscore"
for bam in $(cat $BAM_LIST); do
    sample_name=$(basename $bam .filter.shift.sort.bam)
    header="$header\t$sample_name"
done

echo -e $header > $OUTPUT

bedtools multicov -bams $(cat $BAM_LIST | tr '\n' ' ') -bed $BED >> $OUTPUT
#bedtools multicov -f 0.5 -bams $BAM_LIST -bed $BED >> $OUTPUT
