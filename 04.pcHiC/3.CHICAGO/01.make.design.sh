###################################################################
# File Name: make.design.sh
# Author: Fuwen Wang
# mail: wangfuwen2016@nwafu.edu.cn
# Created Time: Tue 23 Sep 2025 09:06:41 PM CST
#=============================================================
#!/bin/bash
python ~/script/replace_ens_with_genename.py \
bait_densign/Digest_Bos_MboI.baitmap \
/storage/public/home/2022060229/reference/09.ARS-UCD1.2.110.gff/ensembl2genes_name.txt \
./designDir/Digest_Bos_MboI.baitmap

cp -r bait_densign/Digest_Bos_MboI.rmap designDir/

python /storage/public/home/2022060229/software/chicago/chicagoTools/makeDesignFiles_py3.py \
	--designDir=./designDir/ \
	--rmapfile=./designDir/Digest_Bos_MboI.rmap \
	--baitmapfile=./designDir/Digest_Bos_MboI.baitmap \
	--outfilePrefix=Digest_Bos_MboI \
	--minFragLen=75 \
	--maxFragLen=1200 \
	--maxLBrownEst=75000 \
	--binsize=1500
