###################################################################
# File Name: MotifsHeatmap.sh
# Author: Fuwen Wang
# mail: wangfuwen2016@nwafu.edu.cn
# Created Time: Fri 26 Jul 2024 10:32:01 PM CST
#=============================================================
#!/bin/bash
annotatePeaks.pl Enriched.Enhanced.only1.peak.bed \
	~/reference/01.ARS-UCD1.2_Btau5.0.1Y/ARS-UCD1.2_Btau5.0.1Y.fa -cpu 4 -m tissue.top5.motif -nmotifs \
	-gtf ~/reference/09.ARS-UCD1.2.110.gff/ARS-UCD1.2.110.chr.gtf > tsCRE.motif.top5.motifs.txt