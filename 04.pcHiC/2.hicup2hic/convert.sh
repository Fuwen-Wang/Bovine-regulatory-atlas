###################################################################
# File Name: convert.sh
# Author: Fuwen Wang
# mail: wangfuwen2016@nwafu.edu.cn
# Created Time: Mon 22 Sep 2025 10:41:12 AM CST
#=============================================================
#!/bin/bash

~/software/HiCUP-0.9.2/Conversion/hicup2juicer --digest ~/reference/02.ARS-UCD1.2/Digest_ARS_UCD1_2_DpnII_None_14-21-12_14-09-2025.txt --zip --useMid /storage/public/home/2022060229/04.hic/05.cHiC/03.output/merged/${sample}.clean.R1_2.hicup.bam


java -jar juicer_tools.jar pre -q 30 \
	-f ~/reference/02.ARS-UCD1.2/ARS1.2_resfrag.juicebox \
	-r 1000,5000,10000,20000,100000 -j 8 -k KR -d \
	~/04.hic/05.cHiC/03.output/${sample}/${sample}.clean.R1_2.hicup.bam.prejuicer.gz \
	${sample}.hic \
	~/reference/02.ARS-UCD1.2/ARS-UCD1.2.size
