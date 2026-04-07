###################################################################
# File Name: Calculate.MT.percentage.sh
# Author: Fuwen Wang
# mail: wangfuwen2016@nwafu.edu.cn
# Created Time: Fri 03 May 2024 08:07:37 PM CST
#=============================================================
#!/bin/bash
## Usage: ./script.sh atacseq.bam

## check index:
if [[ ! -e ${1}.bai ]];
  then
  echo '[INFO]: File does not seem to be indexed. Indexing now:'
  samtools index $i
  fi

## Calculate %mtDNA:
mtReads=$(samtools idxstats $1 | grep 'MT' | cut -f 3)
totalReads=$(samtools idxstats $1 | awk '{SUM += $3} END {print SUM}')

echo -e "$(basename $1)""\t"$(bc <<< "scale=2;100*$mtReads/$totalReads")'%' > $2
