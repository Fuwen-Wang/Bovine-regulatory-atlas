###trim
trim_galore --path_to_cutadapt /path/to/cutadapt \
	--phred33 \
	--stringency 3 \
	--length 20 \
	-j 8 \
	-e 0.1 -q 30 \
	--paired $fastq/${sample}_1.fq.gz $fastq/${sample}_2.fq.gz \
	--fastqc --gzip \
	-o $trim

##mapping
bowtie2 -p 8 -X 2000 -q \
	--very-sensitive \
	-x /path/to/ARS-UCD1.2_Btau5.0.1Y.fa \
	-1 $trim/${sample}_1_val_1.fq.gz -2 $trim/${sample}_2_val_2.fq.gz 2> 03.bam/bowtie2.log/${sample}.bowtie2.log | samtools sort -@ 8 -O bam -o ${bam}/01.raw/${sample}.sort.bam

##sort
samtools index -@ 8 ${bam}/01.raw/${sample}.sort.bam

##MT
sh /path/to/Calculate.MT.percentage.sh ${bam}/01.raw/${sample}.sort.bam ${bam}/mtDNA.percentage/mtDNA.${sample}.txt

###rm MT reads
samtools idxstats -@ 8 ${bam}/01.raw/${sample}.sort.bam | cut -f 1 | grep -v -P "^MT$" | xargs samtools view ${bam}/01.raw/${sample}.sort.bam -@ 8 -b > ${bam}/01.raw/${sample}.sort.rmMT.bam

###rm dup
java -Xmx50g -XX:ParallelGCThreads=8 -Djava.io.tmpdir=/path/to/temp -jar $picard MarkDuplicates \
	--INPUT ${bam}/01.raw/${sample}.sort.rmMT.bam \
	--OUTPUT ${bam}/01.raw/${sample}.sort.rmMT.dedup.bam \
	--METRICS_FILE ${bam}/picard.log/${sample}_picard.log \
	--CREATE_INDEX true \
	--REMOVE_DUPLICATES true  \
	--ASSUME_SORTED true \
	--VALIDATION_STRINGENCY LENIENT

###filter bam
samtools view -F 1804 -f 2 -@8 -b -q 30 ${bam}/01.raw/${sample}.sort.rmMT.dedup.bam  > ${bam}/02.filter/${sample}.filter.bam
samtools index -@8 ${bam}/02.filter/${sample}.filter.bam


####ATAC shift
alignmentSieve -p 8 --ATACshift --bam ${bam}/02.filter/${sample}.filter.bam \
	-o ${bam}/03.shift/${sample}.filter.shift.bam

###the bam file needs to be sorted again
samtools sort -@ 8 -O bam -o ${bam}/03.shift/${sample}.filter.shift.sort.bam ${bam}/03.shift/${sample}.filter.shift.bam
samtools index -@ 8 ${bam}/03.shift/${sample}.filter.shift.sort.bam

######call peak
mkdir -p 04.macs2
macs2 callpeak \
        -t 03.bam/03.shift/${sample}.filter.shift.sort.bam \
        -f BAMPE --shift -75 --extsize 150 --nomodel --keep-dup all \
        -g 2794050496 -n ${sample} --call-summit --nolambda \
        -q 0.01 --outdir 04.macs2/

#####cal_fragment
java -Xmx32G -Djava.io.tmpdir=/path/to/temp -jar $picard CollectInsertSizeMetrics \
 -I ${bam}/03.shift/${sample}.filter.shift.sort.bam \
 -O ${sample}.filter.fraglen.stats \
 -H ${sample}.filter.fraglen.pdf -M 0.5


 #####merge fragment
 python merge.CollectInsertSizeMetrics.py stats.list.txt merge.filter.fraglen.stats.txt


 ### FRiP score
total_reads=$(samtools view -c ${bam}/${sample}.filter.shift.sort.bam)
reads_in_peaks=$(bedtools sort -i ${peak}/${sample}_peaks.narrowPeak | bedtools merge -i stdin \
	| bedtools intersect -u -nonamecheck -a ${bam}/${sample}.filter.shift.sort.bam -b stdin -ubam | samtools view -c)
FRiP=$(awk "BEGIN {print $reads_in_peaks / $total_reads}")
echo -e "${sample}\t${FRiP}" >> ${output}.txt


###########TSS enrichment score
python2 ~/encode/encode_lib_common.py
python2 ~/encode/encode_lib_genomic.py
python2 ~/encode/encode_lib_log_parser.py
python2 ~/ncode/encode_task_tss_enrich.py \
	--read-len 147 \
	--nodup-bam /path/to/${sample}.filter.shift.sort.bam \
	--chrsz /path/to/ARSUCD1.2.sizes \
	--tss /path/to/ARS-UCD1.2.110.ensembl.PCG.TSS.bed \
	--out-dir ./