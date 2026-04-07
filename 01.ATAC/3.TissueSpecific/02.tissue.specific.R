library(TissueEnrich)
library(dplyr)
peak_matrix <- read.table("208.quantile.mean.tissue.txt",sep = "\t",header = T,check.names = F,row.names = 1)%>%
  select(-c("Undefined immune cells"))
# max(peak_matrix)
# min(peak_matrix)
se<-SummarizedExperiment(assays = SimpleList(as.matrix(peak_matrix)),
                         rowData = row.names(peak_matrix),colData = colnames(peak_matrix))

output<-teGeneRetrieval(se,foldChangeThreshold = 2,expressedGeneThreshold=1,maxNumberOfTissues = 7)

data_output <- assay(output)
data_output <- as.data.frame(data_output)
# table(data_output$Tissue)
table(data_output$Group)
write.table(data_output,file = "TissueEnrich_fc2_ex1_maxTiss7_208.txt",sep = "\t",quote = F,row.names =F)


summary <- data_output[, c(1, 3)] %>%
  distinct() %>%
  group_by(Group) %>%
  summarise(count = n()) %>% mutate(percent=count/sum(count))

###########################
colors <- c("#8B4513", "#68A180", "#FFC0CB","#FFA500","#0C4E8C", "#ED0E34")
names(colors) <- c("Expressed-In-All","Group-Enriched","Mixed","Not-Expressed","Tissue-Enhanced","Tissue-Enriched")

summary_table <- as.data.frame(table(data_output$Tissue, data_output$Group))
colnames(summary_table) <- c("Tissue", "Group", "PeakCount")
summary_table <- summary_table[!grepl("All", summary_table$Tissue), ]
# summary_table <- summary_table[!grepl("Group-Enriched", summary_table$Group), ]
summary_table <- summary_table %>% filter(PeakCount > 0)

p_TissueEnrich <- ggplot(summary_table, aes(x = reorder(Tissue,-PeakCount), y = PeakCount, fill = Group)) +
  geom_bar(stat = "identity") +
  # geom_text(aes(label = ifelse(PeakCount > 0, PeakCount, "")), 
  #           position = position_stack(vjust = 0.5), 
  #           size = 2) +
  theme_classic() +
  scale_fill_manual(values = colors) +
  labs(x = "",
       y = "CRE Number") +
  theme(axis.text.x = element_text(angle = 45, hjust = 1, colour = "black"),
        axis.text.y = element_text(colour = "black"))
p_TissueEnrich

ggsave("TissueEnrich.pdf",egg::set_panel_size(p_TissueEnrich, width=unit(5, "in"), 
                                                height=unit(4, "in")), width = 8, height =8, units = 'in')
#######################
# data_output <- read.table("TissueEnrich_fc2_ex1_maxTiss7_208.txt",header = T,sep = "\t")
tissuspecific <- data_output %>% 
  filter(Group %in% c("Tissue-Enhanced", "Group-Enriched","Tissue-Enriched"))


library(dplyr)
library(tidyr)
library(UpSetR)
library(tibble)

name=c("Tissue-Enhanced", "Group-Enriched","Tissue-Enriched")
for (type in name){
tissuspecific %>%
  distinct(Tissue, Gene, Group) %>%
  filter(Group == type) %>%
  mutate(value = 1) %>%
  pivot_wider(names_from = Tissue, values_from = value, values_fill = 0) %>%
    dplyr::select(-Group) %>%
  tibble::column_to_rownames("Gene") %>%
  upset(
    nsets = 23,
    nintersects = 50,
    order.by = "freq",
    mb.ratio = c(0.6, 0.4),
    number.angles = 0,
    point.size = 1,
    line.size = 0.5,
    matrix.color = "#ED0E34",
    sets.bar.color = "#0C4E8C",
    main.bar.color = "#8B4513",
    sets.x.label = "CRE number",
    text.scale = c(1, 1, 1, 1, 0.6, 0.5)
  ) %>%
  { pdf(paste0(type,".upset.pdf"), 8, 5); print(.); dev.off() }
}
############################

data_output <- read.table("TissueEnrich_fc2_ex1_maxTiss7_208.txt",header = T,sep = "\t")
filtered_data <- subset(data_output, Group %in% c("Tissue-Enriched","Tissue-Enhanced")) %>%
  group_by(Gene) %>%
  filter(n() == 1) %>%
  ungroup()
colnames(filtered_data) <- c("Pos","Tissue","Group")

filtered_data_output <- filtered_data %>%
  separate(col = Pos,into = c("chr","start","end"),sep = "_",remove = T) %>%
  as.data.frame() %>% write.table("Enriched.Enhanced.only1.peak.txt",sep = "\t",row.names = F,col.names = F,quote = F)


# colnames(filtered_data) <- c("Pos","Tissue","Group")
# cpm_matrix <- read.table("208.quantile.mean.tissue.txt",sep = "\t",header = T,check.names = F)
cpm_merged <- merge(filtered_data,cpm_matrix,by="Pos") #%>% arrange(Tissue)

cpm_merged <- cpm_merged %>%
  mutate(Tissue = factor(Tissue, levels = c("Thymus","Undefined immune cells","Lymph","Spleen","B cell","T/NK lineage","Granulocyte",
                                            "Monocyte","Kidney","Liver","Thyroid","Mammary","Central nervous system","Intestines",
                                            "Stomach","Testicle","Adipose tissue","Vessel","Lung","Skin","Heart","Muscle"))) %>% arrange(Tissue)

group <- read.table("group.txt",header = T,check.names = F,sep = "\t",row.names = 1)
colors_major <- list(
  "Adipose tissue" = "#708090",
  "Central nervous system" = "#0C4E8C",
  "Heart" = "#00FF28",
  "Intestines" = "#B22222",
  "Kidney" = "#FFC0CB",
  "Liver" = "#8B4513", 
  "Lung" = "#FFA500", 
  "Stomach" = "#FF6347",
  "Mammary" = "#7A0CAD",
  "Muscle" = "#0AC2A2",
  "Skin" = "#00BAFF", 
  "Testicle" = "#C0D988",
  "Thyroid" = "#C0C0C0", 
  "Vessel" = "#FF00FD",
  "Thymus"="#E9FF00",
  "Spleen"="red",
  "T/NK lineage" = "#68A180",
  "B cell" = "#E6D49F",
  "Monocyte" = "#D2691E",
  "Lymph" = "#CD6CFA",
  "Granulocyte" = "#E6B800",
  "Undefined immune cells" = "black"
)


ann_colors <- unlist(colors_major)
annotation_colors <- list(Tissue = ann_colors)
library(pheatmap)
cpm_merged<- cpm_merged%>%
  filter(Tissue!="Undefined immune cells")%>%select(-c("Undefined immune cells"))

pheatmap(cpm_merged[,-c(1,2,3)],
         #breaks = seq(0,50,by=1),
         scale = "row",
         clustering_method="ward.D2",
         legend = T,
         color = colorRampPalette(c("#0C4E8C", "white", "#A80000"))(10),
         #cellwidth = 20, cellheight = 20,
         border = FALSE,annotation_names_row=F,annotation_names_col=F,treeheight_col = 20,
         cluster_rows = FALSE, cluster_cols = T, show_rownames = FALSE, show_colnames = F,
         fontsize = 10, display_numbers = FALSE, number_color = "black",
         annotation_col = group, annotation_legend=F,
         #annotation_row = group, 
         annotation_colors = annotation_colors,
         filename = "heatmap.pdf",
         width = 10,height = 4
         )
