###################################################################
# File Name: findMotifsGenome.sh
# Author: Fuwen Wang
# mail: wangfuwen2016@nwafu.edu.cn
# Created Time: Fri 26 Jul 2024 10:32:01 PM CST
#=============================================================
#!/bin/bash
source /storage/public/apps/software/conda/Miniconda3-py310_23.3.1-0/bin/activate homer
tissue=$1
mkdir -p $tissue.output
findMotifsGenome.pl $tissue.peak.txt /storage/public/home/2022060229/reference/01.ARS-UCD1.2_Btau5.0.1Y/ARS-UCD1.2_Btau5.0.1Y.fa \
	$tissue.output -p 4 -nomotif -size given
