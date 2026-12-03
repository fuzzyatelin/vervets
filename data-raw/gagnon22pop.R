## code to prepare `gagnon22pop` dataset goes here

#svardal17pop<-read.table("~/Desktop/Vervet_Genomics/vervets_R/vervet.population.panel",sep = "\t",header = T,stringsAsFactors = TRUE)

gagnon22pop<-dplyr::filter(svardal17pop,taxon=="pygerythrus" | taxon == "hilgerti" | taxon == "cynosuros")

usethis::use_data(gagnon22pop, overwrite = TRUE)
