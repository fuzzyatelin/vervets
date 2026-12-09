## code to prepare `vervets` dataset goes here

#vervets_raw<- read.csv("~/Desktop/Vervet_Genomics/vervets_R/vervets_raw_06DEC26.csv", header = TRUE)

vervsource<-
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

vervsource$date<-lubridate::mdy(vervsource$date)

usethis::use_data(vervsource, overwrite = TRUE)
