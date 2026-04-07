###################################################################
# File Name: createIterativeOverlapPeakSet.sh
# Author: Fuwen Wang
# mail: wangfuwen2016@nwafu.edu.cn
# Created Time: Mon 28 Oct 2024 05:37:52 PM CST
#=============================================================
#!/bin/bash
mkdir -p output
Rscript /storage/public/home/2022060229/script/ATAC/createIterativeOverlapPeakSet.R \
	--metadata metadata.txt \
	--macs2dir /path/to/summits.bed/ \
	--outdir output/ \
	--suffix _summits.addchr.bed \
	--genome bosTau9 \
	--blacklist data.bed \
	--spm 5 \
	--rule 2 \
	--extend 250
less output/All_Samples.fwp.filter.non_overlapping.bed | sed "s/^chr//g" | cut -f 1-5 > All_Samples.fwp.filter.non_overlapping.final.bed
