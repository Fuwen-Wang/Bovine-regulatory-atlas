library(Chicago)
library(readr)
setwd("/mnt/Data02/wangfuwen/05.CHiC/02.individual")
setDTthreads(threads = 30)
DataPath <- "/mnt/Data02/wangfuwen/05.CHiC/input.file"
DesignDir <- file.path("/mnt/Data02/wangfuwen/05.CHiC", "designDir")
settingsFile <- file.path("/mnt/Data02/wangfuwen/05.CHiC","Chicago_weight_settings.txt")

all_files <- list.files(
  path = DataPath,
  pattern = "\\.chinput$",
  recursive = TRUE,
  full.names = TRUE)

tissue.list <- c("LDM_TT2","LDM_TT3-2", "liver_TT2","liver_TT3-2", "spleen_TT1", "spleen_TT3","thyroid_TT2","thyroid_TT3-2")

for (tissue in tissue.list){

chinput_path <- all_files[grep(paste0(DataPath, "/",tissue), all_files)]


cd <- setExperiment(designDir = DesignDir, settingsFile = settingsFile)
cd <- readAndMerge(files=chinput_path, cd=cd,normalise=T,mergeMethod="mean")

cd <- chicagoPipeline(cd,outprefix=tissue)

dir.create(paste0("out.",tissue),recursive = T)
write_rds(cd,paste0("./out.",tissue,"/",tissue,"_Chicago.rds"))
cd <- read_rds(paste0("./out.",tissue,"/",tissue,"_Chicago.rds"))
for (cutoff in 4:5){
  exportResults(cd,file.path(paste0("./out.",tissue), paste0(tissue,".cutoff.",cutoff)),cutoff = cutoff)
}
}


###########
for (tissue in tissue.list){
  cd <- read_rds(paste0("./out.",tissue,"/",tissue,"_Chicago.rds"))
  exportResults(cd,file.path(paste0("./out.",tissue), paste0(tissue,".cutoff.4.PEI")),cutoff = 4,b2bcutoff =(max(cd@x$score)+1))
}


#####

library(Chicago)
library(readr)
setwd("/mnt/Data02/wangfuwen/05.CHiC/01.merged/")
setDTthreads(threads = 30)
DataPath <- "/mnt/Data02/wangfuwen/05.CHiC/input.file"
DesignDir <- file.path("/mnt/Data02/wangfuwen/05.CHiC", "designDir")
settingsFile <- file.path("/mnt/Data02/wangfuwen/05.CHiC","Chicago_weight_settings.txt")

all_files <- list.files(  
  path = DataPath,  
  pattern = "\\.chinput$", 
  recursive = TRUE,  
  full.names = TRUE)  

# tissue.list <- c("LDM_TT2","LDM_TT3", "liver_TT2","liver_TT3", "spleen_TT1", "spleen_TT3","thyroid_TT2","thyroid_TT3")
tissue.list <- c("spleen_TT1", "spleen_TT3")
tissue <- "spleen.merged"
chinput_path <- all_files[grepl(pattern = paste0("^", file.path(DataPath, paste(tissue.list, collapse = "|"))),x = all_files)]
  
cd <- setExperiment(designDir = DesignDir, settingsFile = settingsFile)
cd <- readAndMerge(files=chinput_path, cd=cd,normalise=T)
cd <- chicagoPipeline(cd,outprefix=tissue)
  
dir.create(paste0("out.",tissue),recursive = T)
write_rds(cd,paste0("./out.",tissue,"/",tissue,"_Chicago.rds"))
# cd <- read_rds(paste0("./out.",tissue,"/",tissue,"_Chicago.rds"))

for (cutoff in 4:5){
  exportResults(cd,file.path(paste0("./out.",tissue), paste0(tissue,".cutoff.",cutoff)),cutoff = cutoff)
}


