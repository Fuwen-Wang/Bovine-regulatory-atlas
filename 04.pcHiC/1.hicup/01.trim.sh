###################################################################
# File Name: trim.sh
# Author: Fuwen Wang
# mail: wangfuwen2016@nwafu.edu.cn
# Created Time: Thu 18 Sep 2025 08:59:09 PM CST
#=============================================================
#!/bin/bash
sample=$1
mkdir -p 02.trim


fastp -i ~/Rawdata/${sample}_R1.fq.gz \
	-I ~/Rawdata/${sample}_R2.fq.gz \
	--thread 6 \
	-q 30 -l 30 \
	-j 02.trim/${sample}.jason \
	-h 02.trim/${sample}.html \
	-o 02.trim/${sample}.clean.R1.fq.gz \
	-O 02.trim/${sample}.clean.R2.fq.gz
