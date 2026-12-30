# Worldwide savanna monkey (*Chlorocebus* spp.) sample and data availability

The complete IVRC sample and data availability for over 2,500 wild and
captive vervet monkeys.

## Usage

``` r
vervsource
```

## Format

A data frame with 2532 rows and 84 variables:

- animal_id:

  Animal IDs are unique IDs given to each sampled savanna monkey.

  To avoid replication of numbers, samples collected in Ethiopia in the
  1970s and in South Africa prior to 2009 were given a prefix ("TT", for
  Trudy Turner). In those samples, population/group membership is
  delineated by the letter(s), with unique numbers for each individual
  within a given population/group.

  Subsequent collections in Kenya in the 1970s use the naming convention
  'V' for vervet, 'K' for Kenya, 'A:D' for population, and then numbers
  'XXXX', which are unique for each monkey.

  Collections by UCLA and afterwards use the naming convention 'V' for
  vervet, 'WW' a one-or-two-letter code indicating nation of origin, 'X'
  a one-letter code indicating a unique trapping location or population
  within country, and 'YZZZ' being a unique number assigned to each
  monkey wherein 'Y' is generally an indicator of a unique social group
  within a given trapping location.

  Monkey IDs from the St. Kitts Biomedical Research Foundation are
  prefaced with 'SKBRF' and followed by that monkey's colony ID from the
  Foundation, and wild-trapped monkeys from St. Kitts & Nevis are
  prefaced by 'VWP' and followed by a number '0:1' indicating island of
  origin, and then a unique number 'XXXX' assigned to each monkey.

- retrap:

  Indicator regarding whether the record indicates an initial trapping
  event `0`, or a re-trapping of an already-recorded individual `1`. If
  only one record is required for each individual, we recommend
  filtering to include only `0`.

- sex:

  Sex as estimated by genital inspection and/or presence of secondary
  sexual characteristics.

- dental_age:

  Dental age category as estimated by eruption status of permanent adult
  dentition. See Table 2 in Turner et al., 2018 for a clear outline of
  which teeth indicate which age category.

- age_chron_est:

  Estimated age, in months, based on mean estimated time of eruption for
  indicator teeth. See Table 2 in Turner et al., 2018 for associated
  ranges.

- taxon:

  Currently accepted species or subspecies status, based on Groves 2001.
  These taxa are in dispute, and may be updated in subsequent package
  versions.

- collection:

  An indicator regarding the funded collection period during which an
  animal was sampled.

- group:

  Distinct social group individual animals are estimated to be a member
  of during time of collection.

- region:

  This is a regional indicator midway between country and group. These
  may be based on geo-political divisions or rougher regional divisions
  based on local ecogeographic variation.

- country:

  Country in which each monkey was trapped.

- date:

  Date on which the monkey was trapped.

- long:

  Longitude of trapping location as measured in decimal degrees by GPS.

- lat:

  Latitude of trapping location as measured in decimal degrees by GPS.

- elevation:

  Elevation of GPS-measured trapping location in meters above sea level.

- mass_kg:

  Body mass in kilograms as collected using a hanging or digital scale.

- body_length:

  Body length in centimeters as measured using a tape measure from
  external occipital protuberance to the base of the tail.

- vervmorph:

  Measurements available in the \`vervmoph\` dataset in this package.

- turner18:

  Measurements available in the \`turner18\` dataset in this package.
  This is a subset of the \`vervmorph\` dataset.

- turner97:

  Measurements available in the \`turner97\` dataset in this package.
  This is a subset of the \`vervmorph\` dataset.

- gagnon22:

  Inclusion in the \`gagnon22\` dataset in this package, indicative of
  inclusion in the \`gagnon22pop\` and \`gagnon22vcf\` datasets and
  analysis in Gagnon et al. (2022).

- svardal17:

  Inclusion in the \`svardal17pop\` dataset in this package, indicative
  of the availability of whole genome data and analyses from the Svardal
  et al. (2017).

- jasinska20mb:

  Inclusion in the microbiome analyses from Jasinska et al. (2020).

- wgs:

  Indicator of whether whole genome sequencing data are publicly
  available.

- wgs_coverage:

  Depth of coverage for associated publicly available whole genome
  sequence data.

- svardal17_sra_sampleid:

  SRA SampleID accession number for associated individual, associated
  with whole genome sequencing data generated for Svardal et al. (2017).

- svardal17_sra_bioproject:

  SRA BioProject accession number associated with whole genome
  sequencing data generated for Svardal et al. (2017).

- svardal17_srr_accession:

  SRR accession number associated with whole genome sequencing data
  generated for Svardal et al. (2017).

- jasinska20_mims_sampleid_fecal:

  SRA SampleID accession number for associated fecal microbiome 16S
  sequence data, associated with Jasinska et al. (2020).

- jasinska20_mims_sampleid_vaginal:

  SRA SampleID accession number for associated vaginal microbiome 16S
  sequence data, associated with Jasinska et al. (2020).

- jasinska20_mims_sampleid_penile:

  SRA SampleID accession number for associated penile microbiome 16S
  sequence data, associated with Jasinska et al. (2020).

- jasinska20_mims_sampleid_rectal:

  SRA SampleID accession number for associated rectal microbiome 16S
  sequence data, associated with Jasinska et al. (2020).

- jasinska20_sra_bioproject:

  SRA BioProject accession number associated with microbiome sequencing
  data generated for Jasinska et al. (2020).

- jasinska20_sra_accession:

  SRR accession number associated with 16S microbiome sequencing data
  generated for Jasinska et al. (2020).

- paxdna:

  Indicator of potential availability of sample PAXgene Blood DNA tube
  for individual savanna monkeys, where `0` indicates no availability,
  and `1` indicates at least one *may be* available. Confirmed
  availability is indicated by the presence of the repository name
  (i.e., `IVRCSA_UCLA` rather than `1`).

- dna_3ug:

  Indicator of the availability of extracted high molecular weight DNA
  above 3 ug for individual savanna monkeys, where `0` indicates no
  availability, and `1` indicates that such DNA is available.

- dna_30ug:

  Indicator of the availability of extracted high molecular weight DNA
  above 30 ug for individual savanna monkeys, where `0` indicates no
  availability, and `1` indicates that such DNA is available.

- paxrna:

  Indicator of potential availability of sample PAXgene Blood DNA tube
  for individual savanna monkeys, where `0` indicates no availability,
  and `1` indicates at least one *may be* available. Confirmed
  availability is indicated by the presence of the repository name
  (i.e., `IVRCSA_UCLA` rather than `1`).

- plasma:

  Indicator of potential availability of spun down plasma from EDTA
  purple-top blood tube for individual savanna monkeys, where `0`
  indicates no availability, and `1` indicates at least one *may be*
  available. Confirmed availability is indicated by the presence of the
  repository name (i.e., `IVRCSA_UCLA` rather than `1`).

- serum:

  Indicator of potential availability of spun down serum from EDTA
  red-top blood tube for individual savanna monkeys, where `0` indicates
  no availability, and `1` indicates at least one *may be* available.
  Confirmed availability is indicated by the presence of the repository
  name (i.e., `IVRCSA_UCLA` rather than `1`).

- serum_clot:

  Indicator of potential availability of blood clot from spun down
  red-top blood tube for individual savanna monkeys, where `0` indicates
  no availability, and `1` indicates at least one *may be* available.
  Confirmed availability is indicated by the presence of the repository
  name (i.e., `IVRCSA_UCLA` rather than `1`).

- plasma_clot:

  Indicator of potential availability of blood clot from spun down EDTA
  purple-top blood tube for individual savanna monkeys, where `0`
  indicates no availability, and `1` indicates at least one *may be*
  available. Confirmed availability is indicated by the presence of the
  repository name (i.e., `IVRCSA_UCLA` rather than `1`).

- pbmc:

  Indicator of potential availability of peripheral blood mononuclear
  cells (PBMC) for individual savanna monkeys, where `0` indicates no
  availability, and `1` indicates at least one *may be* available.
  Confirmed availability is indicated by the presence of the repository
  name (i.e., `IVRCSA_UCLA` rather than `1`).

- buffy_coat:

  Indicator of potential availability of buffy coat samples for
  individual savanna monkeys, where `0` indicates no availability, and
  `1` indicates at least one *may be* available. Confirmed availability
  is indicated by the presence of the repository name (i.e.,
  `IVRCSA_UCLA` rather than `1`).

- csf:

  Indicator of potential availability of cerebro-spinal fluid collected
  via cervical extraction from individual savanna monkeys, where `0`
  indicates no availability, and `1` indicates at least one *may be*
  available. Confirmed availability is indicated by the presence of the
  repository name (i.e., `IVRCSA_UCLA` rather than `1`).

- csf_rating:

  Color rating for associated CSF sample, indicative of level of blood
  contamination of the CSF sample, ranging from `Completely Clear` to
  `Discernable Tinge` to `Pink` to `Red` to `Bloody`.

- tissue_ear:

  Indicator of potential availability of 3-mm ear tissue punch in
  preservation buffer from individual savanna monkeys, where `0`
  indicates no availability, and `1` indicates at least one *may be*
  available. Confirmed availability is indicated by the presence of the
  repository name (i.e., `IVRCSA_UCLA` rather than `1`).

- tissue_thigh:

  Indicator of potential availability of 3-mm thigh tissue punch in
  preservation buffer from individual savanna monkeys, where `0`
  indicates no availability, and `1` indicates at least one *may be*
  available. Confirmed availability is indicated by the presence of the
  repository name (i.e., `IVRCSA_UCLA` rather than `1`).

- tissue_earnotch:

  Indicator of potential availability of ear notch in preservation
  buffer from individual savanna monkeys, where `0` indicates no
  availability, and `1` indicates at least one *may be* available. All
  ear notches are stored at the Department of Genetics at the University
  of the Free State, under the curation of Dr. J. Paul Grobler.

- fibroblast_cell_line:

  Indicator of potential availability of fibroblast cell line derived
  from individual savanna monkeys, where `0` indicates no availability,
  and `1` indicates *potential* availability. Confirmed availability is
  indicated by the presence of the repository name (i.e., `IVRCSA_UCLA`
  rather than `1`).

- rectal_swab:

  Indicator of potential availability of rectal swab from individual
  savanna monkeys, where `0` indicates no availability, and `1`
  indicates at least one *may be* available. Confirmed availability is
  indicated by the presence of the repository name (i.e., `IVRCSA_UCLA`
  rather than `1`).

- vaginal_swab:

  Indicator of potential availability of vaginal swab from individual
  savanna monkeys, where `0` indicates no availability, and `1`
  indicates at least one *may be* available. Confirmed availability is
  indicated by the presence of the repository name (i.e., `IVRCSA_UCLA`
  rather than `1`).

- penile_swab:

  Indicator of potential availability of penile swab from individual
  savanna monkeys, where `0` indicates no availability, and `1`
  indicates at least one *may be* available. Confirmed availability is
  indicated by the presence of the repository name (i.e., `IVRCSA_UCLA`
  rather than `1`).

- buccal_swab:

  Indicator of potential availability of buccal swab from individual
  savanna monkeys, where `0` indicates no availability, and `1`
  indicates at least one *may be* available. Confirmed availability is
  indicated by the presence of the repository name (i.e., `IVRCSA_UCLA`
  rather than `1`).

- tongue_swab:

  Indicator of potential availability of tongue swab from individual
  savanna monkeys, where `0` indicates no availability, and `1`
  indicates at least one *may be* available. Confirmed availability is
  indicated by the presence of the repository name (i.e., `IVRCSA_UCLA`
  rather than `1`).

- nasal_swab:

  Indicator of potential availability of nasal swab from individual
  savanna monkeys, where `0` indicates no availability, and `1`
  indicates at least one *may be* available. Confirmed availability is
  indicated by the presence of the repository name (i.e., `IVRCSA_UCLA`
  rather than `1`).

- feces_sterile:

  Indicator of potential availability of sterile feces collected via
  digital extraction from the rectum from individual savanna monkeys,
  where `0` indicates no availability, and `1` indicates at least one
  *may be* available. Confirmed availability is indicated by the
  presence of the repository name (i.e., `IVRCSA_UCLA` rather than `1`).

- feces_ground:

  Indicator of potential availability of a fecal sample collected from
  the ground confirmed to be from individual savanna monkeys, where `0`
  indicates no availability, and `1` indicates at least one *may be*
  available. Confirmed availability is indicated by the presence of the
  repository name (i.e., `IVRCSA_UCLA` rather than `1`).

- urine:

  Indicator of potential availability of a urine sample from individual
  savanna monkeys, where `0` indicates no availability, and `1`
  indicates at least one *may be* available. Confirmed availability is
  indicated by the presence of the repository name (i.e., `IVRCSA_UCLA`
  rather than `1`).

- hair_cort:

  Indicator of potential availability of hair samples stored in a foil
  bag, intended for hormone derivation, from individual savanna monkeys,
  where `0` indicates no availability, and `1` indicates at least one
  *may be* available. Confirmed availability is indicated by the
  presence of the repository name (i.e., `IVRCSA_UCLA` rather than `1`).

- hair_trudy:

  Indicator of potential availability of hair samples stored in white
  paper envelopes from individual savanna monkeys, where `0` indicates
  no availability, and `1` indicates at least one *may be* available.
  Confirmed availability is indicated by the presence of the repository
  name (i.e., `IVRCSA_UCLA` rather than `1`).

- isocodestix:

  Indicator of potential availability of IsoCode Stix for DNA
  preservation from individual savanna monkeys, where `0` indicates no
  availability, and `1` indicates at least one *may be* available.
  Confirmed availability is indicated by the presence of the repository
  name (i.e., `IVRCSA_UCLA` rather than `1`).

- dbs:

  Indicator of potential availability of dried blood spots (DBS) stored
  in foil bags with silica packets from individual savanna monkeys,
  where `0` indicates no availability, and `1` indicates at least one
  *may be* available. Confirmed availability is indicated by the
  presence of the repository name (i.e., `IVRCSA_UCLA` rather than `1`).

- videos_trap_behavior:

  Indicator of availability of transcribed behavioral data from video
  recordings of individual savanna monkeys while in traps, where `0`
  indicates no availability, and `1` indicates video transcription has
  been completed and is available.

- videos_trap_num:

  File number of individual in-trap videos in the UCLA archives.

- pic_body:

  Indicator of availability of digital photograph of individual savanna
  monkey body laid out on the left side, where `0` indicates no
  availability, and `1` indicates a photograph was taken and is
  archived. All photographs were taken with a Munsell color chart.

- pic_face:

  Indicator of availability of digital photograph of individual savanna
  monkey face, where `0` indicates no availability, and `1` indicates a
  photograph was taken and is archived. All photographs were taken with
  a Munsell color chart.

- pic_genitalia:

  Indicator of availability of digital photograph of individual savanna
  monkey genitalia, where `0` indicates no availability, and `1`
  indicates a photograph was taken and is archived. All photographs were
  taken with a Munsell color chart.

- pic_belly:

  Indicator of availability of digital photograph of individual savanna
  monkey belly, where `0` indicates no availability, and `1` indicates a
  photograph was taken and is archived. All photographs were taken with
  a Munsell color chart.

- siv_typed:

  Indicator of SIV (Simian Immunodeficiency Virus) typing, where `pos`
  indicates the monkey tested positive for the presence of SIV, and
  `neg` indicates they tested negative for the presence of SIV.

- stlv_typed:

  Indicator of STLV (Simian T-Lymphotropic Virus) typing, where `pos`
  indicates the monkey tested positive for the presence of STLV, and
  `neg` indicates they tested negative for the presence of STLV.

- siv_status:

  Indicator of final SIV (Simian Immunodeficiency Virus) typing status,
  where `POS` indicates the monkey tested positive for the presence of
  SIV, and `NEG` indicates they tested negative for the presence of SIV.

- loudon14isotopes:

  Inclusion in the \`loudon14isotopes\` dataset in this package,
  indicative of the availability of stable isotope data from Loudon et
  al. (2014).

- fourie15haircort:

  Inclusion in the \`fourie15haircort\` dataset in this package,
  indicative of the availability of hair cortisol data from Fourie et
  al. (2015).

- jasinska_rnaseq:

  Indicator of availability of unpublished low-pass RNAseq data for
  individual savanna monkeys, where `0` indicates no availability, and
  `1` indicates availability. Contact Dr. Anna J. Jasinska for access.

- jasinska_cytokines:

  Indicator of availability of published cytokine data for individual
  savanna monkeys, where `0` indicates no availability, and `1`
  indicates availability. Contact Dr. Anna J. Jasinska for access.

- jasinska_mb_fecal:

  Indicator of availability of published 16S microbiome data dervied
  from sterile fecal samples digitally collected from the recta of
  individual savanna monkeys, where `0` indicates no availability, and
  `1` indicates availability. Contact Dr. Anna J. Jasinska for access,
  or see \`jasinska20_mims_sampleid_fecal\`.

- jasinska_mb_penile:

  Indicator of availability of published 16S microbiome data dervied
  from penile swabs of individual savanna monkeys, where `0` indicates
  no availability, and `1` indicates availability. Contact Dr. Anna J.
  Jasinska for access, or see \`jasinska20_mims_sampleid_penile\`.

- jasinska_mb_rectal:

  Indicator of availability of published 16S microbiome data dervied
  from rectal swabs of individual savanna monkeys, where `0` indicates
  no availability, and `1` indicates availability. Contact Dr. Anna J.
  Jasinska for access, or see \`jasinska20_mims_sampleid_rectal\`.

- jasinska_mb_vaginal:

  Indicator of availability of published 16S microbiome data dervied
  from vaginal swabs of individual savanna monkeys, where `0` indicates
  no availability, and `1` indicates availability. Contact Dr. Anna J.
  Jasinska for access, or see \`jasinska20_mims_sampleid_vaginal\`.

- schmitt_xray:

  Indicator of availability of unpublished radiographs for individual
  savanna monkeys, where `0` indicates no availability, and `1`
  indicates availability. Contact Dr. Christopher A. Schmitt for access.

- schmitt_hormones:

  Indicator of availability of unpublished hormone data - including
  testosterone, cortisol, progesterone, and estradiol - dervied from
  hair for individual savanna monkeys, where `0` indicates no
  availability, and `1` indicates availability. Contact Dr.
  Christopher A. Schmitt for access; not available until publication.

- schmitt_msats:

  Indicator of availability of unpublished nuclear microsatellite data
  dervied from plasma clots for individual savanna monkeys, where `0`
  indicates no availability, and `1` indicates availability. Contact Dr.
  Christopher A. Schmitt for access; not available until publication.

- samples_available:

  Indicator of whether any samples are availabile for an individual
  savanna monkey, where `0` indicates no availability, and `1` indicates
  the availability of at least one sample of any kind.

- samples_accessioned:

  Indicator of where known samples are accessioned. Confirmation of
  sample accession location is given in individual sample type columns.
  Note (dated 15DEC2026) that samples archived at \`UCLA_SBSR\` will not
  be confirmed until inventory occurs in 2027, and \`VMSA_BUNWU\` will
  not be confirmed until accessioning to SANBI.

## Source

See
<https://fuzzyatelin.github.io/vervets/articles/references_ivrc.html>
for a history of these collections and associated references, and
<https://fuzzyatelin.github.io/vervets/articles/vervets.html> for
details on how to use this dataset to ascertain sample availability for
experimental design.

## Details

Access to desired physical samples should be discussed/requested with
recommended contacts in the IVRC Collections and Reference List
(<https://fuzzyatelin.github.io/vervets/articles/references_ivrc.html>).
Keep in mind that sample requests generally require Memoranda of
Understanding (MOU) and Material Transfer Agreement (MTA) preparation
with repository institutions, and that those making the request will be
responsible for the costs associated with sample preparation and
shipping.

## References

See
<https://fuzzyatelin.github.io/vervets/articles/references_ivrc.html>
for a comprehensive list of source references.

Key references about sample collection, storage, and use overall,
include:

Jasinska AJ, Schmitt CA, Service SK, Cantor RM, Dewar K, Jentsch DJ,
Kaplan JR, Turner TR, Warren WC, Weinstock, GM, Woods RP, and Freimer
NB. 2013. Systems biology of the vervet monkey. *ILAR / Natl Res
Council* 54: 122-143.
[doi:10.1093/ilar/ilt049](https://doi.org/10.1093/ilar/ilt049)

Jasinska AJ. 2019. Biological resources for genomic investigation in the
vervet monkey (*Chlorocebus*). In Turner TR, Schmitt CA, Cramer JD
(eds.), *Savanna Monkeys: The Genus Chlorocebus*. Cambridge: Cambridge
University Press. P16-30.
[doi:10.1017/9781139019941](https://doi.org/10.1017/9781139019941)
