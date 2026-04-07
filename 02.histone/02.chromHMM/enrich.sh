###################################################################
# File Name: enrich.sh
# Author: Fuwen Wang
# mail: wangfuwen2016@nwafu.edu.cn
# Created Time: Mon 23 Jun 2025 04:37:40 PM CST
#=============================================================
#!/bin/bash
tissue=$1
repeat=$2
mkdir -p 02.repeat
java -Xmx60G -jar ChromHMM.jar OverlapEnrichment \
	../02.learnmodel/learnmodel_10/${tissue}_10_segments.bed.gz \
	${repeat}.rmsk.bed \
	${tissue}_10_${repeat}
