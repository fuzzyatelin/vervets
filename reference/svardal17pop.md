# Population panel for whole genome savanna monkey sequences from Svardal *et al*. 2017

A dataset with population data associated with the IVRC SNP data for 163
savanna monkeys whole genome sequenced analyzed in Svardal *et al*.
2017.

## Usage

``` r
svardal17pop
```

## Format

A data frame with 163 rows and 6 columns:

- sample:

  This is the equivalent to \`animal_id\`. These are unique IDs given to
  each sampled savanna monkey. To avoid replication of numbers, samples
  collected in Ethiopia in the 1970s and in South Africa prior to 2009
  were given a prefix ("TT", for Trudy Turner). In those samples,
  population/group membership is delineated by the letter(s), with
  unique numbers for each individual within a given population/group.
  Subsequent collections in Kenya in the 1970s use the naming convention
  'V' for vervet, 'K' for Kenya, 'A:D' for population, and then numbers
  'XXXX', which are unique for each monkey. Collections by UCLA and
  afterwards use the naming convention 'V' for vervet, 'WW' a
  one-or-two-letter code indicating nation of origin, 'X' a one-letter
  code indicating a unique trapping location or population within
  country, and 'YZZZ' being a unique number assigned to each monkey
  wherein 'Y' is generally an indicator of a unique social group within
  a given trapping location. Monkey IDs from the St. Kitts Biomedical
  Research Foundation are prefaced with 'SKBRF' and followed by that
  monkey's colony ID from the Foundation, and wild-trapped monkeys from
  St. Kitts & Nevis are prefaced by 'VWP' and followed by a number '0:1'
  indicating island of origin, and then a unique number 'XXXX' assigned
  to each monkey.

- pop:

  A generic population distinction used in larger analyses.

- region:

  This is a regional indicator midway between country and group. These
  may be based on geo-political divisions or rougher regional divisions
  based on local ecogeographic variation.

- country:

  Country in which each monkey was trapped.

- taxon:

  Currently accepted species or subspecies status, based on Groves 2001.
  These taxa are in dispute, and may be updated in subsequent package
  versions. For simplicity in graphical data representations, only the
  lowest-level taxonomic category - species or subspecies - is included
  here.

- population:

  Population designations for savanna monkeys in the southern expansion
  as used in Gagnon et al. 2022

## Source

\<https://www.ebi.ac.uk/eva/?eva-study=PRJEB22988\>

## Details

Instructions for using this population panel in association with the
Svardal dataset for analyses are available in the vignette.

## References

Svardal H, Jasinska AJ, Apetrei C, Coppola G, Huang Y, Schmitt CA,
Jacquelin B, Müller-Trutwin M, Weinstock G, Grobler JP, Wilson RK,
Turner TR, Warren WC, Freimer NB, & Nordborg M. 2017 Ancient
hybridization and strong adaptation to viruses across African vervet
monkey populations. *Nature Genetics* 49: 1705–1713.
[doi:10.1038/ng.3980](https://doi.org/10.1038/ng.3980)
