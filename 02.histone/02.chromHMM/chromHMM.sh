###################################################################
# File Name: chromHMM.sh
# Author: Fuwen Wang
# mail: wangfuwen2016@nwafu.edu.cn
# Created Time: Fri 14 Jun 2024 02:21:30 PM CST
#=============================================================
#!/bin/bash
######rmCTCF
mkdir -p 01.BinarizeBam
java -mx60G -jar ChromHMM.jar BinarizeBed \
	-peaks -p 6 -b 200 -gzip ~/reference/02.ARS-UCD1.2/ARS-UCD1.2.size \
       01.narrowPeak/ metadata_peak.txt 01.BinarizeBam

mkdir -p 02.learnmodel
for state in {2..20}
do
mkdir -p 02.learnmodel/learnmodel_${state}
java -mx60G -jar ChromHMM.jar LearnModel \
       -gzip -p 6 01.BinarizeBam/ 02.learnmodel/learnmodel_${state} ${state} bosTau9
done

for i in {2..20}
do 
java -Xmx60G -jar ChromHMM.jar CompareModels learnmodel_20_rmCTCF_tissue/emissions_20_tissue.txt \
	learnmodel_${i}_rmCTCF_tissue \
	04_Compare/compare_ref20_w${i}
done
