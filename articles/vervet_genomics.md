# Vervet Genetics/Genomics

![](figs/svardal_genomics.png)

[Trudy R. Turner](https://sites.uwm.edu/trudy/)’s work, which intiated
the collections included here as part of the International Vervet
Research Consortium (IVRC), began in 1973 with a focus on two data
types: morphometrics and genetics. When Dr. Turner joined forces with
[Nelson B. Freimer](https://profiles.ucla.edu/nelson.freimer) on his
NIH-funded efforts developing savanna monkeys as a biomedical genomics
resource, the IVRC was officially begun.

Since the beginning of their collaboration in 2009, we have developed
genetics/genomics datasets that run the gamut of methods available for
assessing genetic variation - various amplicons, mitogenomic data,
microsatellites, microbiome data, and whole genome data in various
formats.

## Genomic Data

One of the major goals of the IVRC has been to develop savanna monkeys
as a strong genomic model organism. This is built into the design of our
sampling, which includes the wild data included here from across the
African distribution of savanna monkeys, data from a historical
bottleneck that brought green monkeys (*Chlorocebus sabaeus*) to the
Caribbean islands of St. Kitts & Nevis, and the subsequent development
of a captive, pedigreed colony of green monkeys from St. Kitts & Nevis
at the [Vervet Research Colony
(VRC)](https://school.wakehealth.edu/departments/pathology/comparative-medicine/vervet-research-colony)
at Wake Forest School of Medicine. We believe this design can gives us
the statistical power to detect important health-related variants in
captivity (where genomic variation is low but discoverability is high
for links between genotype and phenotype), test those variants in a wild
and still-inbred population (St. Kitts & Nevis), and see how those
variants fare under natural and highly variable ecological conditions
(in Africa).

### *ChlSab1.1* reference genome

Details

![Phylogenetic relationships and population histories of savanna monkeys
from whole genome data, from Warren et al.
(2015)](figs/warren_genomes.png)

One of the first steps of developing savanna monkeys as a genomic
resource was our publication of the first savanna monkey reference
genome assembly,
[*Chl.Sab1.1*](https://mart.ensembl.org/Chlorocebus_sabaeus/Info/Index)
([GCF_000409795.2](https://ncbi.nlm.nih.gov/datasets/genome/GCF_000409795.2/)),
which was sequenced at the Washington University Genome Sequencing
Center from a captive green monkey (1994021; [BioSample ID
SAMN01760484](https://www.ncbi.nlm.nih.gov/biosample/SAMN01760484/);
[BioProject
PRJNA168621](https://www.ncbi.nlm.nih.gov/bioproject/168621)) in the
VRC, and published by [Warren et
al. (2015)](https://doi.org/10.1101/gr.192922.115).

All of the genomic and transcriptomic data referenced, linked to, and
contained in **`vervets`** v.0.0.0.999 are aligned to *ChlSab1.1*.
Knowing this is especially important as a new savanna monkey reference
assembly was recently released (*mChlSab1.0.hap1*;
[GCA_047676025.1](https://www.ncbi.nlm.nih.gov/datasets/genome/GCA_047676025.1/)),
sequenced from fibroblasts from monkey Y175 (who can be found in
`vervsource %>% dplyr::filter(animal_id == 'SKBRF_Y175')`; [BioSample ID
SAMN43048320](https://www.ncbi.nlm.nih.gov/biosample/SAMN43048320/);
[BioProject
PRJNA1159882](https://www.ncbi.nlm.nih.gov/bioproject/PRJNA1159882/))
from St. Kitts & Nevis, although sequencing data aligned to this
assembly has yet to be published.

Keep in mind: *genomic data aligned to different references may not be
validly compared*.

We will not download or otherwise work directly with the reference in
this vignette, but you can explore it easily through [the *Ensembl*
interface for
*ChlSab1.1*](https://mart.ensembl.org/Chlorocebus_sabaeus/Info/Index).

\

### Raw whole genome data

Details

The IVRC, so far, has generated whole genome sequence data for 163
savanna monkeys from our wild collections (see the figure at the top of
this vignette for a view of from where these individuals are sampled).
These data, published by [Svardal et
al. (2017)](https://doi.org/10.1038/ng.3980), are all publicly available
for download (they are too large to be included in the **`vervets`**
package).

For those who are interested in working with the raw whole genome data
and interfacing them with other phenotypes available the **`vervets`**
package (via the `animal_id`), we recommend using either the
[**`SRAdb`**](https://www.bioconductor.org/packages/release/bioc/html/SRAdb.html)
package, which provides quite a few helpful functions for querying and
downloading sequencing data in ***R***, or the
[**`sra-toolkit`**](https://github.com/ncbi/sra-tools/wiki) (which you
would use in your system’s Terminal or bash interface).

In the case of the **`vervets`** data, most identifiers necessary for
download from SRA are available in the **`vervets`** dataset
`vervsource`:

``` r

vervsource |>
  dplyr::filter(wgs == "1") |>
  dplyr::select(animal_id,wgs_coverage,svardal17_sra_bioproject,svardal17_sra_sampleid,svardal17_srr_accession)
```

    #>      animal_id wgs_coverage svardal17_sra_bioproject svardal17_sra_sampleid
    #> 1        A8518          4.0              PRJNA168527           SAMN01162285
    #> 2         AG23          3.7              PRJNA168522           SAMN01162251
    #> 3       AG5417         10.3              PRJNA168521           SAMN07763310
    #> 4       AGM126          4.1              PRJNA168522          SAMN01162265 
    #> 5       AGM127          4.5              PRJNA168522           SAMN01162262
    #> 6       AGM129          4.7              PRJNA168522           SAMN01162260
    #> 7       AGM130          4.6              PRJNA168522           SAMN01162263
    #> 8       AGM131          4.8              PRJNA168522           SAMN01162275
    #> 9       AGM136          4.5              PRJNA168522           SAMN01162261
    #> 10      AGM137          4.6              PRJNA168522           SAMN01162264
    #> 11      AGM141         10.1              PRJNA168522           SAMN07763312
    #> 12      AGM142          4.8              PRJNA168522           SAMN01162259
    #> 13      AGM143          4.0              PRJNA168522           SAMN01162267
    #> 14      AGM144          4.8              PRJNA168522           SAMN01162266
    #> 15       B5616          9.2              PRJNA168527           SAMN07763311
    #> 16       C2166          4.5              PRJNA168527           SAMN01162270
    #> 17       C2265          4.4              PRJNA168527           SAMN01162274
    #> 18       C2439          4.4              PRJNA168527           SAMN01162273
    #> 19  SKBRF_V952          2.6              PRJNA362602           SAMN06255991
    #> 20    VBOA1003          4.0              PRJNA168521           SAMN01162252
    #> 21    VBOA1005          4.9              PRJNA168521           SAMN01162235
    #> 22     VEA1001          4.5              PRJNA168472           SAMN01162211
    #> 23     VEA1002          4.6              PRJNA168472           SAMN01162203
    #> 24     VEA1003          4.7              PRJNA168472           SAMN01162213
    #> 25     VEA1004          4.9              PRJNA168472           SAMN01162199
    #> 26     VEA1005          4.6              PRJNA168472           SAMN01162205
    #> 27     VEA1007          4.4              PRJNA168472           SAMN01162207
    #> 28     VEA1008          4.4              PRJNA168472           SAMN01162216
    #> 29     VEB1009          6.6              PRJNA168472           SAMN01162214
    #> 30     VEB1010          6.4              PRJNA168472           SAMN01162217
    #> 31     VEB1011          2.0              PRJNA168472           SAMN01162208
    #> 32     VEB1012          4.4              PRJNA168472           SAMN01162215
    #> 33     VEB1013          4.3              PRJNA168472           SAMN01162209
    #> 34     VEB1014          4.4              PRJNA168472           SAMN01162202
    #> 35     VEB1015          4.3              PRJNA168472           SAMN01162201
    #> 36     VEC1016          9.2              PRJNA168472           SAMN05277892
    #> 37     VEC1017          4.3              PRJNA168472           SAMN01162212
    #> 38    VGA00002          3.7              PRJNA407948           SAMN07671834
    #> 39    VGA00006         10.8              PRJNA168527           SAMN01162282
    #> 40    VGA00010          4.1              PRJNA407948           SAMN07671835
    #> 41    VGA00019          3.5              PRJNA407948           SAMN07671836
    #> 42    VGA00021          4.2              PRJNA168527           SAMN01162278
    #> 43    VGA00025         27.8              PRJNA362602           SAMN06255992
    #> 44    VGA00085          4.3              PRJNA168527           SAMN01162268
    #> 45    VGA00090          4.3              PRJNA168527           SAMN01162287
    #> 46    VGA00092          4.0              PRJNA168527           SAMN01162276
    #> 47    VGA00098          4.3              PRJNA168527           SAMN01162279
    #> 48    VGA00100          4.3              PRJNA407948           SAMN07671837
    #> 49    VGA00101          4.5              PRJNA168527           SAMN01162269
    #> 50    VGA00107          3.9              PRJNA407948           SAMN07671838
    #> 51    VGA00114          4.3              PRJNA168527           SAMN01162272
    #> 52    VGA00138          4.5              PRJNA407948           SAMN07671839
    #> 53    VGA00142          4.5              PRJNA168527           SAMN01162277
    #> 54    VGA00146          4.6              PRJNA168527           SAMN01162280
    #> 55    VGA00151          3.6              PRJNA407948           SAMN07671840
    #> 56    VGA00152          4.4              PRJNA168527           SAMN01162286
    #> 57    VGA00153          3.9              PRJNA168527           SAMN01162281
    #> 58    VGA00155          4.1              PRJNA407948           SAMN07671841
    #> 59    VGA00156          5.0              PRJNA168527           SAMN01162271
    #> 60    VGHA1001          4.3              PRJNA168527           SAMN01162284
    #> 61    VGHB1002          2.3              PRJNA168527           SAMN01162283
    #> 62     VKA3055          4.6              PRJNA168521           SAMN01162228
    #> 63     VKB7174          4.2              PRJNA168521           SAMN01162245
    #> 64     VKC6251          4.2              PRJNA168521           SAMN01162227
    #> 65     VKD7361          4.5              PRJNA168521           SAMN01162221
    #> 66    VSAA2010          1.8              PRJNA168521           SAMN01162236
    #> 67    VSAA2015          6.0              PRJNA362602           SAMN06255993
    #> 68    VSAA2020          3.0              PRJNA362602           SAMN06255994
    #> 69    VSAB1003          4.5              PRJNA168521           SAMN01162256
    #> 70    VSAB2009          5.1              PRJNA362602           SAMN06255995
    #> 71    VSAB2010          4.7              PRJNA362602           SAMN06255996
    #> 72    VSAB2011          6.4              PRJNA362602           SAMN06255997
    #> 73    VSAB2012          5.3              PRJNA362602           SAMN06255998
    #> 74    VSAB2017          4.4              PRJNA168521           SAMN01162247
    #> 75    VSAB2023          5.2              PRJNA362602           SAMN06255999
    #> 76    VSAB3001          5.2              PRJNA362602           SAMN06256000
    #> 77    VSAB3004          5.6              PRJNA362602           SAMN06256001
    #> 78    VSAB5004          4.4              PRJNA362602           SAMN06256002
    #> 79    VSAB5005          4.0              PRJNA168521           SAMN01162234
    #> 80    VSAC1004          3.4              PRJNA362602           SAMN06256003
    #> 81    VSAC1012          4.8              PRJNA362602           SAMN06256004
    #> 82    VSAC1014          1.9              PRJNA168521           SAMN01162218
    #> 83    VSAC1015          5.1              PRJNA362602           SAMN06256005
    #> 84    VSAC1016          3.1              PRJNA362602           SAMN06256006
    #> 85    VSAD1003          4.5              PRJNA168521           SAMN01162253
    #> 86    VSAE2005          4.6              PRJNA168521           SAMN01162243
    #> 87    VSAE2009          2.8              PRJNA362602           SAMN06256007
    #> 88    VSAE2011          2.9              PRJNA362602           SAMN06256008
    #> 89    VSAE3001          5.2              PRJNA362602           SAMN06256009
    #> 90    VSAE3002          4.5              PRJNA168521           SAMN01162258
    #> 91    VSAE3003          5.4              PRJNA362602           SAMN06256010
    #> 92    VSAF1004          5.1              PRJNA362602           SAMN06256011
    #> 93    VSAF1009          4.8              PRJNA362602           SAMN06256012
    #> 94    VSAF1011          6.7              PRJNA362602           SAMN06256013
    #> 95    VSAF1012          3.9              PRJNA168521           SAMN01162229
    #> 96    VSAF1015          5.6              PRJNA362602           SAMN06256014
    #> 97    VSAG2001          3.6              PRJNA362602           SAMN06256015
    #> 98    VSAG2003          3.2              PRJNA362602           SAMN06256016
    #> 99    VSAG2005          4.5              PRJNA168521           SAMN01162241
    #> 100   VSAH1001          4.7              PRJNA168521           SAMN01162257
    #> 101   VSAI3005          2.3              PRJNA362602           SAMN06256017
    #> 102   VSAJ2008          4.7              PRJNA168521           SAMN01162240
    #> 103   VSAK3004          4.1              PRJNA168521           SAMN01162255
    #> 104   VSAL1001          4.3              PRJNA168521           SAMN01162222
    #> 105   VSAL2002          4.4              PRJNA168521           SAMN01162238
    #> 106   VSAL3005          4.3              PRJNA168521           SAMN01162246
    #> 107   VSAL4002          4.0              PRJNA168521           SAMN01162249
    #> 108   VSAL5001          4.5              PRJNA168521           SAMN01162242
    #> 109   VSAM0021         44.8              PRJNA362602           SAMN06256018
    #> 110   VSAM1003          4.2              PRJNA168521           SAMN01162244
    #> 111   VSAM2001          4.7              PRJNA168521           SAMN01162254
    #> 112   VSAM3001          4.4              PRJNA168521           SAMN01162248
    #> 113   VSAM4001          4.3              PRJNA168521           SAMN01162250
    #> 114   VSAM5007          4.5              PRJNA168521           SAMN01162220
    #> 115   VWP00201          4.4              PRJNA407948           SAMN07671842
    #> 116   VWP00268          5.0              PRJNA168527           SAMN07574168
    #> 117   VWP00301          4.2              PRJNA407948           SAMN07671843
    #> 118   VWP00312          5.3              PRJNA168527           SAMN07574169
    #> 119   VWP00384          4.4              PRJNA407948           SAMN07671844
    #> 120   VWP00389          4.1              PRJNA407948           SAMN07671845
    #> 121   VWP00390          3.4              PRJNA407948           SAMN07671846
    #> 122   VWP00393          6.7              PRJNA168527           SAMN07574170
    #> 123   VWP00410          3.5              PRJNA407948           SAMN07671847
    #> 124   VWP00414          4.2              PRJNA407948           SAMN07671848
    #> 125   VWP00437          4.4              PRJNA407948           SAMN07671849
    #> 126   VWP00456          5.2              PRJNA168527           SAMN07574171
    #> 127   VWP00494          5.5              PRJNA168527           SAMN07574172
    #> 128   VWP00542          4.8              PRJNA407948           SAMN07671850
    #> 129   VWP10008          5.3              PRJNA168527           SAMN07574173
    #> 130   VWP10010          3.7              PRJNA407948           SAMN07671851
    #> 131   VWP10020          3.4              PRJNA407948           SAMN07671852
    #> 132   VWP10026          5.3              PRJNA168527           SAMN07574174
    #> 133   VWP10045          3.0              PRJNA407948           SAMN07671853
    #> 134   VWP10053          4.8              PRJNA168527           SAMN07574175
    #> 135   VWP10064          4.9              PRJNA407948           SAMN07671854
    #> 136   VWP10067          5.7              PRJNA168527           SAMN07574176
    #> 137   VWP10070          4.2              PRJNA407948           SAMN07671855
    #> 138   VWP10076          4.6              PRJNA407948           SAMN07671856
    #> 139   VWP10077          5.1              PRJNA168527           SAMN07574177
    #> 140   VWP10084          3.9              PRJNA407948           SAMN07671857
    #> 141    VZA1001          4.6              PRJNA168520           SAMN01162200
    #> 142    VZA1002          3.9              PRJNA168520           SAMN01162206
    #> 143    VZA1003          4.3              PRJNA168520           SAMN01162224
    #> 144    VZA1004          4.8              PRJNA168520           SAMN01162230
    #> 145    VZA2005          3.3              PRJNA168520           SAMN01162204
    #> 146    VZA2006          4.6              PRJNA168520           SAMN01162239
    #> 147    VZA3008          8.2              PRJNA168520           SAMN05277891
    #> 148    VZA3009          3.7              PRJNA168520           SAMN01162237
    #> 149    VZA3010          4.5              PRJNA168520           SAMN01162232
    #> 150    VZA4012          4.5              PRJNA168520           SAMN01162225
    #> 151    VZA4013          4.5              PRJNA168520           SAMN01162223
    #> 152    VZC1014          4.5              PRJNA168520           SAMN01162219
    #> 153    VZC1015          4.6              PRJNA168520           SAMN01162226
    #> 154    VZC1017          4.6              PRJNA168520           SAMN01162233
    #> 155    VZC1018          4.6              PRJNA168520           SAMN01162231
    #> 156    VZC1020          4.3              PRJNA168520           SAMN01162210
    #>     svardal17_srr_accession
    #> 1                 SRR556192
    #> 2                 SRR556099
    #> 3                SRR6153278
    #> 4                 SRR556127
    #> 5                 SRR556132
    #> 6                 SRR556120
    #> 7                 SRR556144
    #> 8                 SRR556154
    #> 9                 SRR556138
    #> 10                SRR556122
    #> 11               SRR6154554
    #> 12                SRR556171
    #> 13                SRR556105
    #> 14                SRR556151
    #> 15               SRR6154998
    #> 16                SRR556182
    #> 17                SRR556188
    #> 18                SRR556124
    #> 19               SRR5251232
    #> 20                SRR556103
    #> 21                SRR556142
    #> 22                SRR556162
    #> 23                SRR556166
    #> 24                SRR556165
    #> 25                SRR556121
    #> 26                SRR556133
    #> 27                SRR556111
    #> 28                SRR556125
    #> 29                SRR556172
    #> 30                SRR556166
    #> 31                SRR556098
    #> 32                SRR556136
    #> 33                SRR556110
    #> 34                SRR556150
    #> 35                SRR556113
    #> 36               SRR3709476
    #> 37                SRR556135
    #> 38               SRR6109158
    #> 39                SRR556137
    #> 40               SRR6109159
    #> 41               SRR6109160
    #> 42                SRR556130
    #> 43               SRR5251231
    #> 44                SRR556181
    #> 45                SRR556194
    #> 46                SRR556126
    #> 47                SRR556187
    #> 48               SRR6109161
    #> 49                SRR556183
    #> 50               SRR6109154
    #> 51                SRR556180
    #> 52               SRR6109155
    #> 53                SRR556189
    #> 54                SRR556190
    #> 55               SRR6109156
    #> 56                SRR556193
    #> 57                SRR556102
    #> 58               SRR6109157
    #> 59                SRR556184
    #> 60                SRR556191
    #> 61                SRR556186
    #> 62                SRR556168
    #> 63                SRR556107
    #> 64                SRR556155
    #> 65                SRR556163
    #> 66                SRR556091
    #> 67               SRR5251230
    #> 68               SRR5251229
    #> 69                SRR556112
    #> 70               SRR5251228
    #> 71               SRR5251227
    #> 72               SRR5251226
    #> 73               SRR5251225
    #> 74                SRR556160
    #> 75               SRR5251224
    #> 76               SRR5251223
    #> 77               SRR5251222
    #> 78               SRR5251221
    #> 79                SRR556169
    #> 80               SRR5251220
    #> 81               SRR5251219
    #> 82                SRR556092
    #> 83               SRR5251218
    #> 84               SRR5251217
    #> 85                SRR556108
    #> 86                SRR556118
    #> 87               SRR5251216
    #> 88               SRR5251215
    #> 89               SRR5251214
    #> 90                SRR556128
    #> 91               SRR5251213
    #> 92               SRR5251212
    #> 93               SRR5251211
    #> 94               SRR5251210
    #> 95                SRR556152
    #> 96               SRR5251209
    #> 97               SRR5251208
    #> 98               SRR5251207
    #> 99                SRR556148
    #> 100               SRR556123
    #> 101              SRR5251206
    #> 102               SRR556167
    #> 103               SRR556116
    #> 104               SRR556157
    #> 105               SRR556115
    #> 106               SRR556114
    #> 107               SRR556101
    #> 108               SRR556143
    #> 109              SRR5251205
    #> 110               SRR556104
    #> 111               SRR556119
    #> 112               SRR556159
    #> 113               SRR556109
    #> 114               SRR556129
    #> 115              SRR6109162
    #> 116              SRR6004175
    #> 117              SRR6109163
    #> 118              SRR6004174
    #> 119              SRR6109140
    #> 120              SRR6109141
    #> 121              SRR6109142
    #> 122              SRR6004173
    #> 123              SRR6109143
    #> 124              SRR6109144
    #> 125              SRR6109145
    #> 126              SRR6004172
    #> 127              SRR6004171
    #> 128              SRR6109146
    #> 129              SRR6004170
    #> 130              SRR6109147
    #> 131              SRR6109148
    #> 132              SRR6004169
    #> 133              SRR6109149
    #> 134              SRR6004168
    #> 135              SRR6109151
    #> 136              SRR6004167
    #> 137              SRR6109150
    #> 138              SRR6109153
    #> 139              SRR6004166
    #> 140              SRR6109152
    #> 141               SRR556147
    #> 142               SRR556106
    #> 143               SRR556158
    #> 144               SRR556153
    #> 145               SRR556139
    #> 146               SRR556141
    #> 147              SRR3709482
    #> 148               SRR556100
    #> 149               SRR556164
    #> 150               SRR556140
    #> 151               SRR556146
    #> 152               SRR556117
    #> 153               SRR556149
    #> 154               SRR556161
    #> 155               SRR556145
    #> 156               SRR556156

Once you’ve loaded all requirements for **`SRAdb`**, you can then choose
a single sequence to download and work with, like for vervet `VSAA2010`:

``` r

vsaa2010run<-
  vervsource |>
  dplyr::filter(animal_id == "VSAA2010") |>
  dplyr::select(svardal17_srr_accession)
  
SRAdb::getSRAfile(vsaa2010run, sra_con, fileType ='sra', srcType = "ftp" )
```

Or download and work with all of them:

``` r

vervruns<-
  vervsource |>
  dplyr::filter(wgs == "1") |>
  dplyr::select(svardal17_srr_accession)

SRAdb::getSRAfile(vervruns, sra_con, fileType ='sra', srcType = "ftp" )
```

\

### VCF genomic data

Details

Of course, the most economical way to work with our whole genome
sequencing data is to use our available [variant call formatted
(VCF)](https://www.internationalgenome.org/wiki/Analysis/vcf4.0/) file.
This format only contains the variant calls (in other words all the
letters of the genome that are different within our sample), and so it
much more compact.

Even so, the full VCF for all 163 whole genome sequenced savanna monkeys
is still too large to keep in the **`vervets`** package. It is, however,
freely available for download on the European Variant Archive
([PRJEB22988](https://www.ebi.ac.uk/eva/?eva-study=PRJEB22988)).

A population panel, `svardal17pop`, is included in this package, which
can be paired with this whole genome VCF file to facilitate phenotype
matching to the genomic data.

\

## Teaching/Replication datasets

### `Gagnon22vcf`/`Gagnon22pop`

Details

We also include in the **`vervets`** package a published VCF dataset
representing population resequencing data in the *UCP1* gene region for
73 savanna monkeys representing the southern expansion of the genus into
colder southern Africa, published by [Gagnon *et al.*,
2022](https://royalsocietypublishing.org/doi/10.1098/rspb.2022.1254).
This dataset, called `Gagnon22vcf`, along with an associated vervet
population panel file, called `Gagnon22pop` (to link sex and population
assignments to the VCF data) can be used for teaching, to replicate the
analyses from Gagnon *et al*. (2022), and potentially to develop your
own study of a gene region of your choice within the savanna monkey
genomic data (as done by [Dippel *et al*.
(2026)](https://doi.org/10.3390/genes17121492) with the gene region
around heat shock protein gene *HSPA1L.*).

This pipeline was developed both by [Christian M.
Gagnon](https://www.christianmgagnon.com) (as part of his dissertation),
and [Christopher A. Schmitt](https://www.evopropinquitous.net) (his
advisor) at Boston University, and is published in an earlier and more
comprehensive form on
[Dryad](https://datadryad.org/dataset/doi:10.5061/dryad.k3j9kd59z) and
[Zenodo](https://zenodo.org/records/6672756). Some modifications have
been made thanks to updates made by Christopher A. Schmitt and his
Ph.D. student [Jimmy
Erkens](https://www.bu.edu/anthrop/profile/jimmy-erkens/) at Boston
University.

There are also many sections of code below that rely on
[UNIX/LINUX](http://www.ee.surrey.ac.uk/Teaching/Unix/), and a very
small section that relies on [python](https://www.python.org/). These
blocks of code must be run in a bash/Terminal interface, *not* in
***R***.

To differentiate between platforms, all sections of code below are
entered in *chunks* of two different colors:

``` bash
Black code chunks like this are either UNIX or python code, and are meant to be executed in a bash/Terminal interface.
```

``` r
Grey code chunks like this are meant to be executed in *R/Rstudio*
```

#### *UCP1* in vervet monkeys

Details

This tutorial focuses on the analysis of *UCP1*, or mitochondrial
Uncoupling Protein 1, using the [Schmitt
Lab](htts://www.evopropinquitous.net) (a member of the Boston University
[Sensory Morophology and Anthropological Genomics Lab
(SMAGL)](https://www.bu.edu/anthrop/research/laboratories/sensory-morphology-and-genomic-anthropology-lab-smgal/))
bioinformatics pipeline.

Uncoupling proteins (UCPs) are all activated by fatty acids, and are
known to perform important metabolic functions in humans. *UCP1*, also
called thermogenin, is the most widely studied of the UCPs, and
contributes to both non-shivering thermogenesis (literally burning fatty
acids to make heat) and metabolic promotion of healthy body weight. The
functions of the other UCP genes (2-5) are less well known, but are
hypothesized to have a role in resting energy expenditure, contributing
more to the use lipid regulation to fuel maintenance functions rather
than thermoregulation.

This tutorial analyzes variation in the gene region of *UCP1* among
various populations of wild vervet monkeys. In particular, it focuses on
changes in the gene region across a metapopulation we call the “southern
expansion”, representing the migration of vervets from their presumed
ancestral home in East Africa into colder and more seasonal South
Africa.

Using an array of population genetic methods, we will investigate
potential signs of selection within the *UCP1* region of the three
vervet taxa that make up the southern expansion in the IVRC dataset:
[*Chlorocebus pygerythrus
pygerythrus*](https://www.iucnredlist.org/species/92252770/92252777),
[*Chlorocebus
cynosuros*](https://www.iucnredlist.org/species/136291/17957592), and
[*Chlorocebus pygerythrus
hilgerti*](https://www.iucnredlist.org/species/92252725/92252731).

Given the IVRC’s dense population sampling in South Africa, we further
separate the *C. p. pygerythrus* taxon into four sub-populations
according to the regions from which the individuals were sampled: Free
State North, Free State South, KwaZulu-Natal (KZN), and the Eastern Cape
(note: recent research by Jimmy Erkens at Boston University suggests
that these latter two subpopulations in fact represent the subspecies
*C. p. cloeti*).

We hypothesize that there will be strong differentiation between
populations sampled from areas geographically far from one another, and
that there will be signs of selection in the *UCP1* region of
populations sampled from South Africa, where it’s coldest.

At the most basic level, to translate this tutorial into an analysis of
your gene of choice, you can simply find/replace your gene name in the
place of *UCP1*, and change the positions (chromosome and base pair
numbers identifying its location in the vervet genome) in the original
VCF subsetting code. Areas of the code that require further change
should be obvious and are also noted in the tutorial.

\

#### Functional Regions of *UCP1*

Details

Now, for a little more information on this genomic region, we can look
to *Ensembl*. We can get the positions of the exonic regions from the
vervet reference genome on *Ensembl* by clicking on the *6 exons*
hyperlink in the *About this transcript* subsection of the *Transcript
UCP1-201* tab; they’re in red on the sequence output, and positions are
listed if you look at the transcript table. For your own gene, you may
need to do some of your own research to find the positions of the TSS
(Transcription Start Site), enhancers, and promotor regions. *UCP1*’s
functional regions include the following positions.

![LD in the UCP1 gene region of vervets with loci under selection noted,
Figure 2 from Gagnon et al. (2022)](figs/gagnon_linkage.png)

- ENHANCER: ~2 to 5 kb upstream from the TSS
- PROMOTOR: ~CAE7:8752704-87503754
- TSS: CAE7:87502665
- EXON1: CAE7:87502451-87502329 (not including 3’ UTR)
- EXON2: CAE7:87501718-87501520
- EXON3: CAE7:87496233-87496033
- EXON4: CAE7:87495927-87495826
- EXON5: CAE7:87495081-87494901
- EXON6: CAE7:87492718-87492611 (not including 5’ UTR)

These will come in handy later in the pipeline, when we’re trying to
decide if any of the regions you’ve identified as being under selection
are likely to have any functional relevance. Eventually, you’ll be able
to incorporate them into a gene diagram, like in Figure 2 of Gagnon et
al. 2022 (which also includes LD data you’ll generate, below).

In this figure, the introns are yellow, the exons blue, the UTRs orange,
and known regulatory regions are pink. It’s helpful to see where loci of
interest fall in relation to these regions to better understand what
their function might be. For example, variants at loci 87506414 and
87505287 clearly fall in or near upstream regulatory regions, which
means they might actually have a functional effect on gene expression of
*UCP1*. For more detail, see the figure legend in Gagnon et al. (2022).

\

#### Hardy-Weinburg Equilibrium (HWE)

Details

Let’s look at variation in the whole *UCP1* gene region for the southern
expansion of vervets, starting with Hardy-Weinberg Equilibrium. This is
a quick and easy way of understanding whether or not a particular locus
has been subject to any number of population-based processes that might
alter allele frequency.

Note that a test like this isn’t enough to say selection might be
happening, but it can be a valuable first step (read more about HWE,
check out [this
paper](https://link.springer.com/article/10.1007/s11515-010-0580-x)).

If you don’t already, make sure you have the required packages:

``` r

install.packages("adegenet")
install.packages("pegas")
```

First, we convert `gagnon22vcf` to GENIND format, so we can use it the
**`adegenet`** package:

``` r

gagnon22.genind<-vcfR::vcfR2genind(gagnon22vcf,sep = "[|/]")
```

Then, we assess and filter to show just those loci in the *UCP1* region
that, in the southern expansion, fall outside of Hardy-Weinburg
equilibrium:

``` r

HWE<- pegas::hw.test(gagnon22.genind,B = 1000)
HWE |> as_tibble(rownames = "snp") |> filter(Pr.exact <= 0.05) |> print(n = 89)
```

    #> # A tibble: 90 × 5
    #>    snp           `chi^2`    df `Pr(chi^2 >)` Pr.exact
    #>    <chr>           <dbl> <dbl>         <dbl>    <dbl>
    #>  1 CAE7_87483454   17.4      1  0.0000309       0    
    #>  2 CAE7_87483771   17.4      1  0.0000309       0    
    #>  3 CAE7_87483956   14.0      1  0.000180        0    
    #>  4 CAE7_87484346   17.7      1  0.0000252       0    
    #>  5 CAE7_87484881   15.6      1  0.0000780       0    
    #>  6 CAE7_87485126   15.6      1  0.0000780       0    
    #>  7 CAE7_87485198   17.7      1  0.0000252       0    
    #>  8 CAE7_87485936   17.7      1  0.0000252       0.001
    #>  9 CAE7_87486438   15.6      1  0.0000780       0    
    #> 10 CAE7_87487107   15.6      1  0.0000780       0    
    #> 11 CAE7_87488513   17.7      1  0.0000252       0    
    #> 12 CAE7_87489577    8.01     1  0.00465         0.026
    #> 13 CAE7_87490242   16.2      1  0.0000571       0.004
    #> 14 CAE7_87490563   11.7      1  0.000616        0.004
    #> 15 CAE7_87490584   11.7      1  0.000616        0.004
    #> 16 CAE7_87490600   11.7      1  0.000616        0.008
    #> 17 CAE7_87490961   31.8      1  0.0000000174    0.024
    #> 18 CAE7_87491494   11.0      1  0.000917        0.001
    #> 19 CAE7_87491618    5.26     1  0.0218          0.035
    #> 20 CAE7_87491684    7.91     1  0.00493         0.013
    #> 21 CAE7_87491726    5.56     1  0.0184          0.025
    #> 22 CAE7_87491801   31.8      1  0.0000000174    0.013
    #> 23 CAE7_87491992    9.58     1  0.00197         0.006
    #> 24 CAE7_87492020    6.65     1  0.00989         0.016
    #> 25 CAE7_87492201   11.0      1  0.000917        0    
    #> 26 CAE7_87492384   10.2      1  0.00141         0    
    #> 27 CAE7_87492403   17.2      1  0.0000330       0.046
    #> 28 CAE7_87492424   17.2      1  0.0000330       0.035
    #> 29 CAE7_87492801   17.4      1  0.0000309       0    
    #> 30 CAE7_87492842    8.49     1  0.00357         0.01 
    #> 31 CAE7_87492898    6.04     1  0.0140          0.021
    #> 32 CAE7_87493023   17.4      1  0.0000309       0    
    #> 33 CAE7_87493291   14.9      1  0.000111        0    
    #> 34 CAE7_87493379   14.9      1  0.000111        0    
    #> 35 CAE7_87493569    8.02     1  0.00462         0.012
    #> 36 CAE7_87494126   14.9      1  0.000111        0    
    #> 37 CAE7_87494177    8.34     1  0.00387         0.005
    #> 38 CAE7_87494632    5.74     1  0.0165          0.024
    #> 39 CAE7_87494842   19.1      1  0.0000124       0    
    #> 40 CAE7_87495040   12.2      1  0.000471        0.001
    #> 41 CAE7_87495213   12.2      1  0.000471        0.002
    #> 42 CAE7_87495288   12.2      1  0.000471        0.002
    #> 43 CAE7_87495371   18.7      1  0.0000154       0    
    #> 44 CAE7_87496052   19.7      1  0.00000897      0    
    #> 45 CAE7_87496650    9.25     1  0.00236         0.034
    #> 46 CAE7_87496897   16.5      1  0.0000491       0    
    #> 47 CAE7_87496971   19.6      1  0.00000955      0    
    #> 48 CAE7_87497024    5.90     1  0.0151          0.022
    #> 49 CAE7_87497467    4.92     1  0.0266          0.045
    #> 50 CAE7_87497483    5.37     1  0.0205          0.024
    #> 51 CAE7_87497809    8.58     1  0.00339         0.001
    #> 52 CAE7_87497815    8.34     1  0.00387         0.006
    #> 53 CAE7_87498023    5.74     1  0.0165          0.023
    #> 54 CAE7_87498167    5.74     1  0.0165          0.024
    #> 55 CAE7_87498450    5.74     1  0.0165          0.022
    #> 56 CAE7_87498470    5.74     1  0.0165          0.024
    #> 57 CAE7_87498532    4.45     1  0.0350          0.045
    #> 58 CAE7_87498614    4.92     1  0.0266          0.045
    #> 59 CAE7_87499180    6.49     1  0.0109          0.027
    #> 60 CAE7_87499485    5.47     1  0.0194          0.044
    #> 61 CAE7_87499618    6.49     1  0.0109          0.035
    #> 62 CAE7_87500651    7.99     1  0.00470         0.007
    #> 63 CAE7_87501638   13.6      1  0.000221        0    
    #> 64 CAE7_87501898   31.8      1  0.0000000174    0.024
    #> 65 CAE7_87502428   31.8      1  0.0000000174    0.032
    #> 66 CAE7_87502619    6.08     1  0.0137          0.014
    #> 67 CAE7_87502861    5.26     1  0.0218          0.02 
    #> 68 CAE7_87502929    5.26     1  0.0218          0.027
    #> 69 CAE7_87502952    5.26     1  0.0218          0.026
    #> 70 CAE7_87503782   17.2      1  0.0000330       0.035
    #> 71 CAE7_87505279   31.1      1  0.0000000249    0    
    #> 72 CAE7_87506114   31.8      1  0.0000000174    0.012
    #> 73 CAE7_87507536   26.4      1  0.000000281     0    
    #> 74 CAE7_87507540   26.4      1  0.000000281     0    
    #> 75 CAE7_87507694    8.16     1  0.00427         0.009
    #> 76 CAE7_87507839   16.0      1  0.0000646       0    
    #> 77 CAE7_87507871   12.4      1  0.000422        0    
    #> 78 CAE7_87507982   27.8      1  0.000000138     0    
    #> 79 CAE7_87508091   31.8      1  0.0000000174    0.018
    #> 80 CAE7_87508195   13.1      1  0.000297        0.001
    #> 81 CAE7_87508234   13.1      1  0.000297        0.001
    #> 82 CAE7_87508268   14.7      1  0.000125        0    
    #> 83 CAE7_87508415   22.1      1  0.00000263      0.007
    #> 84 CAE7_87508541   12.1      1  0.000491        0.022
    #> 85 CAE7_87509066    9.25     1  0.00236         0.026
    #> 86 CAE7_87509686   31.1      1  0.0000000249    0    
    #> 87 CAE7_87509817    9.25     1  0.00236         0.029
    #> 88 CAE7_87510756   18.9      1  0.0000140       0    
    #> 89 CAE7_87511116   12.2      1  0.000476        0.013
    #> # ℹ 1 more row

As you can see, we have significant deviations from HWE for 89 variants
in the southern expansion sample (which you can see noted by [Gagnon *et
al*. (2022)](https://doi.org/10.1098/rspb.2022.1254).

Remember that this sample represents multiple populations separated by
thousands of kilometers and rather extensive mating barriers, before
jumping to conclusions! As Gagnon *et al*. (2022) did, to come to
reasonable conclusions you should rerun the test on datasets subsetted
to local populations.

\

#### Linkage Disequilibrium (LD)

Details

Linkage Disequilibrium (LD) is the non-random association of alleles at
different loci across the genome. Linked alleles will travel with each
other during crossover (recombination) events during meiosis more
frequently than expected by chance, and if we know that LD is high
between two alleles present in a population we can use the frequency of
one allele to predict the frequency of the other. You can learn more
about LD and how it’s used in [this
paper](https://www.nature.com/articles/nrg2361).

We will be using one particular statistic to measure LD in our southern
expansion populations: r² (pronounced ‘r-squared’).

The r² statistic takes into account the frequency of the allele *in the
population* when calculating LD. If an allele at one SNP is linked to
another, but the linked allele is the minor allele (less common than the
other), the r² value will be lower. This does not make the SNPs any less
linked, but rather takes into account the (lower) allele frequency in
the population.

To calculate and visualize LD, we first need a list of all positions in
our VCF file:

``` r

pos<-
  gagnon22vcf |>
  vcfR::vcfR2tidy() |>
  purrr::pluck("fix","POS")
```

Next, you’ll need to download some specialty packages for *R* (if you
don’t have them already):

``` r

install.packages("BiocManager")
install.packages("devtools")
devtools::install_github("SFUStatgen/LDheatmap")
BiocManager::install("snpStats")
BiocManager::install("VariantAnnotation")
```

Now, let’s convert our southern expansion VCF file into a SNP matrix:

``` r

seUCP1matrix<-LDheatmap::vcfR2SnpMatrix(gagnon22vcf)
colnames(seUCP1matrix$data)<-pos
```

Ok, with that in place we can create an LD matrix and heatmap for our
loci, which will show us which SNPs are in LD with each other. Again,
those SNPs with LD closer to 1 (with a redder color at their
intersection in our heatmap) have high LD; those with LD closer to 0
(with yellower color) have low LD.

Here we can create a simple LD matrix:

``` r

#depth should be set to the number of SNPs *minus 1* in your matrix

seUCP1_LD<-snpStats::ld(seUCP1matrix$data,depth=825,stats="R.squared") 
rownames(seUCP1_LD) <- pos
colnames(seUCP1_LD) <- pos
```

And here we visualize the matrix with a heatmap, and to make it easier
to compare to Figure 2 from Gagnon *et al*. (2022) (above), we’ll label
the positions of the significant SNPs from that paper:

``` r

ld_palette <- colorRampPalette(c("firebrick","red", "#FAFAD2"))(n = 100)

gagnon22_snps<-c(87493023,87493613,87494157,87499382,87505287,87506414,87507536,87508112,87509248)

seUCP1_heatmap <- LDheatmap::LDheatmap(seUCP1matrix$data,
                           genetic.distances = seUCP1matrix$genetic.distances,
                           distances = "physical",
                           LDmeasure = "r",
                           title = "LD (r2) in vervet UCP1",
                           add.map = TRUE, add.key = TRUE,
                           geneMapLocation = 0.15,
                           color = ld_palette, newpage = TRUE,
                           SNP.name = gagnon22_snps,
                           name="ldheatmap")
```

![](vervet_genomics_files/figure-html/greyscale-ldheatmap-se-1.png)

With this information, you can potentially rule out SNPs with high LD
for downstream analysis. You can also identify regions that may be
experiencing selection, insofar as some of those regions show relatively
high linkage (like the large linkage block that covers the upstream
regulatory regions, promotor, transcriptions start site, and exon 1;
identified as LD Block 09 in Gagnon *et al*. (2022), and visible above
as the dark blue rectangle containin SNPs 87505287 and 87506414). But
we’ll get to that eventually… there are a few more analyses to do to
identify more potentially interesting SNPs.

\

#### Population Structure

Details

Understanding population structure in our sample is important because it
can tell us whether the variation we’re seeing in our gene region of
choice is structured according to phylogeny (or how closely genetically
related the populations are) - which could imply that simple genetic
drift is responsible for the variation we see - or whether the variation
is fundamentally different from the population structure, in which case
some kind of selection or other population process might be altering the
pattern of variation.

We will begin by making PCA (principal component analysis) and DAPC
(discriminant analysis of principal components) plots to see if they
show a pattern consistent with differentiation at the taxonomic level
(*C. p. pygerythrus*, *C. cynosuros*, and *C. p. hilgerti*), as well as
the population level (remember, we’ve got multiple populations in both
*C. cynosuros* and *C. p. pygerythrus*). We will also test the
significance of the differentiation that these show by performing Adonis
(a test for molecular differentiation, also known as a multivariate
AMOVA) and AMOVA (analysis of molecular variance) on the data. Finally,
we will conduct a STRUCTURE-like analysis using the package **`LEA`**,
which helps us to visualize haplotypes (clustered variation) in the
genomic data.

Now, there’s a bit of processing and formatting of the genetic data that
must be done before we can run the packages we need to look at
population structure.

To start, we’ll take our `gagnon22.genind` object (from when we
calculated HWE) and append our population panel data to it, and then
create a `GENLIGHT` formatted version:

``` r

# Assigning population panel data to GENIND (with data matched to Sample ID):

adegenet::strata(gagnon22.genind) <- gagnon22pop[(match(adegenet::indNames(gagnon22.genind), gagnon22pop$sample)), ] 

# Setting the `population` variable as the population:

adegenet::setPop(gagnon22.genind) <- ~population

#Let's also filter out a hybrid individual from the Riverside Wildlife Rescue Centre in Limpopo, which might skew our results:
gagnon22.genind <- gagnon22.genind[adegenet::indNames(gagnon22.genind) != "VSAI3005"]

# Creating a GENLIGHT object for our PCA:

gagnon22.genlight <- vcfR::vcfR2genlight(gagnon22vcf)
adegenet::strata(gagnon22.genlight) <- gagnon22pop[(match(adegenet::indNames(gagnon22.genlight), gagnon22pop$sample)), ]
adegenet::setPop(gagnon22.genlight) <- ~population
gagnon22.genlight <- gagnon22.genlight[adegenet::indNames(gagnon22.genlight) != "VSAI3005"]
```

##### PCA

Details

Principal components analysis, or PCA, is a helpful tool for
understanding population structure based on genomic data, and the
results of PCA based on SNP data may be used to infer migration,
geographical isolation, and admixture between defined populations. For a
great overview of the uses of PCA in genomic data (using human examples)
see [McVean
2009](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC2757795/).

For our first PCA, we’ll see how the variation falls out among taxa
(that is, between *C. p. hilgerti*, *C. cynosuros*, and *C.
p. pygerythrus*):

``` r

#Assign taxon data to GENLIGHT
adegenet::setPop(gagnon22.genlight) <- ~taxon

#Run PCA:
pca <- adegenet::glPca(gagnon22.genlight, nf = 2)

#Here's a graph of the eigenvalues (or, the principle components). This graph shows how much of the variation of the original dataset is kept with the PCA (for the first 20 PCs). This graph was used to determine the number of PCs to keep... typically we want to only use those PCs that explain the most variance.

barplot(100*pca$eig/sum(pca$eig), col = heat.colors(50), main="PCA Eigenvalues",ylab="% of Variance Explained",xlab="Eigenvalues",xlim=c(1,20))
```

![](vervet_genomics_files/figure-html/popgen-pca-taxon-1.png)

``` r

#Now, we can graph the results with ggplot...

#Creating a dataframe with pca scores, and assigning population data
pca.scores <- as.data.frame(pca$scores)
pca.scores$taxon <- adegenet::pop(gagnon22.genlight)

ggplot(pca.scores, aes(x = PC1, y = PC2, colour = taxon)) + 
  geom_point(size = 2) + 
  stat_ellipse(level = 0.95, linewidth = 1) + 
  theme_bw() + 
  scale_color_manual(values = c("purple4","pink","darkgreen"))
```

![](vervet_genomics_files/figure-html/popgen-pca-taxon-2.png)

How do we interpret this figure? Remember that each Principal Component
(PC) represents some mutually exclusive vector of grouped variation
across the genome (or, in this case, across the *UCP1* gene region). In
other words, the variation in PC1 is completely separate from the
variation in PC2. The bargraph shows how much of the variation in the
genome region is accounted for by each PC: PC1 accounts for the majority
of the variation in this gene region at over 35%, while PC2 is about 17%
of the variation, PC3 about 10% of the variation, and so on.

Here, we’re just looking at PC1 vs. PC2 because that accounts for over
50% of the variation, but we could also compare PC3 to PC1 or PC2 to PC3
to look for patterns. To keep it simple, for now, let’s just look at PC1
vs. PC2.

In the actual PCA figure, the circles represent 95% confidence ellipses,
meaning that 95% of the points for each grouping are contained by the
circle. This implies that groupings that have overlapping circles could
be the same grouping (in other words, are not significantly different),
whereas circles that *do not* overlap suggest that those two groups are
significantly different from each other (at least when comparing the
variation represented by PC1 and PC2). The first thing we might notice
is that all three taxa overlap quite a bit across PC1 (the x-axis), with
the only noticeable difference being that *C. p. hilgerti* (in purple)
and *C. cynosuros* (in pink) have more negative PC1 values than *C.
p. pygerythrus* (in green). Perhaps more informatively, we can also see
that *C. p. hilgerti* and *C. cynosuros* almost completely overlap
across the two PCs, suggesting that the *UCP1* gene region is largely
the same across these two taxonomic groupings. *C. p. pygerythrus*, on
the other hand, varies quite a bit across PC2, with most individuals
being above 0 on the y-axis, while *C. p. hilgerti* and *C. cynosuros*
are mostly below 0 on the y-axis. This suggests that although a large
portion of the variation in *UCP1* overlaps across taxa (PC1, over 35%)
*C. p. pygerythrus* is largley dissimilar from the other two taxa in
another portion (PC2, about 17% of the variation).

Overall, this could suggest that the *UCP1* region of *C. p. hilgerti*
and *C. cynosuros* are more similar to each other than they are to that
of *C. p. pygerythrus*, either because they share a more recent common
ancestor, or because they have interbred/hybridized more recently and/or
more frequently (Svardal *et al*. suggest the latter to be the case in
their paper).

Now let’s run a multivariate AMOVA using Adonis to see if these
differences we’ve visualized between taxa are statistically significant:

``` r

vegan::adonis2(pca$scores ~ taxon, data = pca.scores, method='eu', na.rm = TRUE)
```

    #> Permutation test for adonis under reduced model
    #> Permutation: free
    #> Number of permutations: 999
    #> 
    #> vegan::adonis2(formula = pca$scores ~ taxon, data = pca.scores, method = "eu", na.rm = TRUE)
    #>          Df SumOfSqs      R2      F Pr(>F)    
    #> Model     2   330.74 0.26101 12.185  0.001 ***
    #> Residual 69   936.44 0.73899                  
    #> Total    71  1267.18 1.00000                  
    #> ---
    #> Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1

According to this output, there is significant genetic differentiation
in the *UCP1* gene region at the taxonomic level, and it accounts for
about 26% of the genomic variance observed in the PCA. This is a little
more than we estimated just by looking at PC1 vs PC2, but it’s close!

Now, let’s take a look at our more geographically-defined populations
within taxa:

``` r

#Assigning population data
adegenet::setPop(gagnon22.genlight) <- ~population

pca <- adegenet::glPca(gagnon22.genlight, nf = 2)

#Here's a graph of the eigenvalues (or, the principle components). This graph shows how much of the variation of the original dataset is kept with the PCA (for the first 20 PCs). This graph was used to determine the number of PCs to keep... typically we want to only use those PCs that explain the most variance.
barplot(100*pca$eig/sum(pca$eig), col = heat.colors(50), main="PCA Eigenvalues",xlim=c(1,20))
title(ylab="Percent of variance\nexplained", line = 2)
title(xlab="Eigenvalues", line = 1)
```

![](vervet_genomics_files/figure-html/popgen-pca-population-1.png)

``` r

#Now, we can graph the results with ggplot!

#Creating a dataframe with pca scores, and assigning population data
pca.scores <- as.data.frame(pca$scores)
pca.scores$population <- adegenet::pop(gagnon22.genlight)

ggplot(pca.scores, aes(x = PC1, y = PC2, colour = population)) +
  geom_point(size = 2) +
  stat_ellipse(level = 0.95, linewidth = 1) +
  theme_bw() +
  scale_color_manual(values = c("purple4","pink","darkgreen","yellowgreen","seagreen1","seagreen","salmon"))
```

![](vervet_genomics_files/figure-html/popgen-pca-population-2.png)

In this case, we can see that the two populations of *C. cynosuros* are
looking pretty similar across these PCs (in fact, the variation in dark
pink Zambia Kafue appears to be nested entirely within the larger
variation seen in light pink Zambia-Chobe), and the points clearly
overlap. *C. p. pygerythrus* presents a more interesting case in which
the populations overlap across PC1, but show differentiation (although
it also overlaps across populations) along PC2, with the monkeys along
the southern coastal belt (KZN and Eastern Cape; now assigned to *C.
p. cloeti*) showing the highest PC1 scores with some overlap with FS
North. This suggests that a lot of that variation in PC1 for the *UCP1*
gene region is coming from geographical variation within *C.
p. pygerythrus*. This provides a clue that *UCP1* variation is
potentially important within *C. p. pygerythrus*, or at least moreso
than within the others, which are largely similar.

Let’s again run a multivariate AMOVA using Adonis to see if theses
differences between populations are significant:

``` r

vegan::adonis2(pca$scores ~ population, data = pca.scores, method='eu', na.rm = TRUE)
```

    #> Permutation test for adonis under reduced model
    #> Permutation: free
    #> Number of permutations: 999
    #> 
    #> vegan::adonis2(formula = pca$scores ~ population, data = pca.scores, method = "eu", na.rm = TRUE)
    #>          Df SumOfSqs      R2      F Pr(>F)    
    #> Model     6   632.19 0.49889 10.785  0.001 ***
    #> Residual 65   634.99 0.50111                  
    #> Total    71  1267.18 1.00000                  
    #> ---
    #> Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1

We can see here, again, that there is significant differentiation
between the populations, and that population explains about 50% of the
genomic variance in this gene region according to the PCA. This is again
consistent with how we visually read the PCA. So in this case,
population appears to be a more important factor to consider with
regards to variation in the *UCP1* gene region than taxon.

\

##### DAPC

Details

Discriminant Analysis of Principal Components (or DAPC) is a slightly
different way of reducing genomic variation to two axes… if you want to
know the difference between these two methods, you can read [Jombart et
al. 2010](https://bmcgenomdata.biomedcentral.com/articles/10.1186/1471-2156-11-94),
where they first describe the method. For now, suffice to say that many
consider DAPC to be a *better* way of assessing population structure
than PCA.

Let’s take a look:

``` r

dapc <- adegenet::dapc(gagnon22.genind, n.pca = 2, n.da = 2)

adegenet::scatter.dapc(dapc, 
        cex = 2,
        legend = TRUE,
        clabel = F,
        posi.leg = "bottomleft",
        scree.pca = TRUE,
        posi.pca = "topright",
        cleg = 0.75,
        col=c("purple4","pink","darkgreen","olivedrab","seagreen1","seagreen","salmon"))
```

![](vervet_genomics_files/figure-html/popgen-dapc-1.png)

Here we can see a bit more clearly that the variation we see in the
*UCP1* gene region in South African *Chlorocebus* appears to scale away
from those in the rest of Africa along DA2, and within South Africa we
can also see some scaling along DA1 and DA2 (between those populations
assigned to *C. p. pygerythrus* and those in the southern coastal
corrider recently assigned to *C. p. cloeti*). Visually, this is a bit
cleaner than what we see with the PCAs… but Jombart *et al*. have
sounder statistical arguments for why we should use DAPC rather than PCA
for this kind of analysis.

So we’ve seen a few things from looking at the PCAs and DAPC from
*UCP1*:

With the first graph, we see that *C. p. pygerythrus* is separates from
*C. p. hilgerti* and *C. cynosuros* mainly along PC1 because of a single
cluster of *C. p. pygerythrus*. When we look at the sub-populations of
each species in a PCA, we see that the cluster of *C. p. pygerythrus*
that is separating from the other two species is made up of two
sub-populations in the southern coastal belt of South Africa: Eastern
Cape and KwaZulu-Natal (now assigned to *C. p. cloeti*). The
significance of this separation is also shown by our Adonis results.

In the DAPC, we again see the *C. p. cloeti* populations clustering
apart from the rest. In both graphs, it appears that the northern Free
State is an area of overlap between these two different clusters of
variation. How should we make sense of these results? We’ll need to
consider the geography and climate of South Africa when thinking about
this…

\

##### AMOVA

Details

Finally, we can run an AMOVA to partition the genetic variance between
our various population designations - for the **`poppr`** package, we’ll
work with the GENLIGHT-formatted VCF data. These results should concur
with our previous Adonis results:

``` r

amova1 <- poppr::poppr.amova(gagnon22.genlight, ~taxon/population)
amova1
```

    #> $call
    #> ade4::amova(samples = xtab, distances = xdist, structures = xstruct)
    #> 
    #> $results
    #>                                    Df    Sum Sq   Mean Sq
    #> Between taxon                       2  950.9375 475.46875
    #> Between population Within taxon     4  885.3795 221.34489
    #> Between samples Within population  65 2949.5232  45.37728
    #> Within samples                     72 3342.5000  46.42361
    #> Total                             143 8128.3403  56.84154
    #> 
    #> $componentsofcovariance
    #>                                                    Sigma           %
    #> Variations  Between taxon                      8.6116957  13.8043461
    #> Variations  Between population Within taxon    7.8718034  12.6183162
    #> Variations  Between samples Within population -0.5231653  -0.8386217
    #> Variations  Within samples                    46.4236111  74.4159594
    #> Total variations                              62.3839449 100.0000000
    #> 
    #> $statphi
    #>                                Phi
    #> Phi-samples-total       0.25584041
    #> Phi-samples-population -0.01139783
    #> Phi-population-taxon    0.14639156
    #> Phi-taxon-total         0.13804346

``` r

#Significance testing with randtest:
amova.test <- ade4::randtest(amova1) 
plot(amova.test)
```

![](vervet_genomics_files/figure-html/popgen-amova-1.png)

``` r

amova.test
```

    #> class: krandtest lightkrandtest 
    #> Monte-Carlo tests
    #> Call: randtest.amova(xtest = amova1)
    #> 
    #> Number of tests:   4 
    #> 
    #> Adjustment method for multiple comparisons:   none 
    #> Permutation number:   99 
    #>                            Test        Obs   Std.Obs   Alter Pvalue
    #> 1     Variations within samples 46.4236111 -5.120201    less   0.01
    #> 2    Variations between samples -0.5231653 -0.370722 greater   0.66
    #> 3 Variations between population  7.8718034 10.381364 greater   0.01
    #> 4      Variations between taxon  8.6116957  2.242148 greater   0.02

When we run the AMOVA on the *UCP1* gene region, we can see that 14% of
the variance is between taxa (p = 0.03), 13% is between populations
within taxa (p = 0.01), 0% between samples within populations, and the
remaining 74% is within samples outside these designations (p \< 0.01).

This suggests that our population designations are relatively homogenous
within themselves, suggesting good mixing at that level, but
significantly stratified by population and taxon. This is what we
expect, of course, but it’s nice to have that validated!

\

##### F_(ST)

Details

Now we’re going to find the pairwise [fixation index
(F_(ST))](https://en.wikipedia.org/wiki/Fixation_index) between each
population, to further support the population differentiation that we
found in our DAPC and PCA.

We’ll use the package **`hierfstat`** to find the statistic, but first
we’ll use **`adegenet`** to assign a population to each sample. We’ll
again use the broader southern expansion here, so we can see
larger-scale population differentiation alongside smaller-scale
sub-populations.

We’ll again be using our already-created GENIND object with population
strata for this:

``` r

hierfstat::wc(gagnon22.genind) # calculating Fst
```

    #> $FST
    #> [1] 0.2181687
    #> 
    #> $FIS
    #> [1] -0.01139783

This gives us F_(ST) among all of the populations combined (so that
means that about 22% of the variants in *UCP1* are not shared between
populations), but this doesn’t tell us which populations are more or
less different…

Let’s look at the pairwise F_(ST) between each population:

``` r

UCP1Fst <- hierfstat::genet.dist(gagnon22.genind[1:71,],method="Nei87")
UCP1Fst
```

    #>               East Africa Zambia-Chobe FS North FS South KwaZulu-Natal
    #> Zambia-Chobe       0.0981                                             
    #> FS North           0.1697       0.0713                                
    #> FS South           0.1828       0.0974   0.0634                       
    #> KwaZulu-Natal      0.2912       0.2196   0.0735   0.2379              
    #> Eastern Cape       0.3805       0.3374   0.1657   0.3358        0.0403
    #> Zambia Kafue       0.2463       0.1035   0.2117   0.2972        0.3170
    #>               Eastern Cape
    #> Zambia-Chobe              
    #> FS North                  
    #> FS South                  
    #> KwaZulu-Natal             
    #> Eastern Cape              
    #> Zambia Kafue        0.4479

``` r

UCP1FstPval<-hierfstat::boot.ppfst(dat=gagnon22.genind[1:71],nboot=100,quant=c(0.025,0.975),diploid=T)
UCP1FstPval
```

    #> 
    #>        Upper limit above diagonal 
    #>        Lower limit below diagonal 
    #>  
    #>               East Africa Zambia-Chobe   FS North   FS South KwaZulu-Natal
    #> East Africa            NA   0.12289945 0.20522292 0.21839460    0.35408286
    #> Zambia-Chobe   0.07205776           NA 0.09605456 0.12294954    0.26841187
    #> FS North       0.14358473   0.05384749         NA 0.07278086    0.08962797
    #> FS South       0.15409196   0.07788087 0.05351465         NA    0.26494533
    #> KwaZulu-Natal  0.29482958   0.20467284 0.06309924 0.22093586            NA
    #> Eastern Cape   0.38450131   0.30649584 0.13642078 0.30501277    0.02674643
    #> Zambia Kafue   0.22825583   0.08946994 0.17257681 0.26581250    0.27887752
    #>               Eastern Cape Zambia Kafue
    #> East Africa     0.46241190    0.2934417
    #> Zambia-Chobe    0.39780854    0.1253991
    #> FS North        0.19853870    0.2412508
    #> FS South        0.36735422    0.3171317
    #> KwaZulu-Natal   0.05485504    0.3464459
    #> Eastern Cape            NA    0.4995242
    #> Zambia Kafue    0.39355899           NA

Now that we have that, we can create a heatmap to visualize F_(ST). The
output that **`hierfstat`** gave us is a `dist` class file, so first we
will use the **`reshape2`** package to make it a matrix, and then we
need to do a bit of modification to make this work:

``` r

UCP1Fst |>
  as.matrix() |>
  as_tibble(rownames = "Var1") |>
  tidyr::pivot_longer(-Var1,names_to = "Var2", values_to = "value") |>
  arrange(Var1,Var2) |>
  dplyr::filter(!duplicated(paste0(pmax(Var1, Var2), pmin(Var1, Var2)))) |>
  ggplot(aes(Var1, Var2, fill = value)) +
  ylab(NULL) + 
  xlab(NULL) + 
  coord_fixed() + 
  theme(axis.text.x=element_text(angle=45, vjust=0.2, hjust=0.1),
        panel.grid.major = element_blank(),
        panel.background = element_rect(fill = 'white')) + 
  scale_x_discrete(position = "top") +
  scale_fill_gradient(low = "white", high = "deepskyblue4",
                      limit = c(0,0.5), name = "FST") +
  geom_tile(color = "white")
```

![](vervet_genomics_files/figure-html/popgen-fst-heatmap-1.png)

Our pairwise F_(ST) matrix and heatmap helpfully show us pairwise levels
of differentiation between our populations. For example, Eastern Cape
and Kwazulu-Natal populations (in other words, *C. p. cloeti*) seem to
have very few differences in their *UCP1* regions, while the East Africa
and Eastern Cape populations are among the most different (note that
these two populations are also the furthest apart in our DAPC/PCA
plots). This makes sense, considering Eastern Cape and Kwazulu-Natal are
geographically close and environmentally similar (and taxonomically
aligned), while the East Africa population are geographically the
farthest away.

\

##### STRUCTURE

Details

[STRUCTURE](https://web.stanford.edu/group/pritchardlab/structure.html)
is an analysis based on Bayesian clustering methods to divide genomic
data into populations with shared variation. To run analyses similar to
STRUCTURE, we can use a modified version of the following [helpful
code](http://membres-timc.imag.fr/Olivier.Francois/tutoRstructure.pdf):

``` r

install.packages(c("fields","RColorBrewer","mapplots"))
BiocManager::install("LEA",force=T)
```

In order to use our VCF data, we’ll use the package
[**`LEA`**](https://onlinelibrary.wiley.com/doi/10.1111/1755-0998.13366).

The first step is that we need to convert our VCF to the `geno` format.
To do this, manually, you’d need to briefly download the `gagnon22vcf`
file to your computer (sadly, **`LEA`** does not accept `vcfR` objects),
so that it can be read into **`LEA`**’s conversion function, `vcf2geno`:

``` r

vcfR::write.vcf(gagnon22vcf,file="gagnon22.vcf.gz",APPEND=FALSE,mask=FALSE)

# Then you'd need do decompress the file in bash/Terminal: 
# gunzip -c gagnon22.vcf.gz > gagnon22.vcf

LEA::vcf2geno("gagnon22.vcf","gagnon22.geno") # create the geno file

gagnon22geno = LEA::read.geno("gagnon22.geno")
```

To make things easier for you, we’ve already saved the `geno`-formatted
dataset in **`vervets`**, called `gagnon22geno`. However, to run the
remainder of this analysis, you do need a copy of the `geno`-formatted
file on your computer for **`LEA`** to read.

You can either go through the process, above, or simply do this:

``` r

LEA::write.geno(gagnon22geno,"gagnon22.geno")
```

Now that we have our `geno`-formatted dataset available: how many
clusters should we look for in our sample? Should we do it by
populations (7) or by taxa (3) like in our PCA/DAPC? Or is it possible
that variation in our sample is partitioned in a way inconsistent with
the *a priori* divisions we’ve been using to categorize our samples?

Fortunately, there’s a good statistical solution we can run in the
**`LEA`** package, using something called the *cross-entropy criterion*.
Smaller values of this criterion mean a better fit of the number of
clusters selected for our data. Typically, when running a series of
cluster numbers, we want to choose the cluster number indicative of an
‘elbow’ in the criterion, indicating that most of the variation has been
accounted for.

This is much easier to visualize than explain (note that running the
*snmf* code may result in slightly different clusters and results each
time, especially if there’s strong isolation by distance effects; this
will also generate several files on your computer in a directory called
`gagnon22.snmf`, with an associated `gagnon22.snmfProject` file):

``` r

gagnon22.snmf = LEA::snmf("gagnon22.geno",K=1:20,ploidy=2,entropy=T,repetitions=10,alpha=100,project="new",seed=214)

LEA::plot(gagnon22.snmf, col = "blue4", cex = 1.4, pch = 19)
```

![Cross-entropy criteria for K = 1-20 clusters for the gagnon22geno
vervet \*UCP1\* dataset.](figs/gagnon22_crossentropycrit.png)

In this case, it looks like we’ve got a gradual plateau down to 10,
which then jumps and lowers before gradually rising again. In this case,
10 should be the selected value for K. Typically, a gradual slide in
values suggests that there is a potentially important role for
isolation-by-distance processes in the history of this gene region for
vervets (in other words, genetic drift might be a major explanation for
the patterns of variation we see in this gene region). We’ll test for
isolation by distance, as well, a bit later.

We can also take a look at all the different runs of K = 10 to see which
has the lowest cross-entropy (which turns out to be run 6):

``` r

LEA::cross.entropy(gagnon22.snmf, K = 10)
```

So let’s take a look at K=10 clusters (in run 6):

``` r

gagnon22qmatrix = LEA::Q(gagnon22.snmf, K = 10, run = 6)
```

And let’s visualize this in a STRUCTURE-type barplot (note that, with
new runs, slightly different orders of cluster assignments are made,
meaning that color assignments in the present code may not match with
newly-run clusters):

``` r

barplot(t(gagnon22qmatrix), col = c("olivedrab","yellowgreen","pink","lightpink2","purple4","purple2","seagreen3","darkgreen","seagreen","forestgreen"), border = 1, space = 0,
xlab = "Individuals", ylab = "Admixture coefficients", names.arg = gagnon22pop$sample, las = 2, cex.names = 0.5)
```

![STRUCTURE barplot for K = 10 clusters for the gagnon22geno vervet
\*UCP1\* dataset.](figs/gagnon22_structurebar.png)

So I’ve colored these intentionally so that the *C.
p. hilgerti*-specific clusters appear purple, the *C.
cynosuros*-dominant clusters appear pink, and the *C.
p. pygerythrus*-dominant clusters are in green. Clusters that
predominate in the coastal *pygerythrus* grouping are in yellow/green.
This clustering pattern that isn’t quite what we expected, and it’s
actually a bit hard to tell in this view though where things are common…
I think this is a reflection of isolation by distance, in that we don’t
have clear regional clusters so much as gradual shifts over the
landscape from one set of clusters to another.

To make a better, more intuitive view, we can also map it out.

Now, if we want to map out these admixture estimates, we’ll need to
re-establish individual and population IDs with this new set of data to
create a dataset that has the average percentage attributable to each
cluster, and the average coordinates, for each population we’ve defined
(I’m again excluding our one individual from the Riverside Rescue Centre
here):

``` r

#We can get our GPS coordinates from the vervsource dataframe, and this time we'll rename 'Animal_ID' as 'sample'. We'll also replace the sample names from vervsource with those from gagnon22pop (the Kenya samples have a shorthand name in the VCF file; this solves that issue):
vervet.loc<-
  vervsource |> dplyr::mutate(sample = animal_id) |> dplyr::filter(gagnon22 == "1") |> dplyr::select(sample,lat,long) |> dplyr::mutate(
    sample = sample |>
      recode_values(sample ~ gagnon22pop$sample))

#For our cluster matrix, we'll need to pull out the population and sample columns from our 'gagnon22pop' dataset. Luckily, the cluster matrix from our structure analysis remains in the same order of individuals as our panel, so we can easily copy/paste:

sample=gagnon22pop$sample
population=gagnon22pop$population
qmatrix2<-as.data.frame(cbind(sample,population,gagnon22qmatrix)) %>% filter(population != "Limpopo")

qmatrix3<-full_join(qmatrix2,vervet.loc,by="sample") %>%
  na.exclude() %>%
  group_by(population) %>%
  summarise(C1=mean(as.numeric(V1)),
            C2=mean(as.numeric(V2)),
            C3=mean(as.numeric(V3)),
            C4=mean(as.numeric(V4)),
            C5=mean(as.numeric(V5)),
            C6=mean(as.numeric(V6)),
            C7=mean(as.numeric(V7)),
            C8=mean(as.numeric(V8)),
            C9=mean(as.numeric(V9)),
            C10=mean(as.numeric(V10)),
            Lat=mean(lat),
            Long=mean(long))
```

Let’s start out with a map of the Indian Ocean coast of Africa with
national boundaries for an inset. We can download the data from the
package **`rnaturalearth`**, and then convert them to **`ggplot2`**
mappable `sf` objects using the **`sf`** package:

``` r

coast<-rnaturalearth::ne_coastline(returnclass="sf")
countries<-ne_countries(returnclass="sf",sovereignty = c("South Africa","Zimbabwe","Botswana","Mozambique","Malawi","Lesotho","Eswatini","Zambia","United Republic of Tanzania","Kenya"))
saprovince<-rnaturalearth::ne_states(country='South Africa',returnclass="sf")
coast<-sf::st_crop(coast,xmin=14.9,ymin=-36,xmax=44,ymax=6)
countries<-sf::st_crop(countries,xmin=14.9,ymin=-36,xmax=44,ymax=6)
saprovince<-sf::st_crop(saprovince,xmin=14.9,ymin=-36,xmax=44,ymax=6)
```

Then, we can 1) create our map of the Indian Ocean coast of Africa so
that we can visualize the southern expansion populations using the
**`tmap`** package, and 2) map our our genetic clusters within the
*UCP1* gene region using the `tm_pies` functionality from the
**`tmap.glyphs`** package:

``` r

library(tmap)
library(tmap.glyphs)

za_widebox<-sf::st_bbox(c(xmin=14.9,ymin=-36,xmax=44,ymax=6),crs="+proj=longlat +datum=WGS84")

piepoints<-sf::st_as_sf(qmatrix3,coords=c("Long","Lat"),crs="+proj=longlat +datum=WGS84")

map<-
  tm_shape(countries,bbox=za_widebox) + tm_polygons(fill="gray95",col="black",lwd=1) +
  tm_shape(saprovince,bbox=za_widebox) + tm_polygons(fill="gray70",col="black",lwd=1) +
  tm_graticules(labels.size = 0.65,n.x=5,n.y=5,lwd=0.5) +
  tm_legend(title="Legend") +
  tm_compass(type = "arrow", position=c(0.25,0.90),size=1) +
  tm_scalebar(breaks = c(0,250,500,750,1000),text.size=0.5, position=c(0.1,0.99))

piemap<- map + tm_shape(piepoints) + tm_polygons() + tm_pies(
  parts = tm_vars(c("C1","C2","C3","C4","C5","C6","C7","C8","C9","C10"),multivariate=TRUE),
  fill.scale = tm_scale_categorical(values = c("olivedrab","yellowgreen","pink","lightpink2","purple4","purple2","seagreen3","darkgreen","seagreen","forestgreen")),
  lwd = 1,
  size = 0.75)

print(piemap)
```

![Piemap of STRUCTURE clusters for K = 10 clusters for the gagnon22geno
vervet \*UCP1\* dataset mapped onto mean population geolocations in
Africa.](figs/structure_piemap.png)

That’s a bit better. Now we can see that there is one *UCP1* cluster
(purple) that is mostly in *C. p. hilgerti* in East Africa (and that
very little of the *UCP1* clusters predominant in South Africa are found
in East Africa). We can also see that there’s much more commonality
between *UCP1* variation in *C. p. hilgerti* and *C. cynosuros*
(predominant clusters colored pink) than with *UCP1* variation within
South African *C. p. pygerythrus* (which perhaps fits with the
observations of Svardal *et al*. (2017) of high admixture overall
between *C. p. hilgerti* and *C. cynosuros*; or could be related to
difference in *UCP1* functionality).

In South Africa, there are some clear differences in *UCP1* variation
between the coastal populations (in which the yellow/green clusters
predominate) and Free State populations (where lighter darker greens are
more common), although Free State North *UCP1* also appears to be
comprised of a large portion of those coastal genetic clusters (which is
likely why the genetic distance between Free State North and KZN is so
low).

Overall, it looks like there’s strong localized homogeneity in *UCP1*
variation in *C. cynosuros*, and in the coastal *C. p. pygerythrus* (or
*C. p. cloeti*), while the rest of the populations appear to be more
variable.

We can actually look for putatively adaptive SNPs using **`LEA`**, as
well, but the program is apparently highly sensitive to user parameters
when the number of loci are small (small being a few thousand!) and the
sample size is small (a few hundred individuals!). This means our
results will likely be a function of whatever parameters we decide to
use, rather than a reflection of any real patterns, so it’s best not to
use it for this purpose.

\
\

#### Testing for Isolation by Distance

Details

To test for isolation by distance in this genomic region - in other
words, whether the amount of variation between populations is consistent
with how far apart they are geographically - we need to run a slightly
different kind of test. We’ll use the method followed in [this
paper](https://www.frontiersin.org/articles/10.3389/fpls.2018.00092/full),
in which they compare genetic and geographic distance matrices using
mantel tests.

The first step will be to construct our genetic distance matrix. This is
relatively easy (in fact, we more or less did this in the section on
F_(ST)).

First we need to return to our `gagnon22.genind` object and make sure
we’ve filtered out the samples from the Limpopo sanctuary (VSAI3005,
VSAJ2008), since their trapping location (the Riverside Wildlife
Rehabilitation Centre) does not match their genetic ancestry (in other
words, they’re not originally from Limpopo):

``` r

gagnon22.genind<-vcfR::vcfR2genind(gagnon22vcf,sep = "[|/]")
adegenet::strata(gagnon22.genind) <- gagnon22pop[(match(adegenet::indNames(gagnon22.genind), gagnon22pop$sample)), ] 
adegenet::setPop(gagnon22.genind) <- ~population

gagnon22.genindmat <- gagnon22.genind[adegenet::indNames(gagnon22.genind) != "VSAI3005"]
gagnon22.genindmat <- gagnon22.genindmat[adegenet::indNames(gagnon22.genindmat) != "VSAJ2008"]
```

Now, we need to get our geographic distance matrix ready. To do this,
we’ll rely on the `vervet.loc` dataset that we generated for our
STRUCTURE analysis.

For this to work, we have to make sure each matrix will have the same
individuals:

``` r

blah1<-as.vector(gagnon22.genindmat@strata$sample)
blah2<-as.vector(vervet.loc$sample)
intersect(blah1,blah2)
```

    #>  [1] "AG23"     "AG5417"   "VBOA1003" "VBOA1005" "VKA3055"  "VKB7174" 
    #>  [7] "VKC6251"  "VKD7361"  "VSAA2010" "VSAA2015" "VSAA2020" "VSAB1003"
    #> [13] "VSAB2009" "VSAB2010" "VSAB2011" "VSAB2012" "VSAB2017" "VSAB2023"
    #> [19] "VSAB3001" "VSAB3004" "VSAB5004" "VSAB5005" "VSAC1004" "VSAC1012"
    #> [25] "VSAC1014" "VSAC1015" "VSAC1016" "VSAD1003" "VSAE2005" "VSAE2009"
    #> [31] "VSAE2011" "VSAE3001" "VSAE3002" "VSAE3003" "VSAF1004" "VSAF1009"
    #> [37] "VSAF1011" "VSAF1012" "VSAF1015" "VSAG2001" "VSAG2003" "VSAG2005"
    #> [43] "VSAH1001" "VSAK3004" "VSAL1001" "VSAL2002" "VSAL3005" "VSAL4002"
    #> [49] "VSAL5001" "VSAM0021" "VSAM1003" "VSAM2001" "VSAM3001" "VSAM4001"
    #> [55] "VSAM5007" "VZA1001"  "VZA1002"  "VZA1003"  "VZA1004"  "VZA2005" 
    #> [61] "VZA2006"  "VZA3008"  "VZA3009"  "VZA3010"  "VZA4012"  "VZA4013" 
    #> [67] "VZC1014"  "VZC1015"  "VZC1017"  "VZC1018"  "VZC1020"

``` r

setdiff(blah1,blah2)
```

    #> character(0)

``` r

setdiff(blah2,blah1)
```

    #> [1] "VSAI3005" "VSAJ2008"

Oops! Looks like we still need to remove our Riverside monkeys from
`vervet.loc`:

``` r

vervet.loc.noriverside<-
  vervet.loc %>%
  dplyr::filter(sample != "VSAI3005") %>%
  dplyr::filter(sample != "VSAJ2008")
```

Now we can make our genetic distance matrix (using Nei’s distance):

``` r

gagnon22.gendist<-poppr::nei.dist(gagnon22.genindmat)
```

And here we’ll make our geographic distance matrix (with distance
measured in kilometers):

``` r

vervlocmat<-as.matrix(cbind(vervet.loc.noriverside$lat,vervet.loc.noriverside$long))
vervlocmat<-geodist::geodist(vervlocmat,measure="geodesic")
```

And now we can use a Mantel test to see if the geographic and genetic
distance matrices are strongly correlated among these 69 monkeys:

``` r

vegan::mantel(gagnon22.gendist,vervlocmat,method="pearson",na.rm=TRUE)
```

    #> 
    #> Mantel statistic based on Pearson's product-moment correlation 
    #> 
    #> Call:
    #> vegan::mantel(xdis = gagnon22.gendist, ydis = vervlocmat, method = "pearson",      na.rm = TRUE) 
    #> 
    #> Mantel statistic r: 0.4376 
    #>       Significance: 0.001 
    #> 
    #> Upper quantiles of permutations (null model):
    #>    90%    95%  97.5%    99% 
    #> 0.0816 0.1124 0.1356 0.1710 
    #> Permutation: free
    #> Number of permutations: 999

These results suggest that the two matrices are very strongly positively
correlated (p = 0.001) with a Mantel *r* of 0.4376. This is strong
evidence that, among vervets in the southern expansion, isolation by
distance can explain a lot (44%) of the variation seen in the *UCP1*
region.

Importantly, this is taken from the entire *UCP1* region, which includes
the coding and non-coding regions. It’s possible we could get different
results from the coding regions compared to the non-coding regions (for
example, if the *UCP1* protein is relatively conserved, we’d expect to
see less of a correlation with geographic distance when analyzing just
the exons).

\

#### Identifying selection

Details

Coming soon!

The pipeline created by Christian M. Gagnon and Christopher A. Schmitt
also contains code for using the VCF data in `gagnon22vcf` to infer
evidence of selection in the *UCP1* gene region. These will be included
in a future version of the **`vervets`** package!

In the meantime, the methods and code used to generate the inferences of
selection published in [Gagnon *et al*.
(2022)](https://doi.org/10.1098/rspb.2022.1254) from these data are
available on
[Dryad](https://datadryad.org/dataset/doi:10.5061/dryad.k3j9kd59z) and
[Zenodo](https://zenodo.org/records/6672756).

\

#### Isolating a gene/region of *your* choice

Details

To isolate a gene of choice from the whole genome savanna monkey data,
you can use *tabix* (found in the non-***R*** program *htslib*) in
tandem with the data archived in the European Variation Archive (EVA)
and gene annotation details available on *Ensembl*. The easiest way to
download *htslib* and many other bioinformatics programs is via
[homebrew](https://brew.sh/). We’ll demonstrate here using the code we
used to generate our *UCP1* VCF file, `gagnon22vcf`.

Our resource of choice for vervet genomic data has been the [*Ensembl
Genome
Browser*](https://mart.ensembl.org/Chlorocebus_sabaeus/Info/Index).
*Emsembl* recently updated their servers and webpage in a way that makes
this a much less useful resource; thankfully, the old version of
*Ensembl* is still available and will be linked here.

Always remember to double check the *version* of the reference genome
you’re using for coordinates. Here, we use the *ChlSab1.1* reference
genome, in which the *UCP1* gene region is on chromosome 7, with the
following positions: **7:87,492,195-87,502,665**. For the analyses in
Gagnon *et al*. (2022), we added 10k base pairs to each end of the gene
in order to capture any upstream or downstream cis-regulatory regions.

In the code below, we first isolate the *UCP1* gene from the whole
genome data. Then, we subset the data to include just the three southern
expansion populations. In our analyses, we also isolate the data
separately for analyses of specific taxa or subpopulations, but these
will not be explicitly included in the code below (as they replicate the
code presented with no changes other than population name). Finally, we
get a list of variants from our isolated region that we can use for all
downstream analyses.

We use *tabix* to first separate out the gene region from the whole
genome VCF, along with potential regulatory regions 10kb up and
downstream of the gene. Note, here, that in the vervet dataset
chromosome name is not simply a number, but has the prefix ‘CAE’
appended (i.e., for chromosome 7, instead of ‘7’ it’s ‘CAE7’):

Here is the code to download the VCF file from the EVA online
repository. Beware: this file is large (a little over 2 GB):

``` bash
wget https://ftp.ebi.ac.uk/pub/databases/eva/PRJEB22988/Svardal_et_al_2017_vervet_monkey_SNPs_imputed_phased.vcf.gz
```

Next, we have to index the VCF file (this will create a file called
`Svardal_et_al_2017_vervet_monkey_SNPs_imputed_phased.vcf.gz.tbi`). This
is comparatively easy (you can also download the index provided by EVA):

``` bash
tabix -p vcf Svardal_et_al_2017_vervet_monkey_SNPs_imputed_phased.vcf.gz
```

Finally, this code cuts from the original VCF file only the positions
you define, and saves them into a new, smaller VCF file called
`vervUCP1.full.vcf`:

``` bash
tabix -h Svardal_et_al_2017_vervet_monkey_SNPs_imputed_phased.vcf.gz CAE7:87482195-87512665 > vervUCP1.full.vcf
```

**NOTE**: If your vcf file has a `.gz` at the end, it means that it’s a
compressed, or *gunzipped*, VCF file. Compressing a VCF file can save a
lot of memory. To learn more about this format, how to work with it, and
how to zip and unzip, see
[here](https://www.geeksforgeeks.org/gunzip-command-in-linux-with-examples/).
This tutorial primarily works with non-zipped VCFs, but if your gene
region is large, you may want to work with the gunzipped version.

Let’s take a look and make sure everything downloaded ok, using the
`less` command:

``` bash
less vervUCP1.full.vcf
```

If your file is gunzipped, here’s how you use the `less` command:

``` bash
gunzip -c vervUCP1.full.vcf.gz | less
```

Remember: to exit the `less` view of a file in Terminal, simply press
the `q` key (for “quit”).

Let’s also take a quick look at how many variant calls we have in this
gene region:

``` bash
wc -l vervUCP1.full.vcf
grep -c "^##" vervUCP1.full.vcf
```

If running this code to replicate our analyses from the manuscript on
*UCP1* should see 865 lines in the VCF file (in response to the first
command), only 38 of which are metadata headlines (in response to the
second command). That means there are 826 lines representing individual
variant calls in the *UCP1* gene region, for 163 individual vervets in
the full dataset. Humans have about 208 variants in the gene alone, so
we’ve got a lot of variation to work with.

To isolate a set of vervets from the VCF file - like the southern
expansion (*C. p. pygerythrus*,*C. cynosuros*, and *C. p. hilgerti*) -
we’ll need to download `gagnon22pop` as a text file and then search for
the three taxonomic indicators simultaneously using the ‘egrep’ command
to crate an `animal_id` list:

``` bash
egrep -w 'pygerythrus|cynosuros|hilgerti' gagnon22pop | cut -f1 > SEexp.samples.list
```

Then you can use `vcftools` to subset the VCF accordingly to create a
VCF file that just contains the monkeys from the southern expansion:

``` bash
vcftools --vcf vervUCP1.full.vcf --keep SEexp.samples.list --recode --out seUCP1
mv seUCP1.recode.vcf seUCP1.vcf
```

Now, if you wanted to, for example, run this analytical pipeline on
another gene, you’d simply note the positions on *Ensembl* (again adding
some additional flanking regions to capture cis-regulatory variation),
and enter them in the appropriate line of code. After that, you can run
the VCF through the same analyses, above, to learn more about variation
in that gene region among vervets!

\

\
