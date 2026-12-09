\name{vervets}
\alias{vervets-data}
\docType{data}
\title{
Worldwide savanna monkey (\emph{Chlorocebus} spp.) sample and data availability
}
\description{
The complete IVRC sample and data availability for over 2,500 wild and captive vervet monkeys.
}
\usage{data("vervets")}
\format{
  A data frame with 2532 observations on the following 84 variables.
  \describe{
    \item{\code{animal_id}}{
    Animal IDs are unique IDs given to each sampled savanna monkey.

    To avoid replication of numbers, samples collected in Ethiopia in the 1970s and in South Africa prior to 2009 were given a prefix ("TT", for Trudy Turner). In those samples, population/group membership is delineated by the letter(s), with unique numbers for each individual within a given population/group.

    Subsequent collections in Kenya in the 1970s use the naming convention 'V' for vervet, 'K' for Kenya, 'A:D' for population, and then numbers 'XXXX', which are unique for each monkey.

    Collections by UCLA and afterwards use the naming convention 'V' for vervet, 'WW' a one-or-two-letter code indicating nation of origin, 'X' a one-letter code indicating a unique trapping location or population within country, and 'YZZZ' being a unique number assigned to each monkey wherein 'Y' is generally an indicator of a unique social group within a given trapping location.

    Monkey IDs from the St. Kitts Biomedical Research Foundation are prefaced with 'SKBRF' and followed by that monkey's colony ID from the Foundation, and wild-trapped monkeys from St. Kitts & Nevis are prefaced by 'VWP' and followed by a number '0:1' indicating island of origin, and then a unique number 'XXXX' assigned to each monkey.}
    \item{\code{retrap}}{Indicator regarding whether the record indicates an initial trapping event \code{0}, or a re-trapping of an already-recorded individual \code{1}. If only one record is required for each individual, we recommend filtering to include only \code{0}.}
    \item{\code{sex}}{Sex as estimated by genital inspection and/or presence of secondary sexual characteristics.}
    \item{\code{dental_age}}{Dental age category as estimated by eruption status of permanent adult dentition. See Table 2 in Turner et al., 2018 for a clear outline of which teeth indicate which age category.}
    \item{\code{age_chron_est}}{Estimated age, in months, based on mean estimated time of eruption for indicator teeth. See Table 2 in Turner et al., 2018 for associated ranges.}
    \item{\code{taxon}}{Currently accepted species or subspecies status, based on Groves 2001. These taxa are in dispute, and may be updated in subsequent package versions.}
    \item{\code{collection}}{An indicator regarding the funded collection period during which an animal was sampled.}
    \item{\code{group}}{Distinct social group individual animals are estimated to be a member of during time of collection.}
    \item{\code{region}}{This is a regional indicator midway between country and group. These may be based on geo-political divisions or rougher regional divisions based on local ecogeographic variation.}
    \item{\code{country}}{Country in which each monkey was trapped.}
    \item{\code{date}}{Date on which the monkey was trapped.}
    \item{\code{long}}{Longitude of trapping location as measured in decimal degrees by GPS.}
    \item{\code{lat}}{Latitude of trapping location as measured in decimal degrees by GPS.}
    \item{\code{elevation}}{Elevation of GPS-measured trapping location in meters above sea level.}
    \item{\code{mass_kg}}{Body mass in kilograms as collected using a hanging or digital scale.}
    \item{\code{body_length}}{Body length in centimeters as measured using a tape measure from external occipital protuberance to the base of the tail.}
    \item{\code{vervmorph}}{Measurements available in the `vervmoph` dataset in this package.}
    \item{\code{turner18}}{Measurements available in the `turner18` dataset in this package. This is a subset of the `vervmorph` dataset.}
    \item{\code{turner97}}{Measurements available in the `turner97` dataset in this package. This is a subset of the `vervmorph` dataset.}
    \item{\code{gagnon22}}{Inclusion in the `gagnon22` dataset in this package, indicative of inclusion in the `gagnon22pop` and `gagnon22vcf` datasets and analysis in Gagnon et al. (2022).}
    \item{\code{svardal17}}{Inclusion in the `svardal17pop` dataset in this package, indicative of the availability of whole genome data and analyses from the Svardal et al. (2017).}
    \item{\code{jasinska20mb}}{Inclusion in the microbiome analyses from Jasinska et al. (2020).}
    \item{\code{wgs}}{Indicator of whether whole genome sequencing data are publicly available.}
    \item{\code{wgs_coverage}}{Depth of coverage for associated publicly available whole genome sequence data.}
    \item{\code{svardal17_sra_sampleid}}{SRA SampleID accession number for associated individual, associated with whole genome sequencing data generated for Svardal et al. (2017).}
    \item{\code{svardal17_sra_bioproject}}{SRA BioProject accession number associated with whole genome sequencing data generated for Svardal et al. (2017).}
    \item{\code{svardal17_srr_accession}}{SRR accession number associated with whole genome sequencing data generated for Svardal et al. (2017).}
    \item{\code{jasinska20_mims_sampleid_fecal}}{SRA SampleID accession number for associated fecal microbiome 16S sequence data, associated with Jasinska et al. (2020).}
    \item{\code{jasinska20_mims_sampleid_vaginal}}{SRA SampleID accession number for associated vaginal microbiome 16S sequence data, associated with Jasinska et al. (2020).}
    \item{\code{jasinska20_mims_sampleid_penile}}{SRA SampleID accession number for associated penile microbiome 16S sequence data, associated with Jasinska et al. (2020).}
    \item{\code{jasinska20_mims_sampleid_rectal}}{SRA SampleID accession number for associated rectal microbiome 16S sequence data, associated with Jasinska et al. (2020).}
    \item{\code{jasinska20_sra_bioproject}}{SRA BioProject accession number associated with microbiome sequencing data generated for Jasinska et al. (2020).}
    \item{\code{paxdna}}{}
    \item{\code{dna_3ug}}{}
    \item{\code{dna_30ug}}{}
    \item{\code{paxrna}}{}
    \item{\code{plasma}}{}
    \item{\code{serum}}{}
    \item{\code{serum_clot}}{}
    \item{\code{plasma_clot}}{}
    \item{\code{pbmc}}{}
    \item{\code{buffy_coat}}{}
    \item{\code{csf}}{}
    \item{\code{csf_rating}}{}
    \item{\code{tissue_ear}}{}
    \item{\code{tissue_thigh}}{}
    \item{\code{tissue_earnotch}}{}
    \item{\code{fibroblast_cell_line}}{}
    \item{\code{rectal_swab}}{}
    \item{\code{vaginal_swab}}{}
    \item{\code{penile_swab}}{}
    \item{\code{buccal_swab}}{}
    \item{\code{tongue_swab}}{}
    \item{\code{nasal_swab}}{}
    \item{\code{feces_sterile}}{}
    \item{\code{feces_ground}}{}
    \item{\code{urine}}{}
    \item{\code{hair_cort}}{}
    \item{\code{hair_trudy}}{}
    \item{\code{isocodestix}}{}
    \item{\code{dbs}}{}
    \item{\code{videos_trap_behavior}}{}
    \item{\code{videos_trap_num}}{}
    \item{\code{pic_body}}{}
    \item{\code{pic_face}}{}
    \item{\code{pic_genitalia}}{}
    \item{\code{pic_belly}}{}
    \item{\code{siv_typed}}{}
    \item{\code{stlv_typed}}{}
    \item{\code{siv_status}}{}
    \item{\code{loudon14isotopes}}{}
    \item{\code{fourie15haircort}}{}
    \item{\code{jasinska_rnaseq}}{}
    \item{\code{jasinska_cytokines}}{}
    \item{\code{jasinska_mb_fecal}}{}
    \item{\code{jasinska_mb_penile}}{}
    \item{\code{jasinska_mb_rectal}}{}
    \item{\code{jasinska_mb_vaginal}}{}
    \item{\code{schmitt_xray}}{}
    \item{\code{schmitt_hormones}}{}
    \item{\code{schmitt_msats}}{}
    \item{\code{samples_available}}{}
    \item{\code{samples_accessioned}}{}
  }
}
\source{ See `vignette("references_ivrc")`.
}
\references{ See `vignette("references_ivrc")`.
}
\examples{
data(vervets)
str(vervets)
}
\keyword{datasets}
