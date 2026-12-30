# Vervet Morphometrics

[Trudy R. Turner](https://sites.uwm.edu/trudy/)’s work, which intiated
the collections included here as part of the International Vervet
Research Consortium, began in 1973 with a focus on two data types:
morphometrics and genetics. Our cleaned morphometric dataset,
`vervmorph` is perhaps our most comprehensive (and the most fun and
productive to play with without reaching across data types; although
that’s also great fun).

![IVRC morphometric measures, from Turner et al.
(1997)](figs/vervet_measures.png)

For the collection of savanna monkey morphological data, we follow the
protocol recommendations of the [Bones and Behavior Working
Group](https://wp.nyu.edu/csho/research/bones-and-behavior-working-group/)
for standardized anthropometric body measurements on living non-human
primates. For more details, you can also see the methods outlined by
Turner *et al.* (1997), and further described by Turner *et al.* (2018).

Our adherence to these measurement protocols is only possible because
all vervets sampled by the IVRC are anesthetized by a professional
veterinarian or trained scientist (in adherence with animal ethics
review requirements and local laws), and so able to be handled safely
for both the measurer and the monkey. Less invasive options that don’t
require anesthetization for measuring body mass (like [training or
baiting wild vervets to step on a portable
scale](https://doi.org/10.1002/ajpa.23960)) or certain body measures
(like [parallel laser
photogrammetry](https://www.maderasrfc.org/wp-content/uploads/2018/09/Barrickman_et_al-2015-American_Journal_of_Primatology.pdf))
are currently available but were not used in IVRC collections.

Here, we’ll help you to learn more about the `vervmorph` dataset by
highlighting a few key columns/variables, and running through a few data
demonstrations with `vervmorph` and two of its subsidiary datasets,
`turner97` and `turner18` (which may be used to teach and/or replicate
key analyses from papers published by IVRC members).

## `vervmorph`

Let’s start with `vervmorph`. This curated dataset contains 60 variables
(n = 2,436 measurement sets):

``` r

library(vervets)
glimpse(vervmorph)
```

```
#> Rows: 2,436
#> Columns: 60
#> $ animal_id                        <fct> SKBRF_R272, SKBRF_S961, SKBRF_T099, S…
#> $ retrap                           <fct> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0…
#> $ sex                              <fct> F, F, F, F, F, F, F, F, NA, F, F, F, …
#> $ dental_age                       <fct> NA, NA, NA, NA, NA, NA, NA, NA, NA, N…
#> $ age_chron_est                    <fct> NA, NA, NA, NA, NA, NA, NA, NA, NA, N…
#> $ taxon                            <fct> Chlorocebus sabaeus, Chlorocebus saba…
#> $ collection                       <fct> UCLA St. Kitts 2010, UCLA St. Kitts 2…
#> $ group                            <fct> "SKBRF 14", "SKBRF 17", "SKBRF 5", "S…
#> $ region                           <fct> St. Kitts, St. Kitts, St. Kitts, St. …
#> $ country                          <fct> St. Kitts & Nevis, St. Kitts & Nevis,…
#> $ date                             <date> 2010-01-15, 2010-01-15, 2010-01-15, …
#> $ mass_kg                          <dbl> 4.31, 4.87, 5.00, 3.75, 3.80, 4.31, 3…
#> $ body_length                      <dbl> 33.5, 35.5, 37.0, 34.5, NA, NA, NA, N…
#> $ head_tape                        <dbl> 10.0, 9.5, 9.5, 9.0, NA, NA, NA, NA, …
#> $ tail                             <dbl> 61.0, 53.5, 56.0, 60.0, NA, NA, NA, N…
#> $ upper_arm                        <dbl> 15.0, 13.5, 14.5, 13.5, NA, NA, NA, N…
#> $ lower_arm                        <dbl> 14.5, 13.0, 12.5, 13.0, NA, NA, NA, N…
#> $ hand                             <dbl> 9.0, 8.0, 8.5, 8.0, NA, NA, NA, NA, N…
#> $ upper_leg                        <dbl> 16.5, 15.0, 16.0, 14.0, NA, NA, NA, N…
#> $ lower_leg                        <dbl> 16.5, 16.0, 16.5, 16.0, NA, NA, NA, N…
#> $ foot                             <dbl> 14.0, 12.5, 12.0, 12.0, NA, NA, NA, N…
#> $ body_breadth                     <dbl> 65.5, 63.0, NA, NA, NA, NA, NA, NA, N…
#> $ chest_girth                      <dbl> 30.0, 33.0, 31.0, 30.0, NA, NA, NA, N…
#> $ head_length                      <dbl> 7.2, 7.3, 7.0, 7.6, NA, NA, NA, NA, N…
#> $ head_breadth                     <dbl> 4.4, 6.2, 5.6, NA, NA, NA, NA, NA, NA…
#> $ head_height                      <dbl> 5.9, 6.4, 5.8, 6.6, NA, NA, NA, NA, N…
#> $ shoulder_breadth                 <dbl> 9.5, 9.1, 9.6, 6.1, NA, NA, NA, NA, N…
#> $ biiliac_breadth                  <dbl> 7.0, 7.4, 7.6, 7.8, NA, NA, NA, NA, N…
#> $ knee_breadth                     <dbl> 2.1, 2.2, 2.1, 2.3, NA, NA, NA, NA, N…
#> $ elbow_breadth                    <dbl> 1.9, 1.8, 2.0, 2.1, NA, NA, NA, NA, N…
#> $ waist_circumference              <dbl> 26.5, 28.0, 28.0, 25.5, NA, NA, NA, N…
#> $ upper_arm_circumference          <dbl> 13.0, 15.0, 12.0, 13.5, NA, NA, NA, N…
#> $ thigh_circumference              <dbl> 17.5, 20.5, 19.0, 18.5, NA, NA, NA, N…
#> $ sternal_notch_to_pubic_symphysis <dbl> 34.0, 33.0, 30.0, 28.5, NA, NA, NA, N…
#> $ canine_length                    <dbl> 5.96, NA, 15.00, 11.30, NA, NA, NA, N…
#> $ secondigit_left                  <dbl> 25.98, 22.10, 21.84, 0.65, NA, NA, NA…
#> $ fourthdigit_left                 <dbl> 27.75, 26.42, 29.85, 26.04, NA, NA, N…
#> $ secondigit_right                 <dbl> 27.44, 20.56, NA, 21.72, NA, NA, NA, …
#> $ fourthdigit_right                <dbl> 30.40, 28.49, NA, 28.03, NA, NA, NA, …
#> $ sf_subscap                       <dbl> NA, NA, NA, NA, NA, NA, NA, NA, NA, N…
#> $ sf_aboveumbil                    <dbl> NA, NA, NA, NA, NA, NA, NA, NA, NA, N…
#> $ sf_belowumbil                    <dbl> NA, NA, NA, NA, NA, NA, NA, NA, NA, N…
#> $ sf_midbiceps                     <dbl> NA, NA, NA, NA, NA, NA, NA, NA, NA, N…
#> $ sf_suprailiac                    <dbl> NA, NA, NA, NA, NA, NA, NA, NA, NA, N…
#> $ testis_volume                    <dbl> NA, NA, NA, NA, NA, NA, NA, NA, NA, N…
#> $ penis_length                     <dbl> NA, NA, NA, NA, NA, NA, NA, NA, NA, N…
#> $ parity_status                    <fct> NA, NA, NA, NA, NA, NA, NA, NA, NA, N…
#> $ morph_comments                   <chr> NA, NA, "albino, left hand-deformed o…
#> $ bmi                              <dbl> 38.4, 38.6, 36.5, 31.5, NA, NA, NA, N…
#> $ measurer                         <fct> JDC/TT, JDC/TT, JDC/TT, JDC/TT, JDC/T…
#> $ long                             <dbl> -62.783, -62.783, -62.783, -62.783, -…
#> $ lat                              <dbl> 17.3578, 17.3578, 17.3578, 17.3578, 1…
#> $ elevation                        <dbl> NA, NA, NA, NA, NA, NA, NA, NA, NA, N…
#> $ agri                             <fct> NA, NA, NA, NA, NA, NA, NA, NA, NA, N…
#> $ humfood                          <fct> NA, NA, NA, NA, NA, NA, NA, NA, NA, N…
#> $ rubbish                          <fct> NA, NA, NA, NA, NA, NA, NA, NA, NA, N…
#> $ provision                        <fct> NA, NA, NA, NA, NA, NA, NA, NA, NA, N…
#> $ humact                           <fct> NA, NA, NA, NA, NA, NA, NA, NA, NA, N…
#> $ hi_index                         <fct> NA, NA, NA, NA, NA, NA, NA, NA, NA, N…
#> $ hi_group                         <fct> Captive, Captive, Captive, Captive, C…
```

Details describing each of the variables, along with definitions for
each of the measurements, are available at
[`?vervmorph`](https://fuzzyatelin.github.io/vervets/reference/vervmorph.md),
but we’ll go over a few key variables for understanding and working with
the dataset here.

As highlighted in all documentation for the **`vervets`** package,
`vervmorph` is linked to all other datasets in the package by two
important indexing columns:

\

### `animal_id`

Details

The most important organizing variable for all datasets associated with
`vervmorph` is the `animal_id`, which allows you to associate all the
various datasets through the individual savanna monkeys sampled.

Most of the `animal_id` variables actually convey some basic information
about the monkeys, themselves (country of origin, location within the
country, and group). See
[`?vervmorph`](https://fuzzyatelin.github.io/vervets/reference/vervmorph.md)
and scroll to the `animal_id` details to learn more.

In all, `vervmorph` in **`vervets`** v.0.0.0.999 contains information on
sample and data availability for 2409 savanna monkeys that have been
trapped and measured by IVRC members from across Africa and the
Caribbean. This number will increase with future collections as IVRC
sampling continues!

\

### `collection`

Details

![The BU Collection 2016 in Soetdoring Nature Reserve, image by Ryan
Cadiz](figs/schmitt_bucollection2016.png)

The second most important organizing variables is the `collection`,
which identifies a particular research effort or field season that
resulted in the collection of associated sets of measurements,
biological samples, and downstream data. You can see the names of the
different `collection` sets, and how many monkeys are associated with
them, here:

``` r

summary(vervmorph$collection)
```

    #>       BU South Africa 2016       BU South Africa 2017 
    #>                        105                         85 
    #>       BU South Africa 2018           TT Ethiopia 1973 
    #>                         50                        124 
    #>              TT Kenya 1978            TT South Africa 
    #>                        361                        258 
    #>           UCLA Africa 2009     UCLA South Africa 2010 
    #>                         53                        482 
    #>     UCLA South Africa 2011        UCLA St. Kitts 2010 
    #>                         40                        297 
    #> UCLA St.Kitts & Nevis 2011       UCLA The Gambia 2011 
    #>                        425                        156

Remember that, *data from different collections may be subject to
different constraints or methods*, even if collected on the same monkey
at the same research site.

The different nature of each `collection` can also make quantifying
complete cases for `vervmorph` a bit tricky, as some collections either
had not yet or chose not to collect certain variables:
![](vervet_morphometrics_files/figure-html/unnamed-chunk-6-1.png)

Given this, your best bet for answering a morphometric question of
interest is to either come in with an idea of what you’d like to look at
*a priori* and parse the data from there, or pare down the dataset on
the fly to make sure you’re not dumping a potentially useful data point.

\

Aside from these indexing columns, there are a few other key variables
that are imporant for working effectively with the `vervmorph` dataset,
in particular:

\

### `retrap`

Details

An important modifying variable to be aware of with `animal_id` is
`retrap`. This is a binary variable that indicates if an individual was
sampled multiple times. In all cases, the first incident of a monkey
being trapped will be assigned `retrap == "0"`, with subsequent
trappings assigned `retrap == "1"`:

``` r

vervmorph %>% filter(retrap == "1") %>% group_by(animal_id) %>% summarize(n = n()) %>% print(n = 30)
```

    #> # A tibble: 23 × 2
    #>    animal_id     n
    #>    <fct>     <int>
    #>  1 TT_B024       1
    #>  2 VSAA1000      1
    #>  3 VSAA1016      1
    #>  4 VSAA1017      1
    #>  5 VSAA1019      1
    #>  6 VSAA1020      1
    #>  7 VSAA1027      1
    #>  8 VSAA1028      1
    #>  9 VSAA1030      1
    #> 10 VSAA1036      1
    #> 11 VSAA1038      2
    #> 12 VSAA1043      1
    #> 13 VSAA1045      1
    #> 14 VSAA1046      1
    #> 15 VSAA1050      1
    #> 16 VSAA1051      1
    #> 17 VSAA1054      1
    #> 18 VSAA1066      1
    #> 19 VSAA1067      1
    #> 20 VSAA2006      1
    #> 21 VSAA2027      1
    #> 22 VSAB2076      1
    #> 23 VSAB2085      1

Although clearly rare in the current dataset (most monkeys only have one
or two measurement datasets from subsequent retrappings), plans for
longitudinal sampling are underway, and the number of retraps will
(hopefully) increase with future package updates. For now, to avoid the
potential pitfalls of having duplicate `animal_id` entries in analyses,
unless your focus is on longitudinal sampling *we strongly recommend
starting every analysis/query of the data by filtering out retraps*
(i.e., `vervmorph %>% filter(retrap == "0")`).

\

### `measurer`

Details

As you can see above, different collections in the `vervmorph` data may
include differing sets of measurements, and, perhaps more importantly,
sometimes a different `measurer`:

``` r

summary(vervmorph$measurer)
```

    #>    CAS JDC/TT    NCD     TG     TT   NA's 
    #>    977    599     24    116    511    209

The `measurer` provides the initials of the IVRC team member who
collected the body measurements. The most prominent will be `TT` for
Trudy R. Turner, `CAS` for Christopher A. Schmitt, and `JDC` for
Jennifer Danzy Cramer (although there are several others, as well).

![CAS measuring body breadth of a vervet, image by Ryan
Cadiz](figs/schmitt_bodybreadth1.png)

Although IVRC members strove for strong inter-observer reliability -
both by following the 2009 measuring protocol of the [Bones & Behavior
Working Group Protocol
(2009)](https://wp.nyu.edu/csho/research/bones-and-behavior-working-group/)
(see
[`?vervmorph`](https://fuzzyatelin.github.io/vervets/reference/vervmorph.md)
for descriptions of each measure aligned with that protocol for each
variable) and by being trained directly by and conducting initial
inter-observer reliability assessments with Dr. Turner herself - we’ve
noticed that some measures that are less constrained by bony landmarks
(like `body_breadth` and `sternal_notch_to_pubic_symphysis`) may be more
difficult to align than others, in part due to the monkeys’ own
flexibility (i.e., both these measures involve stretching our the monkey
to collect them, and it’s possible some measurers stretch more or less
than others).

Checking the reliability for your variables of interest by `measurer`
should be a first step in checking to make sure that the data are
without observer bias… for example, let’s see what happens if we
investigate the inter-`measurer` variation in `body_breadth`, a
measurement we know to have some wiggle by `measurer`, among just
weanling (`dental age == "2"`) South African vervets:

``` r

vervpalette<-c("deepskyblue","gold2","burlywood4","gray20","gray97","firebrick1")

# This beautiful plot structure is thanks to Cédric Scherer, and the source code can be found here: https://www.cedricscherer.com/2021/06/06/visualizing-distributions-with-raincloud-plots-and-how-to-create-them-with-ggplot2/

add_sample <- function(x) {
  return(c(y = max(x) + .025, 
           label = length(x)))
}

vervmorph |>
  dplyr::filter(country == "South Africa" & dental_age == "2") |>
  dplyr::select(body_breadth,measurer) |>
  na.omit() |>
  droplevels() |>
  ggplot(aes(y = body_breadth, x = measurer)) +
   ggdist::stat_halfeye(aes(color = measurer,
                            fill = after_scale(lighten(color, .5))),
                            adjust = 0.5,
                            width = 0.6,
                            .width = 0,
                            justification = -.3, 
                            point_colour = NA) +
  geom_boxplot(width = 0.25, 
               aes(color = measurer, 
                   fill = after_scale(lighten(color, .5))),
               outlier.color = NA) +
  geom_point(size = 2, 
             alpha = .3,
             aes(color = measurer),
             position = position_jitter(seed = 1, width = .2)) + 
  stat_summary(geom = "text",
               fun = "median",
               aes(label = round(after_stat(y), 1),
                   color = stage(measurer, after_scale = darken(color, .1, space = "HLS"))),
               family = "Helvetica",
               fontface = "bold",
               size = 4.5,
               vjust = -1.5) +
  stat_summary(geom = "text",
               fun.data = add_sample,
               aes(label = paste("n =", after_stat(label)),
                   color = stage(measurer, after_scale = darken(color, .1, space = "HLS"))),
               family = "Helvetica",
               size = 4,
               hjust = 0,
               vjust = 0) +
  scale_color_manual(values = vervpalette, guide = "none") +
  scale_fill_manual(values = vervpalette, guide = "none") +
  labs(x = "Measurer",
       y = "Body Breadth (cm)",
       title = "Variation in body breadth among weanling<br>South African vervets by IVRC measurer") +
  theme(plot.title = ggtext::element_markdown()) +
  theme(axis.text.y = element_text(color = darken(vervpalette, .1, space = "HLS"), size = 12, face = "bold")) +
  coord_flip(xlim = c(1.2, NA), clip = "off") +
  theme(plot.margin = margin(15, 20, 10, 15))
```

![](vervet_morphometrics_files/figure-html/unnamed-chunk-9-1.png)

[`?vervmorph`](https://fuzzyatelin.github.io/vervets/reference/vervmorph.md)
tells us that `body_breadth`, as defined in the Bones & Behavior
protocol, is the distance “in centimeters as measured using a tape
measure from the tip of the right third digit to tip of the left third
digit with arms fully extended while supine”.

Looking at the distribution of measurements above, most IVRC measurers
look like they’re more or less in line with each other. However…

``` r

vervmorph |>
  dplyr::filter(country == "South Africa" & dental_age == "2") |>
  dplyr::select(body_breadth,measurer) |>
  na.omit() |>
  droplevels() |>
  lm(formula=body_breadth~measurer) |>
  anova()
```

    #> Analysis of Variance Table
    #> 
    #> Response: body_breadth
    #>            Df  Sum Sq Mean Sq F value  Pr(>F)  
    #> measurer    3  130.54  43.513  3.2735 0.02242 *
    #> Residuals 179 2379.39  13.293                  
    #> ---
    #> Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1

A quick ANOVA shows us that the measurements taken by `CAS` are
significantly longer than those taken by `TT`. This could be…

- An artifact of how the measurement is collected - how firmly you pull
  apart the arms to measure body breadth might influence the measurement
  by as much as a centimeter (which could account for the difference).
- Bias due to regional morphological variation for particular measurers
  and the collections they’ve worked on (i.e., `CAS` measurements are
  biased towards Soetdoring Nature Reserve and the Gariep Dam area due
  to the BU collections).
- Bias towards a particular sex. Aalthough there isn’t much sexual
  dimorphism at this age among vervets, it bears consideration.
- An artifact of sample size - `CAS` measured twice as many individuals
  in this age class in South Africa than `TT`, which might also be a
  factor.

The point of this exercise is to convince you to do your due diligence
in identifying potential confounding variables before running any
serious analysis, which includes checking to account for potential bias
by `measurer`!

\

### Measurement types

Within `vervmorph` are a number of different variables related to vervet
morphology, each collected in various ways using various tools. We’ll
briefly go over some of them here (and you can check out the
documentation below from our teaching/replication datasets, `turner97`
and `turner18`, for illustrations of some of the variation we see in
them).

For greater detail about these measurements, please consult
[`?vervmorph`](https://fuzzyatelin.github.io/vervets/reference/vervmorph.md),
the [Bones & Behavior Working Group
protocol](https://bpb-us-e1.wpmucdn.com/wp.nyu.edu/dist/b/2067/files/2023/12/protocolJune2009.pdf),
and see [Turner *et al*.
(1997)](https://doi.org/10.1002/(SICI)1096-8644(199705)103:1%3C19::AID-AJPA3%3E3.0.CO;2-8)
and [Turner *et al*. (2018)](https://doi.org/10.1002/ajpa.23459).

#### Body mass

Details

![CAS weighing an adult male vervet at Soetdoring during BU Collection
2016.](figs/schmitt_weighbag.png)

One of the most important measurements is weight, or body mass
(`mass_kg`), which we collect using a digital hanging scale, with the
monkey placed in a weigh bag.

Body mass is a fundamentally important measurement associated with
several other morphometric variables, and crucial for understanding
general morphology and body condition; as such, we generally recommend
excluding measurements from individuals missing `mass_kg` for most
morphological studies. Unfortunately, there are a few individuals for
which this is the case (wherein full measurements are available despite
missing `mass_kg`) due to rare high-volume trapping moments, which we
have intentionally excluded from the `vervmorph` dataset.

\

#### Tape measures

Details

![CAS measuring upper_arm using a tape measure an adult male vervet at
Soetdoring during BU Collection 2016.](figs/schmitt_tape_upperarm.png)

The most basic measurements we take, and which IVRC measurers have been
collecting the longest, are taken with a simple tape measure (available
at most pharmacies or fabric stores in the United States) to the nearest
half centimeter (cm).

These include `body_length`, `head_tape`, `tail`, `upper_arm`,
`lower_arm`, `hand`, `upper_leg`, `lower_leg`, `foot`, `body_breadth`,
`chest_girth`, `waist_circumference`, `upper_arm_circumference`,
`thigh_circumference`, and `sternal_notch_to_pubic_symphysis`.

See
[`?vervmorph`](https://fuzzyatelin.github.io/vervets/reference/vervmorph.md)
for details on how we collect each of these measurements in the field.

\

#### Spreading caliper measures

Details

![CAS measuring knee_breadth using a spreading calipers on an adult male
vervet at Soetdoring during BU Collection
2016.](figs/schmitt_scalipers_knee.png)

Starting in the `UCLA South Africa 2010` collection, we began collecting
added measurements with a spreading caliper (bought from the sadly
now-defunct Paleo-Tech Concepts, but still available online through
[other
platforms](https://www.francecasts.com/osteometrics-1?pgid=kz90mlu0-a2ed8e72-09e7-479f-bfdd-1d67e6e5bb05)).
These are are measured to the nearest tenth of a centimeter (cm).

These include `head_length`, `head_breadth`, `head_height`,
`shoulder_breadth`, `biiliac_breadth`, `knee_breadth`, and
`elbow_breadth.`

See
[`?vervmorph`](https://fuzzyatelin.github.io/vervets/reference/vervmorph.md)
for details on how we collect each of these measurements in the field.

\

#### Digital caliper measures

Details

![CAS measuring canine_length using a digital calipers on an adult male
vervet at Soetdoring during BU Collection
2016.](figs/schmitt_dcalipers_canine.png)

Starting in the `UCLA South Africa 2010` collection, we began collecting
added measurements with a [Mitutoyo ABSOLUTE Digimatic
Caliper](https://www.mitutoyo.com/products/small-tool-instruments-and-data-management/calipers/digimatic-calipers/absolute-digimatic-caliper/?_gl=1*7gvcdg*_up*MQ..*_ga*MTMwMzQ0MTQ5NC4xNzk4MzExMjc1*_ga_TS5QB24TR1*czE3OTgzMTEyNzQkbzEkZzEkdDE3OTgzMTEyOTUkajM5JGwwJGg1NjMyODE2NzU.).
These are are measured to the nearest hundredth of a millimeter (mm).

These include `canine_length`, `secondigit_left`, `fourthdigit_left`,
`secondigit_right`, `fourthdigit_right`, and `penis_length`.

See
[`?vervmorph`](https://fuzzyatelin.github.io/vervets/reference/vervmorph.md)
for details on how we collect each of these measurements in the field.

\

#### Lange caliper measures

Details

![CAS measuring sf_aboveumbil using a Lange calipers on an adult male
vervet at Soetdoring during BU Collection
2016.](figs/schmitt_lange_aboveumbil.png)

Starting in the `BU South Africa 2016` collection, we began collecting
added measurements with a [Lange Skinfold
Caliper](https://langecaliper.com). These are are measured to the
nearest half millimeter (mm).

These include the subscapular (`sf_subscap`), above umbilicus
(`sf_aboveumbil`), below umbilicus (`sf_belowumbil`), mid-biceps
(`sf_midbiceps`), and suprailiac (`sf_suprailiac`) skin fold
thicknesses.

See
[`?vervmorph`](https://fuzzyatelin.github.io/vervets/reference/vervmorph.md)
for details on how we collect each of these measurements in the field.

\

#### Orchidometer

Details

![CAS measuring testis volume using an orchidometer on an adult male
vervet at Soetdoring during BU Collection
2016.](figs/schmitt_testes.png)

Starting in the `UCLA South Africa 2010` collection, we began collecting
added measurements of testis volume (`testis_volume`) using an
[orchidometer](https://accuratesurgical.com/urology-infertility-test-size-orchidometer/orchidometer/),
which is a standard and widely available human biomedical tool used for
the same purpose.

Measurements are constrained by the volumes available on the
orchidometer, which are expressed in milliliters (ml).

See
[`?vervmorph`](https://fuzzyatelin.github.io/vervets/reference/vervmorph.md)
for details on how we collect this measurement in the field.

\

### Other variables

#### `parity_status`

Details

In female savanna monkeys, `parity status` may be roughly estimated
based on nipple length/morphology. Lactation status may also be noted in
`morph_comments` when `parity status` is checked, as lactating females
will often express a small amount of milk when the nipple is palpated.
Pregnancy status may also be noted when there is time for the
veterinarian to do a proper assessment via palpation, although this is
rare in the dataset.

When possible, measurers will estimate `parity status` for all females
that do not appear `nulliparous`; in other words, females who have
nipple morphology consistent with never having nursed, in which case the
nipples are indistinguishable from those seen in males.

`parity_status` generally has three categories:

![Nipples of a nulliparous female vervet at dental age 3 from Gariep
Dam.](figs/nulliparous.png)

- `nulliparous`, in which the nipples are indistinguishable from those
  of males, indicating a lack of having ever nursed. Generally, females
  in `dental_age` 1-3 are assumed `nulliparous`. `parity_status` may
  vary for females in `dental_age` 4-6 depending on the site/location,
  presumably due to variation in resource abundance and caloric intake.

![Nipples of a primiparous female vervet at dental age 5 from Gariep
Dam.](figs/primiparous.png)

- `primiparous`, in which the nipples are slightly raised, indicative of
  having just begun to nurse. These nipples may also express milk upon
  palpation, indicative of current lactation (which itself may be an
  indicator of pregnancy or having an infant or young juvenile). Females
  in `dental_age` 4-7 may be `primiparous` depending on the
  site/location, presumably due to variation in resource abundance and
  caloric intake.

![Nipples of a multiparous female vervet at dental age 6 from Gariep
Dam.](figs/multiparous.png)

- `multiparous`, in which the nipples are elongated, indicative of
  having nursed extensively, multiple times. These nipples may also
  express milk upon palpation, indicative of current lactation (which
  itself may be an indicator of pregnancy or having an infant or young
  juvenile). The nipples of `multiparous` females may also have unique
  melanated markings, lengths, and individual morphologies that enable
  individual identification of reproductive-age females in the field.

When possible, the `measurer` will estimate and note parity status for
all females that do not appear `nulliparous`. Generally, females in
`dental_age` 1-3 are assumed `nulliparous` and this is not noted
explicitly in the `morph_comments`; generally, nulliparity is only noted
in dental adults where this is relatively unusual.

In cases where a veterinarian is able to assess pregnancy status via
palpation, or in which nipple morphology indicates nursing but may be
indistinguishable between `primiparous` or `multiparous`,
`parity_status` may be noted simply as `parous`.

Male `parity_status` should always be noted as `NA`. Unfortunately, on
high-volume trapping days nipple morphology may not be noted in all
potentially reproductive-age females due to time constraints, in which
case `parity_status` will also be noted as `NA`.

Despite the assumption that a lack of notation of `parity_status`
indicates nulliparity for `dental_age` 1-3, we recommend that users of
these data *not* assume that a lack of notation of `parity_status` for
females in `dental_age` 4-7 indicates nulliparity, as we ourselves do
not make this assumption; should you choose to make that assumption to
increase the sample size for `parity_status`, we recommend that you be
explicit about having done so, and about its potential inaccuracy.

\

#### `morph_comments`

Details

The `morph_comments` field is more or less a “notes” section for
observations made at the time of sample and data collection.

This variable may include remarkable phenotypic traits (such as whether
the monkey has a broken tail or characteristic wound that might help
with individual recognition), observed details on parity or lactation
status, whether there is an associated infant or other individuals
trapped in the same trap, indications of disease and body condition, and
more.

Although you can certainly use the details noted in `morph_comments` to
create novel variables (this is how the variable `parity_status` was
built), be warned that the building of such variables *post hoc* from
comments is both time-consuming and may not be comprehensive or complete
as they depend on the ability of the `measurer` or assisting recorder at
the time to attend to them (and were likely not recorded on heavy
trapping days when monkeys had to be processed quickly and efficiently).

\

#### Human impact variables

Details

The Human impact variables indicate the presence or absence of
agricultural lands (`agri`), accesible human foods (`humfood`), garbage
dumps or rubbish bins (`rubbish`), indirect or direct human provisioning
(`provision`), and a three-scale indicator of the intensity of human
activities (`humact`) in an associated savanna monkey group home range,
and from these variables are derived the associated Human Impact Index
(`hi_index`) and Group (`hi_group`) values. This system was created by
J. D. Pampush as part of his M.S. Thesis with Trudy R. Turner at
University of Wisconsin - Milwaukee, and used by the IVRC in several
publications.

These values may not be available for all collections or sites, and are
primarily associated with **`vervets`** datasets `turner18`,
`loudon14isotopes`, and `fourie15haircort`.

\

## Teaching/Replication datasets

`vervmorph` also includes two subsidiary datasets derived from published
IVRC analyses that can be used for teaching and replication:

- `turner97`, representing a subset of 361 vervet monkeys (*Chlorocebus
  pygerythrus hilgerti*) from four sites in Kenya, which can be used to
  replicate the [Turner *et al.*
  (1997)](https://doi.org/10.1002/(SICI)1096-8644(199705)103:1%3C19::AID-AJPA3%3E3.0.CO;2-8)
  paper on vervet monkey body size and growth.

- `turner18`, representing a subset of 1,824 savanna monkeys from four
  taxa (*C. aethiops* in Ethiopia, *C. pygerythrus hilgerti* in Kenya,
  *C. pygerythrus pygerythrus* in South Africa, and *C. sabaeus* in
  St. Kitts & Nevis), which can be used to replicate results from the
  [Turner *et al.* (2018)](https://doi.org/10.1002/ajpa.23459) paper on
  variation in savanna monkey body size and growth.

As a self-contained dataset representing localized population variation
among 4 populations of a single vervet species in Kenya, `turner97` is a
wonderful dataset for graphical simulations and data manipulations. The
much more geographically disparate and diverged savanna monkey taxa in
`turner18` with localized variation among component regional
populations, is also a wonderful dataset for graphical simulations and
data manipulations; with a much larger sample with fewer measurements on
more widely divergent taxa, it may serve more as more manageable and
illustrative dataset for some manipulations than the relatively compact
and measurement-rich `turner97`.

We consider both `turner97` and `turner18` to be potential alternatives
to commonly used illustrative datasets in ***R***, like [Palmer’s
penguins](https://allisonhorst.github.io/palmerpenguins/articles/intro.html)
(`palmerpenguins::penguins`) or Anderson’s *Iris* data
([`datasets::iris`](https://rdrr.io/r/datasets/iris.html)), and hope
folks will use them as such!

### `turner97`

Details

This dataset represents measurements made during the `TT Kenya 1978`
collection, which sampled 367 wild vervets (*Chlorocebus pygerythrus
hilgerti*) between June 1978 through July 1979 from 30 distinct troops
from four sites in Kenya: five troops in Samburu (`VKA`), eight troops
in Mosiro (`VKB`), nine troops in Naivasha (`VKC`), and eight troops in
Kimana (`VKD`). Collections were done by a team including Trudy R.
Turner (who served as `measurer`), Nicholas C. Dracopoli (for his
doctoral dissertation at University College London; he was `measurer`
for a few vervets), Frederick L. Brett, and Clifford C. Jolly.

You can read more about the dataset at
[`?turner97`](https://fuzzyatelin.github.io/vervets/reference/turner97.md),
and see all publications associated with these data at the [IVRC
Collections and Reference
List](https://fuzzyatelin.github.io/vervets/articles/references_ivrc.html)
under `TT Kenya 1978`.

Although Turner presented her morphology results as early as 1981 at the
annual meeting of the American Association of Physical (now Biological)
Anthropologists, the primary publication for these data published is
[Turner *et al*.
(1997)](https://doi.org/10.1002/(SICI)1096-8644(199705)103:1%3C19::AID-AJPA3%3E3.0.CO;2-8).

As an early representation of IVRC collections, the `turner97` dataset
includes only a subset of morphometrics collected by measuring tape:

``` r

glimpse(turner97)
```

    #> Rows: 361
    #> Columns: 24
    #> $ animal_id    <fct> VKA1001, VKA1002, VKA1003, VKA1004, VKA1005, VKA1006, VKA…
    #> $ sex          <fct> M, M, F, M, F, F, M, M, F, F, M, M, F, F, M, F, M, F, F, …
    #> $ dental_age   <fct> 2, 7, 7, 1, 7, 6, 7, 7, 7, 6, 2, 7, 7, 7, 3, 2, 1, 7, 1, …
    #> $ taxon        <fct> Chlorocebus pygerythrus hilgerti, Chlorocebus pygerythrus…
    #> $ collection   <fct> TT Kenya 1978, TT Kenya 1978, TT Kenya 1978, TT Kenya 197…
    #> $ group        <fct> VKA1, VKA1, VKA1, VKA1, VKA1, VKA1, VKA1, VKA1, VKA1, VKA…
    #> $ region       <fct> Samburu, Samburu, Samburu, Samburu, Samburu, Samburu, Sam…
    #> $ country      <fct> Kenya, Kenya, Kenya, Kenya, Kenya, Kenya, Kenya, Kenya, K…
    #> $ date         <date> 1978-06-01, 1978-06-01, 1978-06-01, 1978-06-01, 1978-06-…
    #> $ mass_kg      <dbl> 1.77, 4.57, 2.85, 0.79, 2.53, 2.47, 4.65, 3.50, 2.80, 2.2…
    #> $ body_length  <dbl> 33.0, 45.0, 38.0, 24.0, 37.3, 34.0, 41.0, 37.0, 37.0, 34.…
    #> $ body_breadth <dbl> 53.0, 63.0, 59.0, 36.5, 56.0, 57.0, 69.0, 62.0, 59.5, 57.…
    #> $ chest_girth  <dbl> NA, NA, NA, NA, NA, NA, NA, NA, NA, NA, NA, NA, NA, NA, N…
    #> $ hand         <dbl> 7.0, 9.0, 9.0, 5.5, 7.5, 7.5, 9.0, 8.5, 7.5, 7.5, 6.5, 8.…
    #> $ upper_arm    <dbl> 12.0, 12.5, 12.0, 8.0, 13.0, 12.0, 15.0, 11.5, 13.5, 12.5…
    #> $ lower_arm    <dbl> 10.5, 12.0, 12.0, 8.0, 13.0, 11.0, 15.0, 14.5, 12.5, 11.5…
    #> $ upper_leg    <dbl> 13.0, 17.0, 14.0, 11.0, 15.3, 15.0, 17.0, 16.0, 13.5, 14.…
    #> $ lower_leg    <dbl> 13.0, 16.0, 14.0, 10.0, 13.0, 13.0, 16.5, 14.5, 14.0, 14.…
    #> $ foot         <dbl> 11.0, 11.5, 11.0, 9.0, 11.2, 12.0, 14.0, 12.0, 11.8, 11.5…
    #> $ tail         <dbl> 52.0, 64.0, 46.0, 37.0, 54.5, 56.0, 71.0, 56.5, 48.5, 53.…
    #> $ measurer     <fct> NA, NA, NA, NA, NA, NA, NA, NA, NA, NA, NA, NA, NA, NA, N…
    #> $ long         <dbl> 37.1768, 37.1768, 37.1768, 37.1768, 37.1768, 37.1768, 37.…
    #> $ lat          <dbl> 1.2571, 1.2571, 1.2571, 1.2571, 1.2571, 1.2571, 1.2571, 1…
    #> $ elevation    <dbl> 1180.54, 1180.54, 1180.54, 1180.54, 1180.54, 1180.54, 118…

Additionally, although Turner *et al*. (1997) include 9 `dental_age`
categories, within **`vervets`** these have been translated by Trudy
Turner for comparability with the remainder of the IVRC dataset into the
contemporary schema that has only 7 `dental_age` categories (with some
*very* old-looking individuals marked age 8; this means that replication
figures may look slightly different from the original paper).

#### Highlights

The
[`vervets::turner97`](https://fuzzyatelin.github.io/vervets/reference/turner97.md)
data contains 310 complete cases, with 51 vervets having at least one
missing measurement.

``` r

visdat::vis_dat(turner97)
```

![](vervet_morphometrics_files/figure-html/turner97-visdat-1.png)

##### Exploring factors

You can count individuals by `sex` for each `region`:

``` r

turner97 %>%
  group_by(region,sex) %>%
  dplyr::summarize(n = n())
```

    #> # A tibble: 9 × 3
    #> # Groups:   region [4]
    #>   region   sex       n
    #>   <fct>    <fct> <int>
    #> 1 Kimana   F        35
    #> 2 Kimana   M        39
    #> 3 Mosiro   F        26
    #> 4 Mosiro   M        29
    #> 5 Mosiro   NA        1
    #> 6 Naivasha F        55
    #> 7 Naivasha M        55
    #> 8 Samburu  F        56
    #> 9 Samburu  M        65

``` r

ggplot(turner97, aes(x = sex, fill = region)) +
  geom_bar(alpha = 0.8) +
  scale_fill_manual(values = vervpalette, 
                    guide = FALSE) +
  theme_minimal() +
  facet_wrap(~region, ncol = 1) +
  coord_flip()
```

![](vervet_morphometrics_files/figure-html/turner97-factors-sex-1.png)

Or you can count individuals by both `dental_age` and `sex` for each
`region`, as Turner *et al*. do in their published data tables:

``` r

turner97 %>%
  group_by(region,sex,dental_age) %>%
  dplyr::summarize(n = n())
```

    #> # A tibble: 62 × 4
    #> # Groups:   region, sex [9]
    #>    region sex   dental_age     n
    #>    <fct>  <fct> <fct>      <int>
    #>  1 Kimana F     1              1
    #>  2 Kimana F     2              4
    #>  3 Kimana F     3              2
    #>  4 Kimana F     4              7
    #>  5 Kimana F     6              6
    #>  6 Kimana F     7             13
    #>  7 Kimana F     8              2
    #>  8 Kimana M     1              2
    #>  9 Kimana M     2              8
    #> 10 Kimana M     3              5
    #> # ℹ 52 more rows

``` r

ggplot(turner97, aes(x = dental_age, fill = sex)) +
  geom_bar(alpha = 0.8) +
  scale_fill_manual(values = c("seagreen4","dodgerblue"), 
                    guide = FALSE) +
  theme_minimal() +
  facet_wrap(~region, nrow = 4, ncol = 8) +
  coord_flip()
```

![](vervet_morphometrics_files/figure-html/turner97-factors-agesex-1.png)

##### Exploring scatterplots

The `turner97` dataset also has eleven continuous morphometric
variables, making several unique scatterplots possible.

``` r

turner97 %>%
  dplyr::select(mass_kg,body_length,body_breadth,chest_girth,hand,upper_arm,lower_arm,upper_leg,lower_leg,foot,tail) %>% 
  glimpse()
```

    #> Rows: 361
    #> Columns: 11
    #> $ mass_kg      <dbl> 1.77, 4.57, 2.85, 0.79, 2.53, 2.47, 4.65, 3.50, 2.80, 2.2…
    #> $ body_length  <dbl> 33.0, 45.0, 38.0, 24.0, 37.3, 34.0, 41.0, 37.0, 37.0, 34.…
    #> $ body_breadth <dbl> 53.0, 63.0, 59.0, 36.5, 56.0, 57.0, 69.0, 62.0, 59.5, 57.…
    #> $ chest_girth  <dbl> NA, NA, NA, NA, NA, NA, NA, NA, NA, NA, NA, NA, NA, NA, N…
    #> $ hand         <dbl> 7.0, 9.0, 9.0, 5.5, 7.5, 7.5, 9.0, 8.5, 7.5, 7.5, 6.5, 8.…
    #> $ upper_arm    <dbl> 12.0, 12.5, 12.0, 8.0, 13.0, 12.0, 15.0, 11.5, 13.5, 12.5…
    #> $ lower_arm    <dbl> 10.5, 12.0, 12.0, 8.0, 13.0, 11.0, 15.0, 14.5, 12.5, 11.5…
    #> $ upper_leg    <dbl> 13.0, 17.0, 14.0, 11.0, 15.3, 15.0, 17.0, 16.0, 13.5, 14.…
    #> $ lower_leg    <dbl> 13.0, 16.0, 14.0, 10.0, 13.0, 13.0, 16.5, 14.5, 14.0, 14.…
    #> $ foot         <dbl> 11.0, 11.5, 11.0, 9.0, 11.2, 12.0, 14.0, 12.0, 11.8, 11.5…
    #> $ tail         <dbl> 52.0, 64.0, 46.0, 37.0, 54.5, 56.0, 71.0, 56.5, 48.5, 53.…

For example, you could compare `mass_kg` to `body_length` in adult males
and adult females (in other words, body size dimorphism) across sites:

``` r

ggplot(data = turner97 %>% 
              dplyr::filter(dental_age == "7"),
       aes(x = mass_kg, y = body_length)) +
  geom_point(aes(color = sex, 
                 shape = region),
             size = 3,
             alpha = 0.7)  +
  scale_shape_manual(values = c(18,16,17,15)) +
  scale_color_manual(values = c("seagreen4","dodgerblue"))
```

![](vervet_morphometrics_files/figure-html/turner97-scatter1-1.png)

Or you could look at `foot` length relative to `body_length` in weanling
compared to subadult and adult males:

``` r

ggplot(data = turner97 %>% 
              dplyr::filter(dental_age == "2" | 
                            dental_age == "6" |
                            dental_age == "7" ) %>%
              dplyr::filter(sex == "M"),
       aes(x = foot, y = body_length)) +
  geom_point(aes(color = dental_age,
                 shape = region),
             size = 3,
             alpha = 0.7)  +
  scale_shape_manual(values = c(18,16,17,15)) +
  scale_color_manual(values = vervpalette)
```

![](vervet_morphometrics_files/figure-html/turner97-scatter2-1.png)

##### Exploring correlations

We can also explore correlations across traits, in this case looking at
variation in various body measures across `region` among adult males
using a pairwise plot matrix.

``` r

turner97 %>%
  dplyr::filter(dental_age == "7" & sex == "M") %>%
  dplyr::select(region,mass_kg,body_length,upper_leg,tail) %>% 
  GGally::ggpairs(aes(color = region)) +
  scale_colour_manual(values = vervpalette) +
  scale_fill_manual(values = vervpalette)
```

![](vervet_morphometrics_files/figure-html/turner97-corplots-1.png)

##### Exploring distributions

You can also explore any number of distributions. Here, we create a
jitter/boxplot of `mass_kg` among adult males by`region`:

``` r

ggplot(data = turner97 %>% dplyr::filter(dental_age == "7" & sex == "M"),
       aes(x = region, y = mass_kg)) +
  geom_boxplot(aes(color = region, 
                   fill = after_scale(lighten(color, .5))),
               outlier.color = NA) +
  geom_jitter(aes(color = region),
              width = 0.1, 
              alpha = 0.7,
              show.legend = FALSE) +
  scale_color_manual(values = vervpalette) +
  theme(legend.position="none")
```

![](vervet_morphometrics_files/figure-html/turner97-dist1-1.png)

And here we have a density plot of `body_length` by `region` among adult
females:

``` r

ggplot(data = turner97 %>% 
              dplyr::filter(dental_age == "7") %>%
              dplyr::filter(sex == "F"),
       aes(x = body_length)) +
  geom_density(aes(fill = region), alpha = 0.5, adjust = 1.5) +
  scale_fill_manual(values = vervpalette)
```

![](vervet_morphometrics_files/figure-html/turner97-dist2-1.png)

#### Replication exercises

Now let’s try replicating some elements of Turner *et al*. (1997).

The majority of the paper demonstrates subtle variation in growth
leading to some of the differing adult morphologies across`region` that
we can see in the correlation and distribution graphs in the preceding
section.

We’ll demonstrate recreating the growth figures using Figure 1, which
shows mean changes with `dental_age` in `mass_kg` (Fig.1.a) and
`body_length` (Fig.1.b). The code below can be applied to replicate all
figures for each measurement by simply replacing the `y` value with the
appropriate measure:

``` r

ggplot(data = turner97 %>%
              dplyr::select(region,sex,dental_age,mass_kg,body_length) %>%
              na.exclude() %>%
              dplyr::summarize(.by = c(region, sex, dental_age),
                               mass_kg = mean(mass_kg),
                               body_length = mean(body_length)),
       aes(x = as.numeric(dental_age), y = mass_kg)) +
  geom_point(data = . %>% dplyr::filter(sex == "M"),
             aes(color = sex, 
                 shape = region),
             size = 2) +
  geom_line(data = . %>% dplyr::filter(sex == "M"),
            aes(x = as.numeric(dental_age), 
                y = mass_kg,
                linetype = region,
                color = sex)) +
  geom_point(data = . %>% dplyr::filter(sex == "F"),
             aes(color = sex, 
                 shape = region),
             size = 2) +
  geom_line(data = . %>% dplyr::filter(sex == "F"),
            aes(x = as.numeric(dental_age), 
                y = mass_kg, 
                linetype = region, 
                color = sex)) +
  scale_color_manual(values = c("dodgerblue","seagreen4")) +
  scale_x_continuous(breaks=c(1,2,3,4,5,6,7,8)) +
  scale_y_continuous(breaks=c(0,0.5,1,1.5,2,2.5,3,3.5,4,4.5,5)) +
  scale_shape_manual(values = c(18,16,17,15)) +
  labs(x = "Dental Age",
       y = "Body Mass (kg)",
       title = "Replication of Turner et al. (1997) Fig.1.a")
```

![](vervet_morphometrics_files/figure-html/turner97-fig1a-1.png)

``` r

ggplot(data = turner97 %>%
              dplyr::select(region,sex,dental_age,mass_kg,body_length) %>%
              na.exclude() %>%
              dplyr::summarize(.by = c(region, sex, dental_age),
                               mass_kg = mean(mass_kg),
                               body_length = mean(body_length)),
       aes(x = as.numeric(dental_age), y = body_length)) +
  geom_point(data = . %>% dplyr::filter(sex == "M"),
             aes(color = sex, 
                 shape = region),
             size = 2) +
  geom_line(data = . %>% dplyr::filter(sex == "M"),
            aes(x = as.numeric(dental_age),
                y = body_length,
                linetype = region,
                color = sex)) +
  geom_point(data = . %>% dplyr::filter(sex == "F"),
             aes(color = sex, 
                 shape = region),
             size = 2) +
  geom_line(data = . %>% dplyr::filter(sex == "F"),
            aes(x = as.numeric(dental_age), 
                y = body_length,
                linetype = region,
                color = sex)) +
  scale_color_manual(values = c("dodgerblue","seagreen4")) +
  scale_x_continuous(breaks=c(1,2,3,4,5,6,7,8)) +
  scale_shape_manual(values = c(18,16,17,15)) +
  labs(x = "Dental Age",
       y = "Body Length (cm)",
       title = "Replication of Turner et al. (1997) Fig.1.b")
```

![](vervet_morphometrics_files/figure-html/turner97-fig1b-1.png)

Finally, we can replicate the ANOVAs that are central to Turner *et
al*.’s analysis. In this case, independent ANOVAs were done within each
age/sex class across region and groups within regions.

We’ll demonstrate here with adult female `upper_leg` length:

``` r

# Here's our reduced dataset:
anova.adultf<-
  turner97 |>
  dplyr::select(region,group,sex,dental_age,upper_leg) |>
  dplyr::filter(sex == "F" & dental_age == "7") |>
  na.omit() %>%
  droplevels()

anova.adultf |>
  dplyr::summarize(.by = region, n = n())
```

    #>     region  n
    #> 1  Samburu 30
    #> 2   Mosiro  9
    #> 3 Naivasha 27
    #> 4   Kimana 13

``` r

# We have differing sample sizes within region, so we should test for homogeneity of variance in our region variable before conducting a typical ANOVA; if it's significantly different, we should use a Welch's ANOVA:
car::leveneTest(upper_leg ~ region, data = anova.adultf)
```

    #> Levene's Test for Homogeneity of Variance (center = median)
    #>       Df F value Pr(>F)
    #> group  3   1.595 0.1977
    #>       75

``` r

# Looks ok! Let's run a nested Type II ANOVA (Turner et al. used a nested Type III ANOVA in glm, implemented in SAS; this is impossible here due to aliased coefficients):
aov.aful<-aov(upper_leg ~ region + region:group, data=anova.adultf)
summary(aov.aful)
```

    #>              Df Sum Sq Mean Sq F value   Pr(>F)    
    #> region        3  27.88   9.292  13.087 1.38e-06 ***
    #> region:group 19  34.81   1.832   2.581  0.00314 ** 
    #> Residuals    56  39.76   0.710                     
    #> ---
    #> Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1

``` r

# Now to try a post hoc comparison for region on this nested aovlist object (Turner et al. did a Bonferroni adjusted p-value, so we will too):
tuk<-TukeyC::TukeyC(aov.aful,
                    sig.level = 0.05,
                    which = 'region',
                    adjusted.pvalue = 'bonferroni')
summary(tuk)
```

    #> Groups of means at sig.level = 0.05 
    #>          Means G1 G2
    #> Naivasha 14.87  a   
    #> Mosiro   14.13  a  b
    #> Samburu  13.76     b
    #> Kimana   13.51     b
    #> 
    #> Matrix of the difference of means above diagonal and
    #> respective p-values of the Tukey test below diagonal values
    #>          Naivasha Mosiro Samburu Kimana
    #> Naivasha    0.000  0.744   1.113  1.360
    #> Mosiro      0.671  0.000   0.369  0.617
    #> Samburu     0.000  1.000   0.000  0.248
    #> Kimana      0.000  1.000   1.000  0.000

``` r

# And we can visualize it here:
ggplot(data = anova.adultf,
       aes(x = region, y = upper_leg)) +
  ggdist::stat_halfeye(aes(color = region,
                            fill = after_scale(lighten(color, .5))),
                            adjust = 0.75,
                            width = 0.6,
                            .width = 0,
                            justification = -.3, 
                            point_colour = NA) +
  geom_boxplot(width = 0.3,
               aes(color = region, 
                   fill = after_scale(lighten(color, .5))),
               outlier.color = NA) +
  geom_point(size = 2, 
             alpha = .3,
             aes(color = region),
             position = position_jitter(seed = 1, width = .2)) +
  stat_summary(geom = "text",
               fun = "median",
               aes(label = round(after_stat(y), 1),
                   color = stage(region, after_scale = darken(color, .1, space = "HLS"))),
               family = "Helvetica",
               fontface = "bold",
               size = 4.5,
               vjust = -1.5) +
  stat_summary(geom = "text",
               fun.data = add_sample,
               aes(label = paste("n =", after_stat(label)),
                   color = stage(region, after_scale = darken(color, .1, space = "HLS"))),
               family = "Helvetica",
               size = 4,
               hjust = 0,
               vjust = 0) +
  scale_color_manual(values = vervpalette, guide = "none") +
  scale_fill_manual(values = vervpalette, guide = "none") +
  scale_y_continuous(breaks=c(12,13,14,15,16,17,18)) +
  labs(title = "Regional and group variation in upper leg length\namong adult female vervets in Kenya",
       subtitle = "Type II ANOVA:
       \nGroup: F(19, 56) = 2.58, p = 0.003
       \nRegion: F(3, 56) = 13.09, p < 0.0001",
       x = NULL, y = "Upper Leg (cm)") +
  theme(axis.text.y = element_text(color = darken(vervpalette, .1, space = "HLS"), size = 12, face = "bold")) +
  coord_flip(xlim = c(1.2, NA), clip = "off") +
  theme(plot.margin = margin(15, 20, 10, 15))
```

![](vervet_morphometrics_files/figure-html/turner97-anova-1.png)

So, as in Turner *et al* (1997), we do find significant differences
between `upper_leg` among `region` and `group` within `region` for adult
female vervets, and this is largely driven by the adult females in
Naivasha having significantly longer `upper_leg` measures than those in
all other sites sampled in Kenya. Turner *et al*. attribute the
largeness of adult females in Naivasha to the greater availability of
human foods due to intense cultivation relative to the other sites; it
is also at the highest elevation and wettest among the four sites.

Ultimately, you can use
[`purrr::map`](https://purrr.tidyverse.org/reference/map.html) or
`lapply` or a `for` loop to conduct all the ANOVAs across age/sex class
quickly and efficiently.

\

### `turner18`

Details

This dataset represents measurements made during all collections through
2011, and includes 1824 wild vervets from four taxa: *Chlorocebus
aethiops* in Ethiopia, *Chlorocebus pygerythrus hilgerti* in Kenya,
*Chlorocebus pygerythrus pygerythrus* in South Africa, and *Chlorocebus
sabaeus* in St. Kitts & Nevis, as published in [Turner *et al*.
(2018)](https://doi.org/10.1002/ajpa.23459).

You can read more about the dataset at
[`?turner18`](https://fuzzyatelin.github.io/vervets/reference/turner18.md),
and see more details about associated collections and all publications
associated with these data at the [IVRC Collections and Reference
List](https://fuzzyatelin.github.io/vervets/articles/references_ivrc.html)
under `TT Ethiopia 1973`, `TT Kenya 1978`, the `UCLA South Africa`
collections, and the `UCLA St. Kitts & Nevis` collections.

This dataset, although much larger in sample size, is also much reduced
in terms of measurements used compared to `turner97`. `turner18`
includes a subset of six morphometrics collected by measuring tape:

``` r

glimpse(turner18)
```

    #> Rows: 1,824
    #> Columns: 28
    #> $ animal_id     <fct> TT_B003, TT_B004, TT_B005, TT_B006, TT_B007, TT_B008, TT…
    #> $ sex           <fct> M, M, F, M, M, M, F, M, F, NA, M, F, NA, F, M, M, M, F, …
    #> $ dental_age    <fct> 8, 6, 8, 5, 6, NA, 7, 6, 8, NA, 7, 7, 2, 6, 2, 8, 7, 2, …
    #> $ age_chron_est <fct> 50, 40, 50, 36, 40, NA, 50, 40, 50, NA, 50, 50, 13, 40, …
    #> $ taxon         <fct> Chlorocebus pygerythrus pygerythrus, Chlorocebus pygeryt…
    #> $ collection    <fct> TT South Africa, TT South Africa, TT South Africa, TT So…
    #> $ group         <fct> "Swadini-office", "Swadini-office", "Swadini-office", "S…
    #> $ region        <fct> Mpumalanga, Mpumalanga, Mpumalanga, Mpumalanga, Mpumalan…
    #> $ country       <fct> South Africa, South Africa, South Africa, South Africa, …
    #> $ date          <date> 2003-01-15, 2003-01-15, 2003-01-15, 2003-01-15, 2003-01…
    #> $ mass_kg       <dbl> 5.00, 4.00, 4.50, 3.00, 4.20, 0.50, 4.15, 4.20, 3.90, 0.…
    #> $ body_length   <dbl> 45.5, 41.5, 42.5, 37.0, 43.5, NA, 42.5, 41.5, 38.0, NA, …
    #> $ upper_arm     <dbl> 16.5, 16.5, 17.5, 13.0, 15.0, NA, 15.0, 14.0, 15.5, NA, …
    #> $ lower_arm     <dbl> 12.0, 13.5, 12.0, 13.0, 13.5, NA, 13.0, 13.5, 14.5, NA, …
    #> $ upper_leg     <dbl> 17.0, 18.5, 17.5, 16.0, 19.0, NA, 17.5, 18.0, 18.0, NA, …
    #> $ lower_leg     <dbl> 17.0, 18.5, 18.0, 16.0, 19.0, NA, 18.0, 18.0, 18.2, NA, …
    #> $ foot          <dbl> 13.5, 13.5, 13.0, 12.5, 15.5, NA, 13.5, 15.0, 13.0, NA, …
    #> $ measurer      <fct> TT, TT, TT, TT, TT, TT, TT, TT, TT, TT, TT, TT, TT, TT, …
    #> $ long          <dbl> 30.8100, 30.8100, 30.8100, 30.8100, 30.8100, 30.8100, 30…
    #> $ lat           <dbl> -24.5170, -24.5170, -24.5170, -24.5170, -24.5170, -24.51…
    #> $ agri          <fct> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,…
    #> $ humfood       <fct> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1,…
    #> $ rubbish       <fct> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1,…
    #> $ provision     <fct> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,…
    #> $ humact        <fct> Low, Low, Low, Low, Low, Low, Low, Low, Low, Low, Low, L…
    #> $ hi_index      <fct> 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 8, 8, 8, 8,…
    #> $ hi_group      <fct> Low, Low, Low, Low, Low, Low, Low, Low, Low, Low, Low, L…
    #> $ elevation     <dbl> 606.03, 606.03, 606.03, 606.03, 606.03, 606.03, 606.03, …

#### Highlights

The
[`vervets::turner18`](https://fuzzyatelin.github.io/vervets/reference/turner18.md)
measurement dataset contains 1271 complete cases, with 553 vervets
having at least one missing measurement (not including the human impact
variables, which may not be needed for most morphometric analyses of
these data):

``` r

visdat::vis_dat(turner18)
```

![](vervet_morphometrics_files/figure-html/turner18-visdat-1.png)

##### Exploring factors

You can count individuals by `sex` for each `taxon`:

``` r

turner18 %>%
  group_by(taxon,sex) %>%
  dplyr::summarize(n = n())
```

    #> # A tibble: 11 × 3
    #> # Groups:   taxon [4]
    #>    taxon                               sex       n
    #>    <fct>                               <fct> <int>
    #>  1 Chlorocebus aethiops                F        71
    #>  2 Chlorocebus aethiops                M        70
    #>  3 Chlorocebus pygerythrus hilgerti    F       172
    #>  4 Chlorocebus pygerythrus hilgerti    M       188
    #>  5 Chlorocebus pygerythrus hilgerti    NA        1
    #>  6 Chlorocebus pygerythrus pygerythrus F       401
    #>  7 Chlorocebus pygerythrus pygerythrus M       373
    #>  8 Chlorocebus pygerythrus pygerythrus NA        5
    #>  9 Chlorocebus sabaeus                 F       250
    #> 10 Chlorocebus sabaeus                 M       289
    #> 11 Chlorocebus sabaeus                 NA        4

``` r

ggplot(turner18, aes(x = sex, fill = taxon)) +
  geom_bar(alpha = 0.8) +
  scale_fill_manual(values = vervpalette, 
                    guide = FALSE) +
  theme_minimal() +
  facet_wrap(~taxon, ncol = 1) +
  coord_flip()
```

![](vervet_morphometrics_files/figure-html/turner18-factors-sex-1.png)

Or you can count individuals by both `dental_age` and `sex` for each
`taxon`, as Turner *et al*. do in their published data tables:

``` r

# let's rename our taxa to make visualizations easier:
turner18$taxon<-fct_recode(turner18$taxon, aethiops = "Chlorocebus aethiops", hilgerti = "Chlorocebus pygerythrus hilgerti", pygerythrus = "Chlorocebus pygerythrus pygerythrus", sabaeus = "Chlorocebus sabaeus")

# let's also subsume dental_age 8 (which is very aged adults with extremely worn teeth) into 7:
turner18$dental_age<-fct_recode(turner18$dental_age,"7" = "8")

turner18 %>%
  group_by(taxon,sex,dental_age) %>%
  dplyr::summarize(n = n())
```

    #> # A tibble: 66 × 4
    #> # Groups:   taxon, sex [11]
    #>    taxon    sex   dental_age     n
    #>    <fct>    <fct> <fct>      <int>
    #>  1 aethiops F     1              2
    #>  2 aethiops F     2             12
    #>  3 aethiops F     3              4
    #>  4 aethiops F     4              5
    #>  5 aethiops F     6              7
    #>  6 aethiops F     7             41
    #>  7 aethiops M     1              9
    #>  8 aethiops M     2             16
    #>  9 aethiops M     3              4
    #> 10 aethiops M     4              3
    #> # ℹ 56 more rows

``` r

ggplot(turner18, aes(x = dental_age, fill = sex)) +
  geom_bar(alpha = 0.8) +
  scale_fill_manual(values = c("seagreen4","dodgerblue"), 
                    guide = FALSE) +
  theme_minimal() +
  facet_wrap(~taxon, nrow = 4, ncol = 8) +
  coord_flip()
```

![](vervet_morphometrics_files/figure-html/turner18-factors-agesex-1.png)

##### Exploring scatterplots

The `turner18` dataset also has eleven continuous morphometric
variables, making several unique scatterplots possible.

``` r

turner18 %>%
  dplyr::select(mass_kg,body_length,upper_arm,lower_arm,upper_leg,lower_leg,foot) %>% 
  glimpse()
```

    #> Rows: 1,824
    #> Columns: 7
    #> $ mass_kg     <dbl> 5.00, 4.00, 4.50, 3.00, 4.20, 0.50, 4.15, 4.20, 3.90, 0.50…
    #> $ body_length <dbl> 45.5, 41.5, 42.5, 37.0, 43.5, NA, 42.5, 41.5, 38.0, NA, 43…
    #> $ upper_arm   <dbl> 16.5, 16.5, 17.5, 13.0, 15.0, NA, 15.0, 14.0, 15.5, NA, 17…
    #> $ lower_arm   <dbl> 12.0, 13.5, 12.0, 13.0, 13.5, NA, 13.0, 13.5, 14.5, NA, 16…
    #> $ upper_leg   <dbl> 17.0, 18.5, 17.5, 16.0, 19.0, NA, 17.5, 18.0, 18.0, NA, 20…
    #> $ lower_leg   <dbl> 17.0, 18.5, 18.0, 16.0, 19.0, NA, 18.0, 18.0, 18.2, NA, 20…
    #> $ foot        <dbl> 13.5, 13.5, 13.0, 12.5, 15.5, NA, 13.5, 15.0, 13.0, NA, 15…

For example, you could compare `mass_kg` to `body_length` in adult males
and adult females (in other words, body size dimorphism) across taxa:

``` r

ggplot(data = turner18 %>% 
              dplyr::filter(dental_age == "7"),
       aes(x = mass_kg, y = body_length)) +
  geom_point(aes(color = sex, 
                 shape = taxon),
             size = 3,
             alpha = 0.7)  +
  scale_shape_manual(values = c(18,16,17,15)) +
  scale_color_manual(values = c("seagreen4","dodgerblue")) +
  facet_wrap(~taxon)
```

![](vervet_morphometrics_files/figure-html/turner18-scatter1-1.png)

Or you could look at `foot` length relative to `body_length` in weanling
compared to subadult and adult males comparatively across taxa (although
*C. aethiops* is less well-represented for limb measurements):

``` r

ggplot(data = turner18 %>% 
              dplyr::filter(dental_age == "2" | 
                            dental_age == "6" |
                            dental_age == "7" ) %>%
              dplyr::filter(sex == "M"),
       aes(x = foot, y = body_length)) +
  geom_point(aes(color = dental_age,
                 shape = taxon),
             size = 3,
             alpha = 0.7)  +
  scale_shape_manual(values = c(18,16,17,15)) +
  scale_color_manual(values = vervpalette) +
  facet_wrap(~taxon)
```

![](vervet_morphometrics_files/figure-html/turner18-scatter2-1.png)

##### Exploring correlations

We can also explore correlations across traits, in this case looking at
variation in various body measures across `region` among adult males
using a pairwise plot matrix.

``` r

turner18 %>%
  dplyr::filter(dental_age == "7" & sex == "M") %>%
  dplyr::select(taxon,mass_kg,body_length,upper_leg,foot) %>% 
  GGally::ggpairs(aes(color = taxon)) +
  scale_colour_manual(values = vervpalette) +
  scale_fill_manual(values = vervpalette)
```

![](vervet_morphometrics_files/figure-html/turner18-corplots-1.png)

##### Exploring distributions

You can also explore any number of distributions. Here, we create a
jitter/boxplot of `mass_kg` among adults by `sex` and `taxon` to
illustrate differences in adult sexual dimorpism among taxa:

``` r

ggplot(data = turner18 %>% dplyr::filter(dental_age == "7"),
       aes(x = sex, y = mass_kg)) +
  geom_boxplot(aes(color = sex,
                   fill = after_scale(lighten(color, .5))),
               outlier.color = NA) +
  geom_jitter(aes(color = sex),
              width = 0.2, 
              alpha = 0.7,
              show.legend = FALSE) +
  scale_color_manual(values = c("seagreen4","dodgerblue")) +
  facet_grid(~taxon) +
  theme(legend.position="none")
```

![](vervet_morphometrics_files/figure-html/turner18-dist1-1.png)

And here we have a density plot of `mass_kg` by `region` across taxa
among adult males:

``` r

ggplot(data = turner18 %>% 
              dplyr::filter(dental_age == "7") %>%
              dplyr::filter(sex == "M"),
       aes(x = body_length)) +
  geom_density(aes(fill = region), alpha = 0.5, adjust = 1.6) +
  scale_fill_manual(values = topo.colors(15)) +
  facet_wrap(~taxon)
```

![](vervet_morphometrics_files/figure-html/turner18-dist2-1.png)

#### Replication exercises

Now let’s try replicating some elements of Turner *et al*. (2018).

The majority of the paper runs rather complicated models to demonstrate
the impacts of ecogeographic variables on growth and differing adult
morphologies across both `region` and `taxa` that we can get a small
hint of in the correlation and distribution graphs in the preceding
section.

We’ll demonstrate recreating the one of the growth figures using Figure
2, which shows loess curves indicating changes with `dental_age` in
`mass_kg` among females (Fig.2a) and males (Fig.2b). The code below can
be applied to replicate all such figures for each measurement by simply
replacing the `y` value with the appropriate measure:

``` r

ggplot(data = turner18 %>%
              dplyr::select(sex,age_chron_est,mass_kg,country) %>%
              na.omit(),
       aes(x = as.numeric(as.character(age_chron_est)), y = mass_kg,
           colour = country, fill = country)) +
  geom_point(alpha = 0.3) + 
  geom_smooth(se = TRUE,
              method = "loess",
              level = 0.95) +
  scale_colour_manual(name = "Taxon",
                      values = vervpalette,
                      breaks = c("Ethiopia", "Kenya", "South Africa", "St. Kitts & Nevis"),
                      labels = c("aethiops", "hilgerti", "pygerythrus","sabaeus")) +
  labs(title="Replication of Turner et al. (2018) Fig.2",
       x = "Dental Age",
       y = "Estimated Age (months)") +
  scale_x_continuous(breaks=c(10,20,30,40,50)) +
  scale_fill_manual(name = "Taxon",
                    values = vervpalette,
                    breaks=c("Ethiopia", "Kenya", "South Africa", "St. Kitts & Nevis"),
                    labels=c("aethiops", "hilgerti", "pygerythrus","sabaeus")) +
  theme(legend.position = c(.15,.75),
        legend.text = element_text(size = 10),
        legend.background = element_rect(fill="transparent")) +
  facet_wrap(~sex)
```

![](vervet_morphometrics_files/figure-html/turner18-fig2-1.png)

Finally, we can replicate the ANOVAs that are central to Turner *et
al*.’s analysis.

Let’s demonstrate here by replicating their analysis of Bergmann’s Rule,
which argues that animals generally become larger (more massive) as you
get further from the equator:

``` r

# Here's our reduced dataset for adult males

bergmann.verv.m<-
  turner18 |>
  dplyr::select(animal_id,sex,dental_age,taxon,mass_kg,lat,hi_group) |>
  mutate(lat=abs(lat)) |>
  filter(dental_age=='7' & sex=='M') |>
  na.omit()

# Here's our (non-mixed) model, as implemented in Turner et al. 2018

bergmann.verv.m.model<-lm(mass_kg~lat*hi_group,data=bergmann.verv.m)
summary(bergmann.verv.m.model)
```

    #> 
    #> Call:
    #> lm(formula = mass_kg ~ lat * hi_group, data = bergmann.verv.m)
    #> 
    #> Residuals:
    #>      Min       1Q   Median       3Q      Max 
    #> -2.39396 -0.51271  0.02097  0.48721  2.17472 
    #> 
    #> Coefficients: (1 not defined because of singularities)
    #>                       Estimate Std. Error t value Pr(>|t|)    
    #> (Intercept)           4.555031   0.200019  22.773  < 2e-16 ***
    #> lat                   0.047095   0.007581   6.212 1.85e-09 ***
    #> hi_groupHigh          0.810392   0.270614   2.995  0.00299 ** 
    #> hi_groupLow          -0.741838   0.233033  -3.183  0.00162 ** 
    #> hi_groupModerate     -0.115330   0.173493  -0.665  0.50674    
    #> lat:hi_groupHigh     -0.031548   0.012294  -2.566  0.01079 *  
    #> lat:hi_groupLow       0.006591   0.010753   0.613  0.54041    
    #> lat:hi_groupModerate        NA         NA      NA       NA    
    #> ---
    #> Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
    #> 
    #> Residual standard error: 0.738 on 285 degrees of freedom
    #> Multiple R-squared:  0.4425, Adjusted R-squared:  0.4308 
    #> F-statistic: 37.71 on 6 and 285 DF,  p-value: < 2.2e-16

``` r

# Here's a visualization of the model estimates, for easier interpretation

modelsummary::modelplot(bergmann.verv.m.model,
                        coef_omit = 'Interc',
                        background =  list(
                        geom_vline(xintercept = 0, color = 'grey'))) +
  aes(color = ifelse(p.value < 0.05, "Significant", "Not significant")) +
  scale_color_manual(values = c("grey90", "dodgerblue2")) +
  labs(x = "Estimates for Body Mass (kg)",
       y = "Covariates",
       title = "Linear regression model of\nBody Mass (kg) in Adult Male Vervets") +
  theme(legend.position="none")
```

![](vervet_morphometrics_files/figure-html/turner18-anova-1.png)

``` r

# Here's our reduced dataset for adult females

bergmann.verv.f<-
  turner18 |>
  dplyr::select(animal_id,sex,dental_age,taxon,mass_kg,lat,hi_group) %>%
  mutate(lat=abs(lat)) %>%
  filter(dental_age=='7' & sex=='F') %>%
  na.omit()

# Here's our (non-mixed) model, as implemented in Turner et al. 2018

bergmann.verv.f.model<-lm(mass_kg~lat*hi_group,data=bergmann.verv.f)
summary(bergmann.verv.f.model)
```

    #> 
    #> Call:
    #> lm(formula = mass_kg ~ lat * hi_group, data = bergmann.verv.f)
    #> 
    #> Residuals:
    #>     Min      1Q  Median      3Q     Max 
    #> -2.0638 -0.3218 -0.0394  0.2962  3.5520 
    #> 
    #> Coefficients: (1 not defined because of singularities)
    #>                       Estimate Std. Error t value Pr(>|t|)    
    #> (Intercept)           2.617934   0.156101  16.771  < 2e-16 ***
    #> lat                   0.031114   0.006307   4.933 1.24e-06 ***
    #> hi_groupHigh          0.727180   0.187335   3.882 0.000123 ***
    #> hi_groupLow          -0.128758   0.175281  -0.735 0.463072    
    #> hi_groupModerate      0.596845   0.132183   4.515 8.57e-06 ***
    #> lat:hi_groupHigh      0.002799   0.008351   0.335 0.737657    
    #> lat:hi_groupLow       0.012630   0.008005   1.578 0.115477    
    #> lat:hi_groupModerate        NA         NA      NA       NA    
    #> ---
    #> Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
    #> 
    #> Residual standard error: 0.6095 on 361 degrees of freedom
    #> Multiple R-squared:  0.4821, Adjusted R-squared:  0.4735 
    #> F-statistic: 56.01 on 6 and 361 DF,  p-value: < 2.2e-16

``` r

# Here's a visualization of the model estimates, for easier interpretation

modelsummary::modelplot(bergmann.verv.f.model,
                        coef_omit = 'Interc',
                        background =  list(
                        geom_vline(xintercept = 0, color = 'grey'))) +
  aes(color = ifelse(p.value < 0.05, "Significant", "Not significant")) +
  scale_color_manual(values = c("grey90", "seagreen4")) +
  labs(x = "Estimates for Body Mass (kg)",
       y = "Covariates",
       title = "Linear regression model of\nBody Mass (kg) in Adult Female Vervets") +
  theme(legend.position="none")
```

![](vervet_morphometrics_files/figure-html/turner18-anova-2.png)

``` r

# And a final (rough) visualization of the models over the data:
turner18 |>
dplyr::select(animal_id,sex,dental_age,taxon,mass_kg,lat,hi_group) |>
mutate(lat=abs(lat)) |>
filter(dental_age=='7') |>
ggplot(aes(x = lat, y = mass_kg)) +
  geom_point(size = 2, 
             alpha = .3,
             aes(color = taxon,
                 shape = sex)) +
  scale_color_manual(values = vervpalette) +
  scale_shape_manual(values = c(15,16)) +
  ggnewscale::new_scale_color() +
  geom_smooth(aes(group = sex,
                  color = sex,
                  fill = sex),
              se = TRUE,
              method = "lm",
              level = 0.95) +
  scale_fill_manual(values = c("seagreen4","dodgerblue2")) +
  scale_color_manual(values = c("seagreen4","dodgerblue2")) +
  labs(title = "Latitudinal variation in body mass among adult vervets",
       y = "Body Mass (kg)",
       x = "Latitude (dd)")
```

![](vervet_morphometrics_files/figure-html/turner18-anova-3.png)

So, as in Turner *et al* (2018), we see a small but significant increase
in `mass-kg` with `lat` for both adult male and female savanna monkeys,
consistent with Bergmann’s Rule (but realistically not a huge effect for
body mass); there is a much clearer and larger increase in size related
to human impacts, with both males and females showing ~0.75 kg increase
in body mass for vervets living in areas with high human impacts (among
females, there’s a similar increase with just moderate human impacts;
while males appear to lose a proportionate amount of body mass in areas
where human impacts are low).

As with the `turner97` example, you can use
[`purrr::map`](https://purrr.tidyverse.org/reference/map.html) or
`lapply` or a `for` loop to conduct all the trait-based ANOVAs quickly
and efficiently.

\
