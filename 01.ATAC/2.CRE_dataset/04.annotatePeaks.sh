module purge
module load homer-4.11
annotatePeaks.pl All_Samples.fwp.filter.non_overlapping.final.bed \
	~/reference/01.ARS-UCD1.2_Btau5.0.1Y/ARS-UCD1.2_Btau5.0.1Y.fa -cpu 2 -CpG  \
	-gtf ~/reference/09.ARS-UCD1.2.110.gff/ARS-UCD1.2.110.chr.gtf > All_Samples.fwp.filter.non_overlapping.final.annotation.bed

