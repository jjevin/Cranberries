

<!-- README.md is generated from README.qmd. Please edit that file -->

# Cranberries

<!-- badges: start -->

[![Lifecycle:
experimental](https://img.shields.io/badge/lifecycle-experimental-orange.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)
<!-- [![CRAN status](https://www.r-pkg.org/badges/version/Cranberries)](https://CRAN.R-project.org/package=Cranberries) -->
<!-- badges: end -->

The goal of Cranberries is to provide access to preprocessed USDA NASS
cranberry metrics as R data files.

## Installation

You can install the development version of Cranberries like so:

``` r
# install using pak
pak::pak("jjevin/Cranberries")
# or with devtools
devtools::install_github("jjevin/Cranberries")
```

## Example

Loading the Cranberries library gets you access to data frames
concerning state-level cranberry production and sales.

``` r
library(Cranberries)
head(cranberry_sales)
#>   year         state state.ANSI   value   cv
#> 1 2025 MASSACHUSETTS         25      NA   NA
#> 2 2025        OREGON         41      NA   NA
#> 3 2025     WISCONSIN         55 4563000 79.2
#> 4 2021         MAINE         23   34029 94.9
#> 5 2021 MASSACHUSETTS         25 1221504 59.0
#> 6 2021        OREGON         41  301897 57.1
```
