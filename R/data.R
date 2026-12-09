#' Worldwide savanna monkey (\emph{Chlorocebus} spp.) body measures
#'
#' A subset of the IVRC morphometic data documenting mass, body, and limb segment lengths for over 2,500 wild and captive vervet monkeys.
#'
#' The `turner18` and `turner97` datasets contain the same data but are subsetted to only contain those individual monkeys and columns unique to those analyses for replication purposes.
#'
#' @format ## `vervmorph`
#' A data frame with 2,197 rows and 28 columns:
#' \describe{
#'   \item{animal_id}{Animal IDs are unique IDs given to each sampled savanna monkey. To avoid replication of numbers, samples collected in Ethiopia in the 1970s and in South Africa prior to 2009 were given a prefix ("TT", for Trudy Turner). In those samples, population/group membership is delineated by the letter(s), with unique numbers for each individual within a given population/group. Subsequent collections in Kenya in the 1970s use the naming convention 'V' for vervet, 'K' for Kenya, 'A:D' for population, and then numbers 'XXXX', which are unique for each monkey. Collections by UCLA and afterwards use the naming convention 'V' for vervet, 'WW' a one-or-two-letter code indicating nation of origin, 'X' a one-letter code indicating a unique trapping location or population within country, and 'YZZZ' being a unique number assigned to each monkey wherein 'Y' is generally an indicator of a unique social group within a given trapping location. Monkey IDs from the St. Kitts Biomedical Research Foundation are prefaced with 'SKBRF' and followed by that monkey's colony ID from the Foundation, and wild-trapped monkeys from St. Kitts & Nevis are prefaced by 'VWP' and followed by a number '0:1' indicating island of origin, and then a unique number 'XXXX' assigned to each monkey.}
#'   \item{sex}{Sex as estimated by genital inspection and/or presence of secondary sexual characteristics.}
#'   \item{dental_age}{Dental age category as estimated by eruption status of permanent adult dentition. See Table 2 in Turner et al., 2018 for a clear outline of which teeth indicate which age category.}
#'   \item{age_chron_est}{Estimated age, in months, based on mean estimated time of eruption for indicator teeth. See Table 2 in Turner et al., 2018 for associated ranges.}
#'   \item{taxon}{Currently accepted species or subspecies status, based on Groves 2001. These taxa are in dispute, and may be updated in subsequent package versions.}
#'   \item{collection}{An indicator regarding the funded collection period during which an animal was sampled.}
#'   \item{group}{Distinct social group individual animals are estimated to be a member of during time of collection.}
#'   \item{region}{This is a regional indicator midway between country and group. These may be based on geo-political divisions or rougher regional divisions based on local ecogeographic variation.}
#'   \item{country}{Country in which each monkey was trapped.}
#'   \item{date}{Date on which the monkey was trapped.}
#'   \item{weight_kg}{Body mass in kilograms as collected using a hanging or digital scale.}
#'   \item{body_length}{Body length in centimeters as measured using a tape measure from external occipital protuberance to the base of the tail.}
#'   \item{upper_arm}{Upper arm length in centimeters as measured using a tape measure from the middle of the proximal humerus to the proximal tip of the ulna.}
#'   \item{lower_arm}{Lower arm length in centimeters as measured using a tape measure from the proximal tip of the ulna to the distal tip of the ulna.}
#'   \item{upper_leg}{Upper leg length in centimeters as measured using a tape measure from the proximal tip of the greater trochanter of the femur to the lateral edge of the patella with knee fully bent.}
#'   \item{lower_leg}{Lower leg length in centimeters as measured using a tape measure from the upper bound of the distal femur at the knee to the edge of the foot.}
#'   \item{foot}{Foot length in centimeters as measured using a tape measure from the posterior-most edge of the palmar surface to the distal-most tip of the third phalanx.}
#'   \item{measurer}{Initials of the IVRC team member who collected the body measurements.}
#'   \item{lat}{Latitude of trapping location as measured in decimal degrees by GPS.}
#'   \item{long}{Longitude of trapping location as measured in decimal degrees by GPS.}
#'   \item{agri}{Presence, 1, or absence, 0, of agricultural lands within group home range at time of trapping.}
#'   \item{humfood}{Presence, 1, or absence, 0, of accessible human foods within group home range at time of trapping.}
#'   \item{rubbish}{Presence, 1, or absence, 0, of garbage dumps or rubbish bins that potentially contain human food waste within group home range at time of trapping.}
#'   \item{provision}{Presence, 1, or absence, 0, of indirect or direct human provisioning with foods within group home range at time of trapping.}
#'   \item{humact}{Three-level scale of intensity of human activities within group home range at time of trapping.}
#'   \item{hi_index}{'Human Impact Index', measured as added total of items 'agri', 'humfood', 'rubbish', 'provision', and 'humact'.}
#'   \item{hi_group}{Binned values of item 'hi_index' into categories Low, Moderate, and High.}
#'   \item{elevation}{Elevation of GPS-measured trapping location in meters above sea level.}
#' }
#' @source <https://datadryad.org/dataset/doi:10.5061/dryad.vt4b8gtss>
#' @references \url{https://doi.org/10.1002/(SICI)1096-8644(199705)103:1%3C19::AID-AJPA3%3E3.0.CO;2-8} \url{https://doi.org/10.1002/ajpa.23459}
"vervmorph"

#' Population panel for savanna monkeys included in the `gagnon22vcf` dataset
#'
#' A file with population data associated with the IVRC SNP data for 73 savanna monkeys in the `gagnon22vcf` dataset.
#'
#' Instructions for using this population pane in association with the `gagnon22vcf` dataset for analyses in Gagnon et al. 2022 are available in the associated vignette and on Dryad.
#'
#' The larger population panel for 163 savanna monkeys generated for Svardal et al. 2017 is also available in this package as `svardal17pop`.
#'
#' @format ## `gagnon22pop`
#' A data frame with 73 rows and 6 columns:
#' \describe{
#'   \item{sample}{This is the equivalent to `animal_id`. These are unique IDs given to each sampled savanna monkey. To avoid replication of numbers, samples collected in Ethiopia in the 1970s and in South Africa prior to 2009 were given a prefix ("TT", for Trudy Turner). In those samples, population/group membership is delineated by the letter(s), with unique numbers for each individual within a given population/group. Subsequent collections in Kenya in the 1970s use the naming convention 'V' for vervet, 'K' for Kenya, 'A:D' for population, and then numbers 'XXXX', which are unique for each monkey. Collections by UCLA and afterwards use the naming convention 'V' for vervet, 'WW' a one-or-two-letter code indicating nation of origin, 'X' a one-letter code indicating a unique trapping location or population within country, and 'YZZZ' being a unique number assigned to each monkey wherein 'Y' is generally an indicator of a unique social group within a given trapping location. Monkey IDs from the St. Kitts Biomedical Research Foundation are prefaced with 'SKBRF' and followed by that monkey's colony ID from the Foundation, and wild-trapped monkeys from St. Kitts & Nevis are prefaced by 'VWP' and followed by a number '0:1' indicating island of origin, and then a unique number 'XXXX' assigned to each monkey.}
#'   \item{pop}{A generic population distinction used in larger analyses.}
#'   \item{region}{This is a regional indicator midway between country and group. These may be based on geo-political divisions or rougher regional divisions based on local ecogeographic variation.}
#'   \item{country}{Country in which each monkey was trapped.}
#'   \item{taxon}{Currently accepted species or subspecies status, based on Groves 2001. These taxa are in dispute, and may be updated in subsequent package versions. For simplicity in graphical data representations, only the lowest-level taxonomic category - species or subspecies - is included here.}
#'   \item{population}{Population designations for savanna monkeys in the southern expansion as used in Gagnon et al. 2022}
#' }
#' @source <https://datadryad.org/dataset/doi:10.5061/dryad.k3j9kd59z>
#' @references \url{https://doi.org/10.1098/rspb.2022.1254} \url{https://doi.org/10.1038/ng.3980}
"gagnon22pop"

#' Variant calls in the \emph{UCP1} gene region for savanna monkeys (\emph{Chlorocebus} spp.)
#'
#' A VCF file representing a subset of the IVRC SNP data around the \emph{UCP1} gene region for 73 savanna monkeys representing the southern expansion of the genus from Kenya through South Africa.
#'
#' The whole genome VCF data for 163 savanna monkeys generated for Svardal et al. 2017 are too large to be included in the package, but can be downloaded from the European Variation Archive under accession PRJEB22988 \url{https://www.ebi.ac.uk/eva/?eva-study=PRJEB22988}
#'
#' Instructions for using this VCF to isolate particular regions of the genome for analysis comparable to Gagnon et al. 2022 are available in the associated vignette and on Dryad.
#'
#' @format ## `gagnon22vcf`
#' A file containing 826 variants in the \emph{UCP1} gene region - 7:87482195-87512665 - for 73 savanna monkeys
#'
#' @source <https://datadryad.org/dataset/doi:10.5061/dryad.k3j9kd59z>
#' @references \url{https://doi.org/10.1098/rspb.2022.1254} \url{https://doi.org/10.1038/ng.3980}
"gagnon22vcf"

#' Population panel for whole genome savanna monkey sequences from Svardal et al. 2017
#'
#' A file with population data associated with the IVRC SNP data for 163 savanna monkeys whole genome sequenced analyzed in Svardal et al. 2017.
#'
#' Instructions for using this population panel in association with the Svardal dataset for analyses are available in the vignette.
#'
#' @format ## `svardal17pop`
#' A data frame with 163 rows and 6 columns:
#' \describe{
#'   \item{sample}{This is the equivalent to `animal_id`. These are unique IDs given to each sampled savanna monkey. To avoid replication of numbers, samples collected in Ethiopia in the 1970s and in South Africa prior to 2009 were given a prefix ("TT", for Trudy Turner). In those samples, population/group membership is delineated by the letter(s), with unique numbers for each individual within a given population/group. Subsequent collections in Kenya in the 1970s use the naming convention 'V' for vervet, 'K' for Kenya, 'A:D' for population, and then numbers 'XXXX', which are unique for each monkey. Collections by UCLA and afterwards use the naming convention 'V' for vervet, 'WW' a one-or-two-letter code indicating nation of origin, 'X' a one-letter code indicating a unique trapping location or population within country, and 'YZZZ' being a unique number assigned to each monkey wherein 'Y' is generally an indicator of a unique social group within a given trapping location. Monkey IDs from the St. Kitts Biomedical Research Foundation are prefaced with 'SKBRF' and followed by that monkey's colony ID from the Foundation, and wild-trapped monkeys from St. Kitts & Nevis are prefaced by 'VWP' and followed by a number '0:1' indicating island of origin, and then a unique number 'XXXX' assigned to each monkey.}
#'   \item{pop}{A generic population distinction used in larger analyses.}
#'   \item{region}{This is a regional indicator midway between country and group. These may be based on geo-political divisions or rougher regional divisions based on local ecogeographic variation.}
#'   \item{country}{Country in which each monkey was trapped.}
#'   \item{taxon}{Currently accepted species or subspecies status, based on Groves 2001. These taxa are in dispute, and may be updated in subsequent package versions. For simplicity in graphical data representations, only the lowest-level taxonomic category - species or subspecies - is included here.}
#'   \item{population}{Population designations for savanna monkeys in the southern expansion as used in Gagnon et al. 2022}
#' }
#' @source <https://www.ebi.ac.uk/eva/?eva-study=PRJEB22988>
#' @references \url{https://doi.org/10.1038/ng.3980}
"svardal17pop"

#' Vervet stable isotope data from Loudon et al. 2014
#'
#' A file with stable isotope data from hair collected from 96 wild vervet monkeys from 8 sites in South Africa as part of IVRC collections, as analyzed in Loudon et al. 2014.
#'
#' Instructions for using these data to replicate aspects of the Loudon analysis are available in the vignette.
#'
#' @format ## `loudon14isotopes`
#' A data frame with 96 rows and 5 columns:
#' \describe{
#'   \item{animal_id}{These are unique IDs given to each sampled savanna monkey. Monkeys sampled in South Africa prior to 2009 were given a prefix ("TT", for Trudy Turner). In those samples, population/group membership is delineated by the letter(s), with unique numbers for each individual within a given population/group.}
#'   \item{site}{Name of the sampling site.}
#'   \item{anthro_input}{A categorical indicator of the degree of anthropogenic impacts faced by monkeys at each site.}
#'   \item{C_d13}{Carbon-13/Carbon-12 ratio from hair expressed in parts per thousand relative to the PeeDee Belemite (PDB) standards.}
#'   \item{N_d15}{Nitrogen-15/Nitrogen-14 ratio from hair expressed in parts per thousand relative to atmospheric N2 standards.}
#' }
#' @source <https://doi.org/10.1371/journal.pone.0100758>
#' @references \url{https://doi.org/10.1371/journal.pone.0100758}
"loudon14isotopes"

#' Vervet hair corticol data from Fourie et al. 2015
#'
#' A file with hair cortisol data derived from  from hair collected from 74 wild vervet monkeys from 17 sites in South Africa as part of IVRC collections, as analyzed in Fourie et al. 2015.
#'
#' Instructions for using these data to replicate aspects of the Loudon analysis are available in the vignette.
#'
#' @format ## `fourie15haircort`
#' A data frame with 73 rows and 6 columns:
#' \describe{
#'   \item{animal_id}{These are unique IDs given to each sampled savanna monkey. Monkeys sampled in South Africa prior to 2009 were given a prefix ("TT", for Trudy Turner). In those samples, population/group membership is delineated by the letter(s), with unique numbers for each individual within a given population/group.}
#'   \item{group}{Name of the sampling site or group sampled - in this case these are the same.}
#'   \item{hi_score}{'Human Impact Index', measured as added total of items 'agri', 'humfood', 'rubbish', 'provision', and 'humact'.}
#'   \item{hi_group}{Binned values of item 'hi_index' into categories Low, Moderate, and High.}
#'   \item{sex}{Sex as estimated by genital inspection and/or presence of secondary sexual characteristics.}
#'   \item{hair_cort}{Hair cortisol content (measured in ng/mg) from hair follicles as measured by ELISA. Methods available in Fourie et al. 2015.}
#' }
#' @source <https://doi.org/10.1007/s10329-015-0486-y>
#' @references \url{https://doi.org/10.1007/s10329-015-0486-y}
"fourie15haircort"

#'  Worldwide savanna monkey (\emph{Chlorocebus} spp.) sample and data availability
#'
#'  The complete IVRC sample and data availability for over 2,500 wild and captive vervet monkeys.
#'
#'  @format ## `vervsource`
#'  A data frame with 2532 observations on the following 84 variables.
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
#'    \item{samples_accessioned}{Indicator of where known samples are accessioned. Confirmation of sample accession location is given in individual sample type columns. Note (dated 15DEC2026) that samples archived at `IVRCSA_UCLA` will not be confirmed until inventory occurs in 2027, and `VMSA_BUNWU` will not be confirmed until accessioning to SANBI.}
#'}
#'@source See `vignette("references_ivrc")` for a history of these collections and associated reference, and `vignette("vervets")` for details on how to use this dataset to ascertain sample availability for experimental design.
#'
#'@references
#' See `vignette("references_ivrc")` for a comprehensive list of references.
#'
#' Key references about sample collection, storage, and use overall, include:
#'
#' Jasinska AJ, Schmitt CA, Service SK, Cantor RM, Dewar K, Jentsch DJ, Kaplan JR, Turner TR, Warren WC, Weinstock, GM, Woods RP, and Freimer NB. 2013. Systems biology of the vervet monkey. \emph{ILAR / Natl Res Council} 54: 122-143. \url{https://doi.org/10.1093/ilar/ilt049}
#'
#' Jasinska AJ. 2019. Biological resources for genomic investigation in the vervet monkey (\emph{Chlorocebus}). In Turner TR, Schmitt CA, Cramer JD (eds.), \emph{Savanna Monkeys: The Genus Chlorocebus}. Cambridge: Cambridge University Press. P16-30. \url{https://doi.org/10.1017/9781139019941}
"vervsource"
