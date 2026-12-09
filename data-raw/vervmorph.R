## code to prepare `vervmorph` dataset goes here

#vervmorph is derived directly from the comprehensive raw vervet_raw datasheet, and should be updated from that source directly when novel data are added.

#vervmorph<-read.csv("~/Desktop/Vervet_Genomics/vervets_R/vervets_raw_06DEC26.csv",header=T)

vervmorph<-
  vervmorph %>%
  dplyr::filter(vervmorph == "1") %>%
  dplyr::select(animal_id,retrap,sex,dental_age,age_chron_est,taxon,collection,group,region,
         country,date,mass_kg,body_length,head_tape,tail,upper_arm,lower_arm,hand,
         upper_leg,lower_leg,foot,body_breadth,chest_girth,head_length,head_breadth,
         head_height,shoulder_breadth,biiliac_breadth,knee_breadth,elbow_breadth,
         waist_circumference,upper_arm_circumference,thigh_circumference,sternal_notch_to_pubic_symphysis,
         canine_length,secondigit_left,fourthdigit_left,secondigit_right,fourthdigit_right,
         sf_subscap,sf_aboveumbil,sf_belowumbil,sf_midbiceps,sf_suprailiac,testis_volume,
         penis_length,parity_status,morph_comments,bmi,measurer,long,lat,elevation,
         agri,humfood,rubbish,provision,humact,hi_index,hi_group) %>%
  dplyr::mutate_at(c(1:10,47,50,54:60),list(~factor(.)))

vervmorph$date<-lubridate::mdy(vervmorph$date)

usethis::use_data(vervmorph, overwrite = TRUE)
