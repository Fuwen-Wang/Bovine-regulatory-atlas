###################################################################
# File Name: 01.make_conf.sh
# Author: Fuwen Wang
# mail: wangfuwen2016@nwafu.edu.cn
# Created Time: Sun 14 Sep 2025 02:59:21 PM CST
#=============================================================
#!/bin/bash
mkdir -p config
for i in `cat list`
do
mkdir -p 03.output/${i}
echo "#Set to current working directory by default
Outdir:~/04.hic/05.cHiC/03.output/${i}

#Number of threads to use
Threads: 20

#Suppress progress updates (0: off, 1: on)
Quiet:0

#Retain intermediate pipeline files (0: off, 1: on)
Keep:1

#Compress outputfiles (0: off, 1: on)
Zip:1

#Path to the alignment program (Bowtie or Bowtie2)
#Remember to include the executable Bowtie/Bowtie2 filename.
#Note: ensure you specify the correct aligner i.e. Bowtie when
#using Bowtie indices, or Bowtie2 when using Bowtie2 indices.
#In the example below Bowtie2 is specified.
Bowtie2: ~/software/bowtie2-2.4.5-linux-x86_64/bowtie2

#Path to the reference genome indices
#Remember to include the basename of the genome indices
Index: ~/reference/02.ARS-UCD1.2/ARS-UCD1.2.fa

#Path to the genome digest file produced by hicup_digester
Digest: ~/reference/02.ARS-UCD1.2/Digest_ARS_UCD1_2_DpnII_None_14-21-12_14-09-2025.txt

#FASTQ format (valid formats: 'Sanger', 'Solexa_Illumina_1.0', 'Illumina_1.3' or 'Illumina_1.5')
#If not specified, HiCUP will try to determine the format automatically by analysing
#one of the FASTQ files. All input FASTQ will assumed to be in this format
Format: Sanger

#Maximum di-tag length (optional parameter)
Longest: 700

#Minimum di-tag length (optional parameter)
Shortest: 50

#FASTQ files to be analysed, placing paired files on adjacent lines
~/04.hic/05.cHiC/02.trim/${i}.clean.R1.fq.gz
~/02.trim/${i}.clean.R2.fq.gz" > config/hicup_${i}.conf
done
