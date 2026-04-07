###################################################################
# File Name: bam2chicago.sh
# Author: Fuwen Wang
# mail: wangfuwen2016@nwafu.edu.cn
# Created Time: Wed 24 Sep 2025 09:54:07 AM CST
#=============================================================
#!/bin/bash
sample=$1
/storage/public/home/2022060229/software/chicago/chicagoTools/bam2chicago_V02.sh  --bamfile ../03.output/${sample}/${sample}.clean.R1_2.hicup.bam --baitmap designDir/Digest_Bos_MboI.baitmap --rmap designDir/Digest_Bos_MboI.rmap --outname ${sample}
