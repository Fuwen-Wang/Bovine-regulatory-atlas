###################################################################
# File Name: 02.hic2matrix.sh
# Author: Fuwen Wang
# mail: wangfuwen2016@nwafu.edu.cn
# Created Time: Tue 26 Mar 2024 11:34:16 AM CST
#=============================================================
#!/bin/bash
java -jar juicer_tools.jar dump \
observed KR ${sample}.allValidPairs.hic $chr $chr \
BP $res -d ./01.matrix/${sample}_observed_KR_chr${chr}_${res}.matrix


