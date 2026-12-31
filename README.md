# reservekit

A small R package for non-life claims reserving, with no dependencies beyond base R.

- Chain ladder, with an optional tail factor
- Bornhuetter-Ferguson
- Mack (1993) standard errors, by origin period and in total

## Install

```r
# install.packages("remotes")
remotes::install_github("shadow-reaper-077/reservekit")
```

## Use

```r
library(reservekit)

tri <- taylor_ashe()   # cumulative triangle, NA for future cells
chain_ladder(tri)
bornhuetter_ferguson(tri, premium = rep(8e6, 10), elr = 0.7)

fit <- mack(tri)
fit
plot(fit)
```

The premium and loss ratio above are made-up illustration values.

## Validation

The tests reproduce the published Taylor-Ashe results: a total chain ladder
reserve of 18,680,856 and a Mack total standard error of 2,447,095.

## Limits

- Annual or other equal-length periods, with a regular run-off shape
- Positive cumulative claims only
- `mack()` applies no tail factor
- For production work, see the mature
  [ChainLadder](https://CRAN.R-project.org/package=ChainLadder) package

## References

- Mack, T. (1993). Distribution-free calculation of the standard error of chain
  ladder reserve estimates. *ASTIN Bulletin*, 23(2), 213-225.
- Taylor, G. C. and Ashe, F. R. (1983). Second moments of estimates of
  outstanding claims. *Journal of Econometrics*, 23(1), 37-61.

## Licence

MIT
