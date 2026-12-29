# Vervet hair cortisol data from Fourie *et al*. 2015

A dataset with hair cortisol data derived from from hair collected from
74 wild vervet monkeys (*Chlorocebus pygerythrus pygerythrus*) from 17
sites in South Africa as part of IVRC collections, as analyzed in Fourie
*et al*. 2015.

## Usage

``` r
fourie15haircort
```

## Format

A data frame with 73 rows and 6 variables:

- animal_id:

  These are unique IDs given to each sampled savanna monkey. Monkeys
  sampled in South Africa prior to 2009 were given a prefix ("TT", for
  Trudy Turner). In those samples, population/group membership is
  delineated by the letter(s), with unique numbers for each individual
  within a given population/group.

- group:

  Name of the sampling site or group sampled - in this case these are
  the same.

- hi_score:

  'Human Impact Index', measured as added total of items 'agri',
  'humfood', 'rubbish', 'provision', and 'humact'.

- hi_group:

  Binned values of item 'hi_index' into categories Low, Moderate, and
  High.

- sex:

  Sex as estimated by genital inspection and/or presence of secondary
  sexual characteristics.

- hair_cort:

  Hair cortisol content (measured in ng/mg) from hair follicles as
  measured by ELISA. Methods available in Fourie *et al*. 2015.

## Source

[doi:10.1007/s10329-015-0486-y](https://doi.org/10.1007/s10329-015-0486-y)

## Details

Instructions for using these data to replicate aspects of the Loudon
analysis are available in the vignette.

## References

Fourie NH, Turner TR, Brown JL, Pampush JD, Lorenz JG, and Bernstein RM.
2015. Variation in vervet (*Chlorocebus aethiops*) hair cortisol
concentrations reflect ecological disturbance by humans. *Primates* 56:
365-373.
[doi:10.1007/s10329-015-0486-y](https://doi.org/10.1007/s10329-015-0486-y)
