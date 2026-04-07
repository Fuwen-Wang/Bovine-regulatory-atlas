library(edgeR)
library(preprocessCore)
args <- commandArgs(trailingOnly = TRUE)
matrix <- args[1]
output_file <- args[2]

counts <- read.table(matrix, header=TRUE,check.names = F)
counts_matrix <- counts[,-c(1,2,3,4,5)]
header <- counts[,c(1,2,3,4,5)]
dge <- DGEList(counts=counts_matrix)
#cpm_matrix <- cpm(dge,log = TRUE,prior.count = 5)
cpm_matrix <- cpm(dge)
cpm_matrix_log <- log2(cpm_matrix+1)
cpm_matrix.quantiles <- normalize.quantiles(x=as.matrix(cpm_matrix_log),keep.names=T)
cpm_matrix.quantiles.rounded <- round(cpm_matrix.quantiles, 4)
cpm_combine_matrix <- cbind(header, cpm_matrix.quantiles.rounded)
write.table(cpm_combine_matrix, file=output_file, sep="\t", row.names=FALSE, quote=FALSE)
#cpm_combine_matrix <- cbind(header,cpm_matrix.quantiles)
#write.table(cpm_combine_matrix,output_file, sep = "\t",quote = F,row.names=F)
