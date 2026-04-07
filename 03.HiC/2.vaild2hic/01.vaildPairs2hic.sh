###################################################################
# File Name: awk.sh
# Author: Fuwen Wang
# mail: wangfuwen2016@nwafu.edu.cn
# Created Time: Tue 02 Jan 2024 03:47:21 PM CST
#=============================================================
#!/bin/bash

awk 'BEGIN{OFS="\t"; prev_chr=""}$1!=prev{print ""; prev=$1; printf "%s\t", $1; printf "%s\t", $3} $1==prev{printf "%s\t",$3}END{print ""}' \
/storage/public/home/2022060229/reference/02.ARS-UCD1.2/ARS_MboI.bed | sed "s/\t\n/\n/" | sed "/^$/d" > /storage/public/home/2022060229/reference/02.ARS-UCD1.2/ARS1.2_resfrag.juicebox

#allvalidpairs 2 Medium format
awk '{$4=$4!="+"; $7=$7!="+"; \
n1=split($9, frag1, "_"); n2=split($10, frag2, "_"); } \
$2<=$5{print $1, $4, $2, $3, frag1[n1], $7, $5, $6, frag2[n2], $11, $12 } \
$5<$2{ print $1, $7, $5, $6, frag2[n2], $4, $2, $3, frag1[n1], $12, $11}' \
$path/${sample}.allValidPairs | \
LANG=C sort -T $temp -k3,3d -k7,7d -S 80% --parallel=6 > ${sample}.MediumFormat.ValidPairs

##to .hic
java -jar uicer_tools.jar pre -q 30 \
	-f ~/reference/02.ARS-UCD1.2/ARS1.2_resfrag.juicebox \
	-r 5000,10000,20000,40000,100000 -j 8 -k KR -d \
	${sample}.MediumFormat.ValidPairs \
	${sample}.allValidPairs.hic \
	~/reference/02.ARS-UCD1.2/ARS-UCD1.2.size
