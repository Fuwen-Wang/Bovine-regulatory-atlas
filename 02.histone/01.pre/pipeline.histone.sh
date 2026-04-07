trim_galore --path_to_cutadapt /path/to/cutadapt \
      --phred33 \
      --stringency 3 \
      --length 20 \
	-j 6 \
      -e 0.1 -q 30 \
      --paired 01.fq/${sample}_1.fastq.gz 01.fq/${sample}_2.fastq.gz \
      --fastqc --gzip \
      -o 02.trim 

bowtie2 --end-to-end --very-sensitive \
	--no-mixed --no-discordant -I 10 -X 700 -p 6 \
	-x ~/reference/01.ARS-UCD1.2_Btau5.0.1Y/ARS-UCD1.2_Btau5.0.1Y.fa \
	-1 02.trim/${sample}_1_val_1.fq.gz -2 02.trim/${sample}_2_val_2.fq.gz 2> 03.bam/bowtie2.log/${sample}.bowtie2.log | samtools sort -@ 6 --write-index -O bam -o 03.bam/01.raw/${sample}.sort.bam


samtools idxstats -@ 6 03.bam/01.raw/${sample}.sort.bam | cut -f 1 | grep -v -P "^MT$" | xargs samtools view 03.bam/01.raw/${sample}.sort.bam -@ 6 -b > 03.bam/01.raw/${sample}.sort.rmMT.bam


java -Xmx50g -XX:ParallelGCThreads=6 -Djava.io.tmpdir=~/temp -jar $picard MarkDuplicates \
      --INPUT 03.bam/01.raw/${sample}.sort.rmMT.bam \
      --OUTPUT 03.bam/01.raw/${sample}.sort.rmMT.dedup.bam \
      --METRICS_FILE 03.bam/picard.log/${sample}_picard.log \
      --CREATE_INDEX true \
      --REMOVE_DUPLICATES true \
      --ASSUME_SORTED true \
      --VALIDATION_STRINGENCY LENIENT


samtools view -F 1804 -f 2 -@6 -b -q 30 03.bam/01.raw/${sample}.sort.rmMT.dedup.bam  > 03.bam/02.filter/${sample}.sort.rmMT.dedup.filter.bam
samtools index -@6 03.bam/02.filter/${sample}.sort.rmMT.dedup.filter.bam


macs2 callpeak \
        -t ~/03.bam/02.filter/${sample}.sort.rmMT.dedup.filter.bam \
        -f BAMPE --keep-dup all --call-summit \
        -g 2794050496 -n ${sample} \
        -q 0.01 --outdir 04.macs2/narrow

macs2 callpeak \
        -t ~/03.bam/02.filter/${sample}.sort.rmMT.dedup.filter.bam \
        -f BAMPE --keep-dup all --broad \
        -g 2794050496 -n ${sample} \
        -q 0.01 --outdir 04.macs2/broad

