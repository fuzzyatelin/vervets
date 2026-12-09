## code to prepare `vervets` dataset goes here

#vervets_raw<- read.csv("~/Desktop/Vervet_Genomics/vervets_R/vervets_raw_06DEC26.csv", header = TRUE)

vervets<-
  vervets_raw %>%
  dplyr::select(animal_id,retrap,sex,dental_age,age_chron_est,taxon,collection,group,region,
                country,date,long,lat,elevation,mass_kg,body_length,vervmorph,turner18,
                turner97,gagnon22,svardal17,jasinska20mb,wgs,wgs_coverage,svardal17_sra_sampleid,
                svardal17_sra_bioproject,svardal17_srr_accession,jasinska20_mims_sampleid_fecal,
                jasinska20_mims_sampleid_vaginal,jasinska20_mims_sampleid_penile,
                jasinska20_mims_sampleid_rectal,jasinska20_sra_bioproject,jasinska20_sra_accession,
                paxdna,dna_3ug,dna_30ug,paxrna,plasma,serum,serum_clot,plasma_clot,
                pbmc,buffy_coat,csf,csf_rating,tissue_ear,tissue_thigh,tissue_earnotch,
                fibroblast_cell_line,rectal_swab,vaginal_swab,penile_swab,buccal_swab,
                tongue_swab,nasal_swab,feces_sterile,feces_ground,urine,hair_cort,
                hair_trudy,isocodestix,dbs,videos_trap_behavior,videos_trap_num,
                pic_body,pic_face,pic_genitalia,pic_belly,siv_typed,stlv_typed,siv_status,
                loudon14isotopes,fourie15haircort,jasinska_rnaseq,jasinska_cytokines,
                jasinska_mb_fecal,jasinska_mb_penile,jasinska_mb_rectal,jasinska_mb_vaginal,
                schmitt_xray,schmitt_hormones,schmitt_msats,samples_available,
                samples_accessioned) %>%
  dplyr::mutate_at(c(1:10,17:23,25:84),list(~factor(.)))

vervets$date<-lubridate::mdy(vervets$date)

usethis::use_data(vervets, overwrite = TRUE)


vervets$retrap<-as.factor(vervets$retrap)
vervets$dental_age<-as.factor(vervets$dental_age)
vervets$age_chron_est<-as.factor(vervets$age_chron_est)
vervets$date<-lubridate::mdy(vervets$date)
vervets$site<-as.character(vervets$site)
vervets$group<-as.character(vervets$group)
vervets$vervmorph<-as.factor(vervets$vervmorph)
vervets$turner18<-as.factor(vervets$turner18)
vervets$gagnon22<-as.factor(vervets$gagnon22)
vervets$svardal17<-as.factor(vervets$svardal17)
vervets$jasinska20mb<-as.factor(vervets$jasinska20mb)
vervets$morph_comments<-as.character(vervets$morph_comments)
vervets$wgs<-as.factor(vervets$wgs)
vervets$paxdna<-as.factor(vervets$paxdna)
vervets$dna_3ug<-as.factor(vervets$dna_3ug)
vervets$dna_30ug<-as.factor(vervets$dna_30ug)
vervets$paxrna<-as.factor(vervets$paxrna)
vervets$plasma<-as.factor(vervets$plasma)
vervets$serum<-as.factor(vervets$serum)
vervets$serum_clot<-as.factor(vervets$serum_clot)
vervets$plasma_clot<-as.factor(vervets$plasma_clot)
vervets$pbmc<-as.factor(vervets$pbmc)
vervets$buffy_coat<-as.factor(vervets$buffy_coat)
vervets$csf<-as.factor(vervets$csf)
vervets$tissue_ear<-as.factor(vervets$tissue_ear)
vervets$tissue_thigh<-as.factor(vervets$tissue_thigh)
vervets$tissue_earnotch<-as.factor(vervets$tissue_earnotch)
vervets$fibroblast_cell_line<-as.factor(vervets$fibroblast_cell_line)
vervets$urine<-as.factor(vervets$urine)
vervets$hair_cort<-as.factor(vervets$hair_cort)
vervets$hair_trudy<-as.factor(vervets$hair_trudy)
vervets$isocodestix<-as.factor(vervets$isocodestix)
vervets$dbs<-as.factor(vervets$dbs)
vervets$videos_trap_behavior<-as.factor(vervets$videos_trap_behavior)
vervets$videos_trap_num<-as.factor(vervets$videos_trap_num)
vervets$pic_body<-as.factor(vervets$pic_body)
vervets$pic_face<-as.factor(vervets$pic_face)
vervets$pic_genitalia<-as.factor(vervets$pic_genitalia)
vervets$pic_belly<-as.factor(vervets$pic_belly)
vervets$loudon14isotopes<-as.factor(vervets$loudon14isotopes)
vervets$fourie15haircort<-as.factor(vervets$fourie15haircort)
vervets$jasinska_rnaseq<-as.factor(vervets$jasinska_rnaseq)
vervets$jasinska_cytokines<-as.factor(vervets$jasinska_cytokines)
vervets$jasinska_mb_fecal<-as.factor(vervets$jasinska_mb_fecal)
vervets$jasinska_mb_penile<-as.factor(vervets$jasinska_mb_penile)
vervets$jasinska_mb_rectal<-as.factor(vervets$jasinska_mb_rectal)
vervets$jasinska_mb_vaginal<-as.factor(vervets$jasinska_mb_vaginal)
vervets$schmitt_xray<-as.factor(vervets$schmitt_xray)
vervets$schmitt_hormones<-as.factor(vervets$schmitt_hormones)
vervets$schmitt_msats<-as.factor(vervets$schmitt_msats)
vervets$samples_available<-as.factor(vervets$samples_available)
vervets$samples_accessioned<-as.factor(vervets$samples_accessioned)

usethis::use_data(vervets, overwrite = TRUE)
