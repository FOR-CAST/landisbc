# Read the TIPSY per-series metadata

Read the TIPSY per-series metadata

## Usage

``` r
read_tipsy_series(path)
```

## Arguments

- path:

  Character. Path to `tipsy_series.csv`.

## Value

A tibble, one row per series. Stops when a row has a different number of
fields from the header.
