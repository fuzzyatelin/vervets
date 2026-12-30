#' Worldwide savanna monkey (\emph{Chlorocebus} spp.) body measures
#'
#' A subset of the IVRC morphometic data documenting mass, body, and limb segment lengths for over 2,400 wild and captive vervet monkeys.
#'
#' The `turner18` and `turner97` datasets contain the same data but are subsetted to only contain those individual monkeys and columns unique to those analyses for replication purposes.
#'
#' @format A data frame with 2,436 rows and 60 variables:
#' \describe{
#'   \item{animal_id}{
#'  Animal IDs are unique IDs given to each sampled savanna monkey.
#'
#'  To avoid replication of numbers, samples collected in Ethiopia in the 1970s and in South Africa prior to 2009 were given a prefix ("TT", for Trudy Turner). In those samples, population/group membership is delineated by the letter(s), with unique numbers for each individual within a given population/group.
#'
#'  Subsequent collections in Kenya in the 1970s use the naming convention 'V' for vervet, 'K' for Kenya, 'A:D' for population, and then numbers 'XXXX', which are unique for each monkey.
#'
#'  Collections by UCLA and afterwards use the naming convention 'V' for vervet, 'WW' a one-or-two-letter code indicating nation of origin, 'X' a one-letter code indicating a unique trapping location or population within country, and 'YZZZ' being a unique number assigned to each monkey wherein 'Y' is generally an indicator of a unique social group within a given trapping location.
#'
#'  Monkey IDs from the St. Kitts Biomedical Research Foundation are prefaced with 'SKBRF' and followed by that monkey's colony ID from the Foundation, and wild-trapped monkeys from St. Kitts & Nevis are prefaced by 'VWP' and followed by a number '0:1' indicating island of origin, and then a unique number 'XXXX' assigned to each monkey.}
#'    \item{retrap}{Indicator regarding whether the record indicates an initial trapping event \code{0}, or a re-trapping of an already-recorded individual \code{1}. If only one record is required for each individual, we recommend filtering to include only \code{0}.}
#'    \item{sex}{Sex as estimated by genital inspection and/or presence of secondary sexual characteristics.}
#'    \item{dental_age}{Dental age category as estimated by eruption status of permanent adult dentition. See Table 2 in Turner et al., 2018 for a clear outline of which teeth indicate which age category.}
#'    \item{age_chron_est}{Estimated age, in months, based on mean estimated time of eruption for indicator teeth. See Table 2 in Turner et al., 2018 for associated ranges.}
#'    \item{taxon}{Currently accepted species or subspecies status, based on Groves 2001. These taxa are in dispute, and may be updated in subsequent package versions.}
#'    \item{collection}{An indicator regarding the funded collection period during which an animal was sampled.}
#'    \item{group}{Distinct social group individual animals are estimated to be a member of during time of collection.}
#'    \item{region}{This is a regional indicator midway between country and group. These may be based on geo-political divisions or rougher regional divisions based on local ecogeographic variation.}
#'    \item{country}{Country in which each monkey was trapped.}
#'    \item{date}{Date on which the monkey was trapped.}
#'    \item{mass_kg}{Body mass in kilograms as collected using a hanging or digital scale.}
#'    \item{body_length}{Body length in centimeters as measured using a tape measure from external occipital protuberance to the base of the tail.}
#'    \item{head_tape}{Sagittal head length as measured using a tape measure from glabella to opisthocranion.}
#'    \item{tail}{Tail length as measured using a tape measure from most prominent superior vertebra at cranial base of tail to caudal tip of tail. Note that tails are commonly wounded and may eventually break off at the wound site, leading to an artifically short length; broken tailes are usually either noted in the Comments.}
#'    \item{upper_arm}{Upper arm length in centimeters as measured using a tape measure from the middle of the proximal humerus to the proximal tip of the ulna.}
#'    \item{lower_arm}{Lower arm length in centimeters as measured using a tape measure from the proximal tip of the ulna to the distal tip of the ulna.}
#'    \item{hand}{Palmar hand length as measured using a tape measure from wrist to the tip of the third digit.}
#'    \item{upper_leg}{Upper leg length in centimeters as measured using a tape measure from the proximal tip of the greater trochanter of the femur to the lateral edge of the patella with knee fully bent.}
#'    \item{lower_leg}{Lower leg length in centimeters as measured using a tape measure from the upper bound of the distal femur at the knee to the edge of the foot.}
#'    \item{foot}{Foot length in centimeters as measured using a tape measure from the posterior-most edge of the palmar surface to the distal-most tip of the third phalanx.}
#'    \item{body_breadth}{Body breadth in centimeters as measured using a tape measure from the tip of the right third digit to tip of the left third digit with arms fully extended while supine}
#'    \item{chest_girth}{Maximum chest girth in centimeters as measured using a tape measure.}
#'    \item{head_length}{Sagittal head length in centimeters as measured using a spreading/outside calipers from glabella to opisthocranion.}
#'    \item{head_breadth}{Coronal head breadth in centimeters as measured using a spreading/outside calipers from euryon to euryon.}
#'    \item{head_height}{Head height in centimeters as measured using a spreading/outside calipers from left euryon to bregma.}
#'    \item{shoulder_breadth}{Breadth of shoulders as measured using a speading/outside calipers from proximal humerus to procimal humerus (at greater tuberosity) while supine, with shoulders pressed posteriorly.}
#'    \item{biiliac_breadth}{Bi-iliac breadth as measured using a spreading/outside calipers from most lateral/superior point on the ilium on each side.}
#'    \item{knee_breadth}{Knee breadth in centimeters as measured using a spreading/outside calipers lateromedially on the left distal femur.}
#'    \item{elbow_breadth}{Elbow breadth in centimeters as measured using a spreading/outside calipers lateromedially on the left distal humerus.}
#'    \item{waist_circumference}{Waist circumference in centimeters as measured at umbilicus using a tape measure.}
#'    \item{upper_arm_circumference}{Upper arm circumference in centimeters as measured at mid-biceps using a tape measure.}
#'    \item{thigh_circumference}{Thigh circumference in centimeters as measured at mid-thigh using a tape measure.}
#'    \item{sternal_notch_to_pubic_symphysis}{Distance between inferior margin of the sternal notch to the superior margin of the pubic symphysis in centimeters as measured using a tape measure.}
#'    \item{canine_length}{Length in millimeters of the left canine as measured using digital calipers from the gingival margin to the tip of the tooth. Broken/worn canines may be noted in Comments, in which case right may be measured. Deciduous or erupting canines are noted and generally not measured (i.e., marked 'NA').}
#'    \item{secondigit_left}{Length in millimeters of the second digit on the left hand as measured using digital calipers from the proximal digital margin with the palm to the palmar margin of the digit with the nail.}
#'    \item{fourthdigit_left}{Length in millimeters of the fourth digit on the left hand as measured using digital calipers from the proximal digital margin with the palm to the palmar margin of the digit with the nail.}
#'    \item{secondigit_right}{Length in millimeters of the second digit on the right hand as measured using digital calipers from the proximal digital margin with the palm to the palmar margin of the digit with the nail.}
#'    \item{fourthdigit_right}{Length in millimeters of the fourth digit on the right hand as measured using digital calipers from the proximal digital margin with the palm to the palmar margin of the digit with the nail.}
#'    \item{sf_subscap}{Skin fold thickness as measured in millimeters using a Lange caliper one centimeter below the distal scapular margin.}
#'    \item{sf_aboveumbil}{Skin fold thickness as measured in millimeters using a Lange caliper one centimeter above the umbilicus.}
#'    \item{sf_belowumbil}{Skin fold thickness as measured in millimeters using a Lange caliper one centimeter below the umbilicus.}
#'    \item{sf_midbiceps}{Skin fold thickness as measured in millimeters using a Lange caliper at the mid-biceps.}
#'    \item{sf_suprailiac}{Skin fold thickness as measured in millimeters using a Lange caliper one centimeter above the left superior iliac margin.}
#'    \item{testis_volume}{Testicular volume of the left testis in milliliters as measured using a Prader orchidometer.}
#'    \item{penis_length}{Length in centimeters using a tape measure of the maximal extent of the penis as measured inferiorly from the scrotal margin to the distal tip of the glans while suppressing the scrotum.}
#'    \item{parity_status}{Parity status as estimated from nipple length, generally remarked as \code{nulliparous}, \code{primiparous}, or \code{multiparous}; \code{parous} may be used if there is evidence of parity but no indication of extent. Generally, females in dental age categories 1-3 are assumed \code{nulliparous}.}
#'    \item{bmi}{Body-mass index calculated as \code{mass_kg}/\code{body_length}^2. Note that this is not directly comparable to human BMI, and should only be used to compare within this species.}
#'    \item{morph_comments}{Comments made on morphology, parity, and appearance at the time of measurement.}
#'    \item{measurer}{Initials of the IVRC team member who collected the body measurements.}
#'    \item{long}{Longitude of trapping location as measured in decimal degrees by GPS.}
#'    \item{lat}{Latitude of trapping location as measured in decimal degrees by GPS.}
#'    \item{elevation}{Elevation of GPS-measured trapping location in meters above sea level.}
#'    \item{agri}{Presence, \code{1}, or absence, \code{0}, of agricultural lands within group home range at time of trapping.}
#'    \item{humfood}{Presence, \code{1}, or absence, \code{0}, of accessible human foods within group home range at time of trapping.}
#'    \item{rubbish}{Presence, \code{1}, or absence, \code{0}, of garbage dumps or rubbish bins that potentially contain human food waste within group home range at time of trapping.}
#'    \item{provision}{Presence, \code{1}, or absence, \code{0}, of indirect or direct human provisioning with foods within group home range at time of trapping.}
#'    \item{humact}{Three-level scale of intensity of human activities within group home range at time of trapping: \code{High} \code{Low} \code{Moderate}.}
#'    \item{hi_index}{'Human Impact Index', measured as added total of items 'agri', 'humfood', 'rubbish', 'provision', and 'humact'.}
#'    \item{hi_group}{Binned values of item 'hi_index' into categories \code{High} \code{Low} \code{Moderate}, with external group \code{Captive}}
#' }
#' @source Schmitt CA, Turner TR, Cramer JD, Lorenz J, Grobler JP, Jolly CJ, & Freimer NB. 2021. Worldwide savanna monkey (\emph{Chlorocebus} spp.) body measures. \doi{doi:10.5061/dryad.vt4b8gtss}
#' @references
#'  Turner TR, Schmitt CA, Cramer JD, Lorenz J, Grobler JP, Jolly CJ, & Freimer NB. 2018. Morphological variation in the genus \emph{Chlorocebus}: Ecogeographic and anthropogenically mediated variation in body mass, postcranial morphology, and growth. \emph{American Journal of Physical Anthropology} 166(3): 682-707. \doi{doi:10.1002/ajpa.23459}
#'
#'  Turner TR, Anapol F, & Jolly CJ. 1997. Growth, development, and sexual dimorphism in vervet monkeys (\emph{Cercopithecus aethiops}) at four sites in Kenya. \emph{American Journal of Physical Anthropology} 103: 19-35.
#'
#'  Schmitt CA, Rich AM, Parke SR, Blaszczyk MB, Cramer JD, Freimer NB, Grobler JP, & Turner TR. 2020. Anthropogenic food enhancement alters the timing of maturational landmarks among wild savanna monkeys (\emph{Chlorocebus pygerythrus}). \emph{bioRxiv} \doi{doi:10.1101/2020.04.18.048314}
"vervmorph"

#' Population panel for savanna monkeys included in the `gagnon22vcf` dataset
#'
#' A dataset with population data associated with the IVRC SNP data for 73 savanna monkeys in the `gagnon22vcf` dataset.
#'
#' Instructions for using this population pane in association with the `gagnon22vcf` dataset for analyses in Gagnon \emph{et al}. 2022 are available in the associated vignette and on Dryad.
#'
#' The larger population panel for 163 savanna monkeys generated for Svardal et al. 2017 is also available in this package as `svardal17pop`.
#'
#' @format A data frame with 73 rows and 6 variables:
#' \describe{
#'   \item{sample}{This is the equivalent to `animal_id`. These are unique IDs given to each sampled savanna monkey. To avoid replication of numbers, samples collected in Ethiopia in the 1970s and in South Africa prior to 2009 were given a prefix ("TT", for Trudy Turner). In those samples, population/group membership is delineated by the letter(s), with unique numbers for each individual within a given population/group. Subsequent collections in Kenya in the 1970s use the naming convention 'V' for vervet, 'K' for Kenya, 'A:D' for population, and then numbers 'XXXX', which are unique for each monkey. Collections by UCLA and afterwards use the naming convention 'V' for vervet, 'WW' a one-or-two-letter code indicating nation of origin, 'X' a one-letter code indicating a unique trapping location or population within country, and 'YZZZ' being a unique number assigned to each monkey wherein 'Y' is generally an indicator of a unique social group within a given trapping location. Monkey IDs from the St. Kitts Biomedical Research Foundation are prefaced with 'SKBRF' and followed by that monkey's colony ID from the Foundation, and wild-trapped monkeys from St. Kitts & Nevis are prefaced by 'VWP' and followed by a number '0:1' indicating island of origin, and then a unique number 'XXXX' assigned to each monkey.}
#'   \item{pop}{A generic population distinction used in larger analyses.}
#'   \item{region}{This is a regional indicator midway between country and group. These may be based on geo-political divisions or rougher regional divisions based on local ecogeographic variation.}
#'   \item{country}{Country in which each monkey was trapped.}
#'   \item{taxon}{Currently accepted species or subspecies status, based on Groves 2001. These taxa are in dispute, and may be updated in subsequent package versions. For simplicity in graphical data representations, only the lowest-level taxonomic category - species or subspecies - is included here.}
#'   \item{population}{Population designations for savanna monkeys in the southern expansion as used in Gagnon \emph{et al}. 2022}
#' }
#' @source \doi{doi:10.5061/dryad.k3j9kd59z}
#' @references \doi{doi:10.1098/rspb.2022.1254} \doi{doi:10.1038/ng.3980}
"gagnon22pop"

#' Variant calls in the \emph{UCP1} gene region for savanna monkeys (\emph{Chlorocebus} spp.)
#'
#' A VCF file representing a subset of the IVRC SNP data around the \emph{UCP1} gene region for 73 savanna monkeys representing the southern expansion of the genus from Kenya through South Africa.
#'
#' The whole genome VCF data for 163 savanna monkeys generated for Svardal \emph{et al}. 2017 are too large to be included in the package, but can be downloaded from the European Variation Archive under accession PRJEB22988 \url{https://www.ebi.ac.uk/eva/?eva-study=PRJEB22988}
#'
#' Instructions for using this VCF to isolate particular regions of the genome for analysis comparable to Gagnon \emph{et al}. 2022 are available in the associated vignette and on Dryad.
#'
#' @format A file containing 826 variants in the \emph{UCP1} gene region - 7:87482195-87512665 - for 73 savanna monkeys
#'
#' @source \doi{doi:10.5061/dryad.k3j9kd59z}
#' @references
#' Gagnon CM, Svardal H, Jasinska AJ, Cramer JD, Freimer NB, Grobler JP, Turner TR, Schmitt CA. Evidence of selection in UCP1 gene region suggests local adaptation to irradiance rather than cold temperatures in savanna monkeys (Chlorocebus spp.). \emph{Proceedings of the Royal Society B} 289: 20221254. \doi{doi:10.1098/rspb.2022.1254}
#'
#' Svardal H, Jasinska AJ, Apetrei C, Coppola G, Huang Y, Schmitt CA, Jacquelin B, Müller-Trutwin M, Weinstock G, Grobler JP, Wilson RK, Turner TR, Warren WC, Freimer NB, & Nordborg M. 2017 Ancient hybridization and strong adaptation to viruses across African vervet monkey populations. \emph{Nature Genetics} 49: 1705–1713. \doi{doi:10.1038/ng.3980}
"gagnon22vcf"

#' Genotypes from the \emph{UCP1} gene region for savanna monkeys (\emph{Chlorocebus} spp.)
#'
#' A geno-formatted file representing a subset of the IVRC SNP data around the \emph{UCP1} gene region for 73 savanna monkeys representing the southern expansion of the genus from Kenya through South Africa.
#'
#' This file can be derived from gagnon22vcf directly, but requires saving the VCF to computer. This file bypasses that process. This filetype is required for STRUCTURE-like analyses in the package LEA.
#'
#' Instructions on how to generate this file directly from a VCF file are available in the associated vignette.
#'
#' @format A file containing 826 variants in the \emph{UCP1} gene region - 7:87482195-87512665 - for 73 savanna monkeys
#'
#' @source \doi{doi:10.5061/dryad.k3j9kd59z}
#' @references
#' Gagnon CM, Svardal H, Jasinska AJ, Cramer JD, Freimer NB, Grobler JP, Turner TR, Schmitt CA. Evidence of selection in UCP1 gene region suggests local adaptation to irradiance rather than cold temperatures in savanna monkeys (Chlorocebus spp.). \emph{Proceedings of the Royal Society B} 289: 20221254. \doi{doi:10.1098/rspb.2022.1254}
#'
#' Svardal H, Jasinska AJ, Apetrei C, Coppola G, Huang Y, Schmitt CA, Jacquelin B, Müller-Trutwin M, Weinstock G, Grobler JP, Wilson RK, Turner TR, Warren WC, Freimer NB, & Nordborg M. 2017 Ancient hybridization and strong adaptation to viruses across African vervet monkey populations. \emph{Nature Genetics} 49: 1705–1713. \doi{doi:10.1038/ng.3980}
"gagnon22geno"

#' LEA-derived Qmatrix from the \emph{UCP1} gene region for savanna monkeys (\emph{Chlorocebus} spp.)
#'
#' A qmatrix generated from an SNMF run using the LEA package for the gagnon22 dataset, representing a subset of the IVRC SNP data around the \emph{UCP1} gene region for 73 savanna monkeys representing the southern expansion of the genus from Kenya through South Africa.
#'
#' This file can be derived from gagnon22geno directly, but requires running SNMF locally and saving several files to the computer. This dataset bypasses that process. This filetype is required for mapping STRUCTURE-like data derived from the package LEA.
#'
#' Instructions on how to generate this file directly from a VCF and geno file are available in the associated vignette.
#'
#' @format A qmatrix generated from an SNMF run using the LEA package for the gagnon22geno dataset
#'
#' @source \doi{doi:10.5061/dryad.k3j9kd59z}
#' @references
#' Gagnon CM, Svardal H, Jasinska AJ, Cramer JD, Freimer NB, Grobler JP, Turner TR, Schmitt CA. Evidence of selection in UCP1 gene region suggests local adaptation to irradiance rather than cold temperatures in savanna monkeys (Chlorocebus spp.). \emph{Proceedings of the Royal Society B} 289: 20221254. \doi{doi:10.1098/rspb.2022.1254}
#'
#' Svardal H, Jasinska AJ, Apetrei C, Coppola G, Huang Y, Schmitt CA, Jacquelin B, Müller-Trutwin M, Weinstock G, Grobler JP, Wilson RK, Turner TR, Warren WC, Freimer NB, & Nordborg M. 2017 Ancient hybridization and strong adaptation to viruses across African vervet monkey populations. \emph{Nature Genetics} 49: 1705–1713. \doi{doi:10.1038/ng.3980}
"gagnon22qmatrix"

#' Population panel for whole genome savanna monkey sequences from Svardal \emph{et al}. 2017
#'
#' A dataset with population data associated with the IVRC SNP data for 163 savanna monkeys whole genome sequenced analyzed in Svardal \emph{et al}. 2017.
#'
#' Instructions for using this population panel in association with the Svardal dataset for analyses are available in the vignette.
#'
#' @format A data frame with 163 rows and 6 columns:
#' \describe{
#'   \item{sample}{This is the equivalent to `animal_id`. These are unique IDs given to each sampled savanna monkey. To avoid replication of numbers, samples collected in Ethiopia in the 1970s and in South Africa prior to 2009 were given a prefix ("TT", for Trudy Turner). In those samples, population/group membership is delineated by the letter(s), with unique numbers for each individual within a given population/group. Subsequent collections in Kenya in the 1970s use the naming convention 'V' for vervet, 'K' for Kenya, 'A:D' for population, and then numbers 'XXXX', which are unique for each monkey. Collections by UCLA and afterwards use the naming convention 'V' for vervet, 'WW' a one-or-two-letter code indicating nation of origin, 'X' a one-letter code indicating a unique trapping location or population within country, and 'YZZZ' being a unique number assigned to each monkey wherein 'Y' is generally an indicator of a unique social group within a given trapping location. Monkey IDs from the St. Kitts Biomedical Research Foundation are prefaced with 'SKBRF' and followed by that monkey's colony ID from the Foundation, and wild-trapped monkeys from St. Kitts & Nevis are prefaced by 'VWP' and followed by a number '0:1' indicating island of origin, and then a unique number 'XXXX' assigned to each monkey.}
#'   \item{pop}{A generic population distinction used in larger analyses.}
#'   \item{region}{This is a regional indicator midway between country and group. These may be based on geo-political divisions or rougher regional divisions based on local ecogeographic variation.}
#'   \item{country}{Country in which each monkey was trapped.}
#'   \item{taxon}{Currently accepted species or subspecies status, based on Groves 2001. These taxa are in dispute, and may be updated in subsequent package versions. For simplicity in graphical data representations, only the lowest-level taxonomic category - species or subspecies - is included here.}
#'   \item{population}{Population designations for savanna monkeys in the southern expansion as used in Gagnon et al. 2022}
#' }
#' @source <https://www.ebi.ac.uk/eva/?eva-study=PRJEB22988>
#' @references
#' Svardal H, Jasinska AJ, Apetrei C, Coppola G, Huang Y, Schmitt CA, Jacquelin B, Müller-Trutwin M, Weinstock G, Grobler JP, Wilson RK, Turner TR, Warren WC, Freimer NB, & Nordborg M. 2017 Ancient hybridization and strong adaptation to viruses across African vervet monkey populations. \emph{Nature Genetics} 49: 1705–1713. \doi{doi:10.1038/ng.3980}
"svardal17pop"

#' Vervet stable isotope data from Loudon \emph{et al}. 2014
#'
#' A dataset with stable isotope data from hair collected from 96 wild vervet monkeys (\emph{Chlorocebus pygerythrus pygerythrus}) from 8 sites in South Africa as part of IVRC collections, as analyzed in Loudon \emph{et al}. 2014.
#'
#' Instructions for using these data to replicate aspects of the Loudon analysis are available in the vignette.
#'
#' @format A data frame with 96 rows and 5 variables:
#' \describe{
#'   \item{animal_id}{These are unique IDs given to each sampled savanna monkey. Monkeys sampled in South Africa prior to 2009 were given a prefix ("TT", for Trudy Turner). In those samples, population/group membership is delineated by the letter(s), with unique numbers for each individual within a given population/group.}
#'   \item{site}{Name of the sampling site.}
#'   \item{anthro_input}{A categorical indicator of the degree of anthropogenic impacts faced by monkeys at each site.}
#'   \item{C_d13}{Carbon-13/Carbon-12 ratio from hair expressed in parts per thousand relative to the PeeDee Belemite (PDB) standards.}
#'   \item{N_d15}{Nitrogen-15/Nitrogen-14 ratio from hair expressed in parts per thousand relative to atmospheric N2 standards.}
#' }
#' @source \doi{doi:10.1371/journal.pone.0100758}
#' @references
#' Loudon JE, Grobler JP, Sponheimer M, Moyer K, Lorenz J, and Turner TR. 2014. Using the stable Carbon and Nitrogen isotope composition of vervet monkeys (\emph{Chlorocebus pygerythrus}) to examine questions in ethnoprimatology. \emph{PLoS One} 9(7): e100758. \doi{doi:10.1371/journal.pone.0100758}
"loudon14isotopes"

#' Vervet hair cortisol data from Fourie \emph{et al}. 2015
#'
#' A dataset with hair cortisol data derived from from hair collected from 74 wild vervet monkeys (\emph{Chlorocebus pygerythrus pygerythrus}) from 17 sites in South Africa as part of IVRC collections, as analyzed in Fourie \emph{et al}. 2015.
#'
#' Instructions for using these data to replicate aspects of the Loudon analysis are available in the vignette.
#'
#' @format A data frame with 73 rows and 6 variables:
#' \describe{
#'   \item{animal_id}{These are unique IDs given to each sampled savanna monkey. Monkeys sampled in South Africa prior to 2009 were given a prefix ("TT", for Trudy Turner). In those samples, population/group membership is delineated by the letter(s), with unique numbers for each individual within a given population/group.}
#'   \item{group}{Name of the sampling site or group sampled - in this case these are the same.}
#'   \item{hi_score}{'Human Impact Index', measured as added total of items 'agri', 'humfood', 'rubbish', 'provision', and 'humact'.}
#'   \item{hi_group}{Binned values of item 'hi_index' into categories Low, Moderate, and High.}
#'   \item{sex}{Sex as estimated by genital inspection and/or presence of secondary sexual characteristics.}
#'   \item{hair_cort}{Hair cortisol content (measured in ng/mg) from hair follicles as measured by ELISA. Methods available in Fourie \emph{et al}. 2015.}
#' }
#' @source \doi{doi:10.1007/s10329-015-0486-y}
#' @references
#' Fourie NH, Turner TR, Brown JL, Pampush JD, Lorenz JG, and Bernstein RM. 2015. Variation in vervet (\emph{Chlorocebus aethiops}) hair cortisol concentrations reflect ecological disturbance by humans. \emph{Primates} 56: 365-373. \doi{doi:10.1007/s10329-015-0486-y}
"fourie15haircort"

#'  Worldwide savanna monkey (\emph{Chlorocebus} spp.) sample and data availability
#'
#'  The complete IVRC sample and data availability for over 2,500 wild and captive vervet monkeys.
#'
#'  Access to desired physical samples should be discussed/requested with recommended contacts in the IVRC Collections and Reference List (\url{https://fuzzyatelin.github.io/vervets/articles/references_ivrc.html}). Keep in mind that sample requests generally require Memoranda of Understanding (MOU) and Material Transfer Agreement (MTA) preparation with repository institutions, and that those making the request will be responsible for the costs associated with sample preparation and shipping.
#'
#' @format A data frame with 2532 rows and 84 variables:
#'  \describe{
#'    \item{animal_id}{
#'      Animal IDs are unique IDs given to each sampled savanna monkey.
#'
#'      To avoid replication of numbers, samples collected in Ethiopia in the 1970s and in South Africa prior to 2009 were given a prefix ("TT", for Trudy Turner). In those samples, population/group membership is delineated by the letter(s), with unique numbers for each individual within a given population/group.
#'
#'      Subsequent collections in Kenya in the 1970s use the naming convention 'V' for vervet, 'K' for Kenya, 'A:D' for population, and then numbers 'XXXX', which are unique for each monkey.
#'
#'      Collections by UCLA and afterwards use the naming convention 'V' for vervet, 'WW' a one-or-two-letter code indicating nation of origin, 'X' a one-letter code indicating a unique trapping location or population within country, and 'YZZZ' being a unique number assigned to each monkey wherein 'Y' is generally an indicator of a unique social group within a given trapping location.
#'
#'      Monkey IDs from the St. Kitts Biomedical Research Foundation are prefaced with 'SKBRF' and followed by that monkey's colony ID from the Foundation, and wild-trapped monkeys from St. Kitts & Nevis are prefaced by 'VWP' and followed by a number '0:1' indicating island of origin, and then a unique number 'XXXX' assigned to each monkey.}
#'    \item{retrap}{Indicator regarding whether the record indicates an initial trapping event \code{0}, or a re-trapping of an already-recorded individual \code{1}. If only one record is required for each individual, we recommend filtering to include only \code{0}.}
#'    \item{sex}{Sex as estimated by genital inspection and/or presence of secondary sexual characteristics.}
#'    \item{dental_age}{Dental age category as estimated by eruption status of permanent adult dentition. See Table 2 in Turner et al., 2018 for a clear outline of which teeth indicate which age category.}
#'    \item{age_chron_est}{Estimated age, in months, based on mean estimated time of eruption for indicator teeth. See Table 2 in Turner et al., 2018 for associated ranges.}
#'    \item{taxon}{Currently accepted species or subspecies status, based on Groves 2001. These taxa are in dispute, and may be updated in subsequent package versions.}
#'    \item{collection}{An indicator regarding the funded collection period during which an animal was sampled.}
#'    \item{group}{Distinct social group individual animals are estimated to be a member of during time of collection.}
#'    \item{region}{This is a regional indicator midway between country and group. These may be based on geo-political divisions or rougher regional divisions based on local ecogeographic variation.}
#'    \item{country}{Country in which each monkey was trapped.}
#'    \item{date}{Date on which the monkey was trapped.}
#'    \item{long}{Longitude of trapping location as measured in decimal degrees by GPS.}
#'    \item{lat}{Latitude of trapping location as measured in decimal degrees by GPS.}
#'    \item{elevation}{Elevation of GPS-measured trapping location in meters above sea level.}
#'    \item{mass_kg}{Body mass in kilograms as collected using a hanging or digital scale.}
#'    \item{body_length}{Body length in centimeters as measured using a tape measure from external occipital protuberance to the base of the tail.}
#'    \item{vervmorph}{Measurements available in the `vervmoph` dataset in this package.}
#'    \item{turner18}{Measurements available in the `turner18` dataset in this package. This is a subset of the `vervmorph` dataset.}
#'    \item{turner97}{Measurements available in the `turner97` dataset in this package. This is a subset of the `vervmorph` dataset.}
#'    \item{gagnon22}{Inclusion in the `gagnon22` dataset in this package, indicative of inclusion in the `gagnon22pop` and `gagnon22vcf` datasets and analysis in Gagnon et al. (2022).}
#'    \item{svardal17}{Inclusion in the `svardal17pop` dataset in this package, indicative of the availability of whole genome data and analyses from the Svardal et al. (2017).}
#'    \item{jasinska20mb}{Inclusion in the microbiome analyses from Jasinska et al. (2020).}
#'    \item{wgs}{Indicator of whether whole genome sequencing data are publicly available.}
#'    \item{wgs_coverage}{Depth of coverage for associated publicly available whole genome sequence data.}
#'    \item{svardal17_sra_sampleid}{SRA SampleID accession number for associated individual, associated with whole genome sequencing data generated for Svardal et al. (2017).}
#'    \item{svardal17_sra_bioproject}{SRA BioProject accession number associated with whole genome sequencing data generated for Svardal et al. (2017).}
#'    \item{svardal17_srr_accession}{SRR accession number associated with whole genome sequencing data generated for Svardal et al. (2017).}
#'    \item{jasinska20_mims_sampleid_fecal}{SRA SampleID accession number for associated fecal microbiome 16S sequence data, associated with Jasinska et al. (2020).}
#'    \item{jasinska20_mims_sampleid_vaginal}{SRA SampleID accession number for associated vaginal microbiome 16S sequence data, associated with Jasinska et al. (2020).}
#'    \item{jasinska20_mims_sampleid_penile}{SRA SampleID accession number for associated penile microbiome 16S sequence data, associated with Jasinska et al. (2020).}
#'    \item{jasinska20_mims_sampleid_rectal}{SRA SampleID accession number for associated rectal microbiome 16S sequence data, associated with Jasinska et al. (2020).}
#'    \item{jasinska20_sra_bioproject}{SRA BioProject accession number associated with microbiome sequencing data generated for Jasinska et al. (2020).}
#'    \item{jasinska20_sra_accession}{SRR accession number associated with 16S microbiome sequencing data generated for Jasinska et al. (2020).}
#'    \item{paxdna}{Indicator of potential availability of sample PAXgene Blood DNA tube for individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates at least one \emph{may be} available. Confirmed availability is indicated by the presence of the repository name (i.e., \code{IVRCSA_UCLA} rather than \code{1}).}
#'    \item{dna_3ug}{Indicator of the availability of extracted high molecular weight DNA above 3 ug for individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates that such DNA is available.}
#'    \item{dna_30ug}{Indicator of the availability of extracted high molecular weight DNA above 30 ug for individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates that such DNA is available.}
#'    \item{paxrna}{Indicator of potential availability of sample PAXgene Blood DNA tube for individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates at least one \emph{may be} available. Confirmed availability is indicated by the presence of the repository name (i.e., \code{IVRCSA_UCLA} rather than \code{1}).}
#'    \item{plasma}{Indicator of potential availability of spun down plasma from EDTA purple-top blood tube for individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates at least one \emph{may be} available. Confirmed availability is indicated by the presence of the repository name (i.e., \code{IVRCSA_UCLA} rather than \code{1}).}
#'    \item{serum}{Indicator of potential availability of spun down serum from EDTA red-top blood tube for individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates at least one \emph{may be} available. Confirmed availability is indicated by the presence of the repository name (i.e., \code{IVRCSA_UCLA} rather than \code{1}).}
#'    \item{serum_clot}{Indicator of potential availability of blood clot from spun down red-top blood tube for individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates at least one \emph{may be} available. Confirmed availability is indicated by the presence of the repository name (i.e., \code{IVRCSA_UCLA} rather than \code{1}).}
#'    \item{plasma_clot}{Indicator of potential availability of blood clot from spun down EDTA purple-top blood tube for individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates at least one \emph{may be} available. Confirmed availability is indicated by the presence of the repository name (i.e., \code{IVRCSA_UCLA} rather than \code{1}).}
#'    \item{pbmc}{Indicator of potential availability of peripheral blood mononuclear cells (PBMC) for individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates at least one \emph{may be} available. Confirmed availability is indicated by the presence of the repository name (i.e., \code{IVRCSA_UCLA} rather than \code{1}).}
#'    \item{buffy_coat}{Indicator of potential availability of buffy coat samples for individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates at least one \emph{may be} available. Confirmed availability is indicated by the presence of the repository name (i.e., \code{IVRCSA_UCLA} rather than \code{1}).}
#'    \item{csf}{Indicator of potential availability of cerebro-spinal fluid collected via cervical extraction from individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates at least one \emph{may be} available. Confirmed availability is indicated by the presence of the repository name (i.e., \code{IVRCSA_UCLA} rather than \code{1}).}
#'    \item{csf_rating}{Color rating for associated CSF sample, indicative of level of blood contamination of the CSF sample, ranging from \code{Completely Clear} to \code{Discernable Tinge} to \code{Pink} to \code{Red} to \code{Bloody}.}
#'    \item{tissue_ear}{Indicator of potential availability of 3-mm ear tissue punch in preservation buffer from individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates at least one \emph{may be} available. Confirmed availability is indicated by the presence of the repository name (i.e., \code{IVRCSA_UCLA} rather than \code{1}).}
#'    \item{tissue_thigh}{Indicator of potential availability of 3-mm thigh tissue punch in preservation buffer from individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates at least one \emph{may be} available. Confirmed availability is indicated by the presence of the repository name (i.e., \code{IVRCSA_UCLA} rather than \code{1}).}
#'    \item{tissue_earnotch}{Indicator of potential availability of ear notch in preservation buffer from individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates at least one \emph{may be} available. All ear notches are stored at the Department of Genetics at the University of the Free State, under the curation of Dr. J. Paul Grobler.}
#'    \item{fibroblast_cell_line}{Indicator of potential availability of fibroblast cell line derived from individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates \emph{potential} availability. Confirmed availability is indicated by the presence of the repository name (i.e., \code{IVRCSA_UCLA} rather than \code{1}).}
#'    \item{rectal_swab}{Indicator of potential availability of rectal swab from individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates at least one \emph{may be} available. Confirmed availability is indicated by the presence of the repository name (i.e., \code{IVRCSA_UCLA} rather than \code{1}).}
#'    \item{vaginal_swab}{Indicator of potential availability of vaginal swab from individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates at least one \emph{may be} available. Confirmed availability is indicated by the presence of the repository name (i.e., \code{IVRCSA_UCLA} rather than \code{1}).}
#'    \item{penile_swab}{Indicator of potential availability of penile swab from individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates at least one \emph{may be} available. Confirmed availability is indicated by the presence of the repository name (i.e., \code{IVRCSA_UCLA} rather than \code{1}).}
#'    \item{buccal_swab}{Indicator of potential availability of buccal swab from individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates at least one \emph{may be} available. Confirmed availability is indicated by the presence of the repository name (i.e., \code{IVRCSA_UCLA} rather than \code{1}).}
#'    \item{tongue_swab}{Indicator of potential availability of tongue swab from individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates at least one \emph{may be} available. Confirmed availability is indicated by the presence of the repository name (i.e., \code{IVRCSA_UCLA} rather than \code{1}).}
#'    \item{nasal_swab}{Indicator of potential availability of nasal swab from individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates at least one \emph{may be} available. Confirmed availability is indicated by the presence of the repository name (i.e., \code{IVRCSA_UCLA} rather than \code{1}).}
#'    \item{feces_sterile}{Indicator of potential availability of sterile feces collected via digital extraction from the rectum from individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates at least one \emph{may be} available. Confirmed availability is indicated by the presence of the repository name (i.e., \code{IVRCSA_UCLA} rather than \code{1}).}
#'    \item{feces_ground}{Indicator of potential availability of a fecal sample collected from the ground confirmed to be from individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates at least one \emph{may be} available. Confirmed availability is indicated by the presence of the repository name (i.e., \code{IVRCSA_UCLA} rather than \code{1}).}
#'    \item{urine}{Indicator of potential availability of a urine sample from individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates at least one \emph{may be} available. Confirmed availability is indicated by the presence of the repository name (i.e., \code{IVRCSA_UCLA} rather than \code{1}).}
#'    \item{hair_cort}{Indicator of potential availability of hair samples stored in a foil bag, intended for hormone derivation, from individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates at least one \emph{may be} available. Confirmed availability is indicated by the presence of the repository name (i.e., \code{IVRCSA_UCLA} rather than \code{1}).}
#'    \item{hair_trudy}{Indicator of potential availability of hair samples stored in white paper envelopes from individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates at least one \emph{may be} available. Confirmed availability is indicated by the presence of the repository name (i.e., \code{IVRCSA_UCLA} rather than \code{1}).}
#'    \item{isocodestix}{Indicator of potential availability of IsoCode Stix for DNA preservation from individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates at least one \emph{may be} available. Confirmed availability is indicated by the presence of the repository name (i.e., \code{IVRCSA_UCLA} rather than \code{1}).}
#'    \item{dbs}{Indicator of potential availability of dried blood spots (DBS) stored in foil bags with silica packets from individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates at least one \emph{may be} available. Confirmed availability is indicated by the presence of the repository name (i.e., \code{IVRCSA_UCLA} rather than \code{1}).}
#'    \item{videos_trap_behavior}{Indicator of availability of transcribed behavioral data from video recordings of individual savanna monkeys while in traps, where \code{0} indicates no availability, and \code{1} indicates video transcription has been completed and is available.}
#'    \item{videos_trap_num}{File number of individual in-trap videos in the UCLA archives.}
#'    \item{pic_body}{Indicator of availability of digital photograph of individual savanna monkey body laid out on the left side, where \code{0} indicates no availability, and \code{1} indicates a photograph was taken and is archived. All photographs were taken with a Munsell color chart.}
#'    \item{pic_face}{Indicator of availability of digital photograph of individual savanna monkey face, where \code{0} indicates no availability, and \code{1} indicates a photograph was taken and is archived. All photographs were taken with a Munsell color chart.}
#'    \item{pic_genitalia}{Indicator of availability of digital photograph of individual savanna monkey genitalia, where \code{0} indicates no availability, and \code{1} indicates a photograph was taken and is archived. All photographs were taken with a Munsell color chart.}
#'    \item{pic_belly}{Indicator of availability of digital photograph of individual savanna monkey belly, where \code{0} indicates no availability, and \code{1} indicates a photograph was taken and is archived. All photographs were taken with a Munsell color chart.}
#'    \item{siv_typed}{Indicator of SIV (Simian Immunodeficiency Virus) typing, where \code{pos} indicates the monkey tested positive for the presence of SIV, and \code{neg} indicates they tested negative for the presence of SIV.}
#'    \item{stlv_typed}{Indicator of STLV (Simian T-Lymphotropic Virus) typing, where \code{pos} indicates the monkey tested positive for the presence of STLV, and \code{neg} indicates they tested negative for the presence of STLV.}
#'    \item{siv_status}{Indicator of final SIV (Simian Immunodeficiency Virus) typing status, where \code{POS} indicates the monkey tested positive for the presence of SIV, and \code{NEG} indicates they tested negative for the presence of SIV.}
#'    \item{loudon14isotopes}{Inclusion in the `loudon14isotopes` dataset in this package, indicative of the availability of stable isotope data from Loudon et al. (2014).}
#'    \item{fourie15haircort}{Inclusion in the `fourie15haircort` dataset in this package, indicative of the availability of hair cortisol data from Fourie et al. (2015).}
#'    \item{jasinska_rnaseq}{Indicator of availability of unpublished low-pass RNAseq data for individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates availability. Contact Dr. Anna J. Jasinska for access.}
#'    \item{jasinska_cytokines}{Indicator of availability of published cytokine data for individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates availability. Contact Dr. Anna J. Jasinska for access.}
#'    \item{jasinska_mb_fecal}{Indicator of availability of published 16S microbiome data dervied from sterile fecal samples digitally collected from the recta of individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates availability. Contact Dr. Anna J. Jasinska for access, or see `jasinska20_mims_sampleid_fecal`.}
#'    \item{jasinska_mb_penile}{Indicator of availability of published 16S microbiome data dervied from penile swabs of individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates availability. Contact Dr. Anna J. Jasinska for access, or see `jasinska20_mims_sampleid_penile`.}
#'    \item{jasinska_mb_rectal}{Indicator of availability of published 16S microbiome data dervied from rectal swabs of individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates availability. Contact Dr. Anna J. Jasinska for access, or see `jasinska20_mims_sampleid_rectal`.}
#'    \item{jasinska_mb_vaginal}{Indicator of availability of published 16S microbiome data dervied from vaginal swabs of individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates availability. Contact Dr. Anna J. Jasinska for access, or see `jasinska20_mims_sampleid_vaginal`.}
#'    \item{schmitt_xray}{Indicator of availability of unpublished radiographs for individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates availability. Contact Dr. Christopher A. Schmitt for access.}
#'    \item{schmitt_hormones}{Indicator of availability of unpublished hormone data - including testosterone, cortisol, progesterone, and estradiol - dervied from hair for individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates availability. Contact Dr. Christopher A. Schmitt for access; not available until publication.}
#'    \item{schmitt_msats}{Indicator of availability of unpublished nuclear microsatellite data dervied from plasma clots for individual savanna monkeys, where \code{0} indicates no availability, and \code{1} indicates availability. Contact Dr. Christopher A. Schmitt for access; not available until publication.}
#'    \item{samples_available}{Indicator of whether any samples are availabile for an individual savanna monkey, where \code{0} indicates no availability, and \code{1} indicates the availability of at least one sample of any kind.}
#'    \item{samples_accessioned}{Indicator of where known samples are accessioned. Confirmation of sample accession location is given in individual sample type columns. Note (dated 15DEC2026) that samples archived at `UCLA_SBSR` will not be confirmed until inventory occurs in 2027, and `VMSA_BUNWU` will not be confirmed until accessioning to SANBI.}
#'}
#' @source See \url{https://fuzzyatelin.github.io/vervets/articles/references_ivrc.html} for a history of these collections and associated references, and \url{https://fuzzyatelin.github.io/vervets/articles/vervets.html} for details on how to use this dataset to ascertain sample availability for experimental design.
#'
#' @references
#' See \url{https://fuzzyatelin.github.io/vervets/articles/references_ivrc.html} for a comprehensive list of source references.
#'
#' Key references about sample collection, storage, and use overall, include:
#'
#' Jasinska AJ, Schmitt CA, Service SK, Cantor RM, Dewar K, Jentsch DJ, Kaplan JR, Turner TR, Warren WC, Weinstock, GM, Woods RP, and Freimer NB. 2013. Systems biology of the vervet monkey. \emph{ILAR / Natl Res Council} 54: 122-143. \doi{doi:10.1093/ilar/ilt049}
#'
#' Jasinska AJ. 2019. Biological resources for genomic investigation in the vervet monkey (\emph{Chlorocebus}). In Turner TR, Schmitt CA, Cramer JD (eds.), \emph{Savanna Monkeys: The Genus Chlorocebus}. Cambridge: Cambridge University Press. P16-30. \doi{doi:10.1017/9781139019941}
"vervsource"

#' Measurements of Kenyan vervet monkeys (\emph{Chlorocebus pygerythrus hilgerti}) associated with Turner \emph{et al}. 1997.
#'
#' A subset of the IVRC morphometic data documenting mass, body, and limb segment lengths for 361 wild Kenyan vervet monkeys. This dataset can be used to replicate analyses from Turner \emph{et al}. (1997).
#'
#' @format A data frame with 361 rows and 24 variables:
#' \describe{
#'   \item{animal_id}{
#'  Animal IDs are unique IDs given to each sampled savanna monkey.
#'
#'  Collections in Kenya in the 1970s use the naming convention 'V' for vervet, 'K' for Kenya, 'A:D' for population, and then numbers 'XXXX', which are unique for each monkey}
#'    \item{sex}{Sex as estimated by genital inspection and/or presence of secondary sexual characteristics.}
#'    \item{dental_age}{Dental age category as estimated by eruption status of permanent adult dentition. See Table 2 in Turner et al., 2018 for a clear outline of which teeth indicate which age category.}
#'    \item{taxon}{Currently accepted species or subspecies status, based on Groves 2001. These taxa are in dispute, and may be updated in subsequent package versions.}
#'    \item{collection}{An indicator regarding the funded collection period during which an animal was sampled.}
#'    \item{group}{Distinct social group individual animals are estimated to be a member of during time of collection.}
#'    \item{region}{This is a regional indicator midway between country and group. These may be based on geo-political divisions or rougher regional divisions based on local ecogeographic variation.}
#'    \item{country}{Country in which each monkey was trapped.}
#'    \item{date}{Date on which the monkey was trapped.}
#'    \item{mass_kg}{Body mass in kilograms as collected using a hanging or digital scale.}
#'    \item{body_length}{Body length in centimeters as measured using a tape measure from external occipital protuberance to the base of the tail.}
#'    \item{body_breadth}{Body breadth in centimeters as measured using a tape measure from the tip of the right third digit to tip of the left third digit with arms fully extended while supine}
#'    \item{chest_girth}{Maximum chest girth in centimeters as measured using a tape measure.}
#'    \item{upper_arm}{Upper arm length in centimeters as measured using a tape measure from the middle of the proximal humerus to the proximal tip of the ulna.}
#'    \item{lower_arm}{Lower arm length in centimeters as measured using a tape measure from the proximal tip of the ulna to the distal tip of the ulna.}
#'    \item{hand}{Palmar hand length as measured using a tape measure from wrist to the tip of the third digit.}
#'    \item{upper_leg}{Upper leg length in centimeters as measured using a tape measure from the proximal tip of the greater trochanter of the femur to the lateral edge of the patella with knee fully bent.}
#'    \item{lower_leg}{Lower leg length in centimeters as measured using a tape measure from the upper bound of the distal femur at the knee to the edge of the foot.}
#'    \item{foot}{Foot length in centimeters as measured using a tape measure from the posterior-most edge of the palmar surface to the distal-most tip of the third phalanx.}
#'    \item{tail}{Tail length as measured using a tape measure from most prominent superior vertebra at cranial base of tail to caudal tip of tail. Note that tails are commonly wounded and may eventually break off at the wound site, leading to an artifically short length; broken tailes are usually either noted in the Comments.}
#'    \item{measurer}{Initials of the IVRC team member who collected the body measurements.}
#'    \item{long}{Longitude of trapping location as measured in decimal degrees by GPS.}
#'    \item{lat}{Latitude of trapping location as measured in decimal degrees by GPS.}
#'    \item{elevation}{Elevation of GPS-measured trapping location in meters above sea level.}
#' }
#' @source Schmitt CA, Turner TR, Cramer JD, Lorenz J, Grobler JP, Jolly CJ, & Freimer NB. 2021. Worldwide savanna monkey (\emph{Chlorocebus} spp.) body measures. \doi{doi:10.5061/dryad.vt4b8gtss}
#' @references
#'  Turner TR, Anapol F, & Jolly CJ. 1997. Growth, development, and sexual dimorphism in vervet monkeys (\emph{Cercopithecus aethiops}) at four sites in Kenya. \emph{American Journal of Physical Anthropology} 103: 19-35.
"turner97"

#' Measurements of savanna monkeys (\emph{Chlorocebus} spp.) associated with Turner \emph{et al}. 2018.
#'
#' A subset of the IVRC morphometic data documenting mass, body, and limb segment lengths for 1,824 wild savanna monkeys. This dataset can be used to replicate analyses from Turner \emph{et al}. (2018).
#'
#' @format A data frame with 1,824 rows and 28 variables:
#' \describe{
#'   \item{animal_id}{
#'  Animal IDs are unique IDs given to each sampled savanna monkey.
#'
#'  To avoid replication of numbers, samples collected in Ethiopia in the 1970s and in South Africa prior to 2009 were given a prefix ("TT", for Trudy Turner). In those samples, population/group membership is delineated by the letter(s), with unique numbers for each individual within a given population/group.
#'
#'  Subsequent collections in Kenya in the 1970s use the naming convention 'V' for vervet, 'K' for Kenya, 'A:D' for population, and then numbers 'XXXX', which are unique for each monkey.
#'
#'  Collections by UCLA and afterwards use the naming convention 'V' for vervet, 'WW' a one-or-two-letter code indicating nation of origin, 'X' a one-letter code indicating a unique trapping location or population within country, and 'YZZZ' being a unique number assigned to each monkey wherein 'Y' is generally an indicator of a unique social group within a given trapping location.
#'
#'  Monkey IDs from the St. Kitts Biomedical Research Foundation are prefaced with 'SKBRF' and followed by that monkey's colony ID from the Foundation, and wild-trapped monkeys from St. Kitts & Nevis are prefaced by 'VWP' and followed by a number '0:1' indicating island of origin, and then a unique number 'XXXX' assigned to each monkey.}
#'    \item{sex}{Sex as estimated by genital inspection and/or presence of secondary sexual characteristics.}
#'    \item{age_chron_est}{Estimated age, in months, based on mean estimated time of eruption for indicator teeth. See Table 2 in Turner et al., 2018 for associated ranges.}
#'    \item{dental_age}{Dental age category as estimated by eruption status of permanent adult dentition. See Table 2 in Turner et al., 2018 for a clear outline of which teeth indicate which age category.}
#'    \item{taxon}{Currently accepted species or subspecies status, based on Groves 2001. These taxa are in dispute, and may be updated in subsequent package versions.}
#'    \item{collection}{An indicator regarding the funded collection period during which an animal was sampled.}
#'    \item{group}{Distinct social group individual animals are estimated to be a member of during time of collection.}
#'    \item{region}{This is a regional indicator midway between country and group. These may be based on geo-political divisions or rougher regional divisions based on local ecogeographic variation.}
#'    \item{country}{Country in which each monkey was trapped.}
#'    \item{date}{Date on which the monkey was trapped.}
#'    \item{mass_kg}{Body mass in kilograms as collected using a hanging or digital scale.}
#'    \item{body_length}{Body length in centimeters as measured using a tape measure from external occipital protuberance to the base of the tail.}
#'    \item{upper_arm}{Upper arm length in centimeters as measured using a tape measure from the middle of the proximal humerus to the proximal tip of the ulna.}
#'    \item{lower_arm}{Lower arm length in centimeters as measured using a tape measure from the proximal tip of the ulna to the distal tip of the ulna.}
#'    \item{upper_leg}{Upper leg length in centimeters as measured using a tape measure from the proximal tip of the greater trochanter of the femur to the lateral edge of the patella with knee fully bent.}
#'    \item{lower_leg}{Lower leg length in centimeters as measured using a tape measure from the upper bound of the distal femur at the knee to the edge of the foot.}
#'    \item{foot}{Foot length in centimeters as measured using a tape measure from the posterior-most edge of the palmar surface to the distal-most tip of the third phalanx.}
#'    \item{measurer}{Initials of the IVRC team member who collected the body measurements.}
#'    \item{long}{Longitude of trapping location as measured in decimal degrees by GPS.}
#'    \item{lat}{Latitude of trapping location as measured in decimal degrees by GPS.}
#'    \item{agri}{Presence, \code{1}, or absence, \code{0}, of agricultural lands within group home range at time of trapping.}
#'    \item{humfood}{Presence, \code{1}, or absence, \code{0}, of accessible human foods within group home range at time of trapping.}
#'    \item{rubbish}{Presence, \code{1}, or absence, \code{0}, of garbage dumps or rubbish bins that potentially contain human food waste within group home range at time of trapping.}
#'    \item{provision}{Presence, \code{1}, or absence, \code{0}, of indirect or direct human provisioning with foods within group home range at time of trapping.}
#'    \item{humact}{Three-level scale of intensity of human activities within group home range at time of trapping: \code{High} \code{Low} \code{Moderate}.}
#'    \item{hi_index}{'Human Impact Index', measured as added total of items 'agri', 'humfood', 'rubbish', 'provision', and 'humact'.}
#'    \item{hi_group}{Binned values of item 'hi_index' into categories \code{High} \code{Low} \code{Moderate}, with external group \code{Captive}}
#'    \item{elevation}{Elevation of GPS-measured trapping location in meters above sea level.}
#' }
#' @source Schmitt CA, Turner TR, Cramer JD, Lorenz J, Grobler JP, Jolly CJ, and Freimer NB. 2021. Worldwide savanna monkey (\emph{Chlorocebus} spp.) body measures. \doi{doi:10.5061/dryad.vt4b8gtss}
#' @references
#'  Turner TR, Schmitt CA, Cramer JD, Lorenz J, Grobler JP, Jolly CJ, & Freimer NB. 2018. Morphological variation in the genus \emph{Chlorocebus}: Ecogeographic and anthropogenically mediated variation in body mass, postcranial morphology, and growth. \emph{American Journal of Physical Anthropology} 166(3): 682-707. \doi{doi:10.1002/ajpa.23459}
"turner18"
