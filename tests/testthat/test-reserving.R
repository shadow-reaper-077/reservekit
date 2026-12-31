tri <- taylor_ashe()

test_that("chain ladder matches the published Taylor-Ashe results", {
  fit <- chain_ladder(tri)
  expect_equal(unname(round(fit$factors[1:3], 4)), c(3.4906, 1.7473, 1.4574))
  expect_equal(round(fit$total_reserve), 18680856)
  expect_equal(fit$table$reserve[1], 0)
})

test_that("Mack standard errors match Mack (1993)", {
  fit <- mack(tri)
  published <- c(0, 75535, 121699, 133549, 261406, 411010, 558317, 875328,
                 971258, 1363155)
  expect_equal(round(fit$table$se), published, tolerance = 1e-5)
  expect_equal(round(fit$total_se), 2447095)
})

test_that("Bornhuetter-Ferguson equals chain ladder when priors agree", {
  cl <- chain_ladder(tri, tail = 1.05)
  bf <- bornhuetter_ferguson(tri, premium = cl$table$ultimate, elr = 1,
                             tail = 1.05)
  expect_equal(bf$table$ultimate, cl$table$ultimate)
})

test_that("a tail factor scales chain ladder ultimates", {
  expect_equal(chain_ladder(tri, tail = 1.1)$table$ultimate,
               chain_ladder(tri)$table$ultimate * 1.1)
})

test_that("triangle conversion round-trips", {
  expect_equal(incr_to_cum(cum_to_incr(tri)), tri)
})

test_that("more origin periods than development periods works", {
  wide <- matrix(c(100, 110, 120, 130, 140,
                   150, 168, 180, 195, NA,
                   175, 192, 210, NA, NA,
                   180, 200, NA, NA, NA), nrow = 5)
  wide <- wide[, 1:4]
  expect_error(chain_ladder(wide), NA)
  expect_error(mack(wide), NA)
})

test_that("bad input is rejected", {
  expect_error(chain_ladder(as.data.frame(tri)), "numeric matrix")
  holed <- tri
  holed[2, 2] <- NA
  expect_error(chain_ladder(holed), "Row 2")
  negative <- tri
  negative[1, 1] <- -1
  expect_error(chain_ladder(negative), "positive")
  expect_error(chain_ladder(tri, tail = 0), "tail")
  expect_error(bornhuetter_ferguson(tri, premium = 1:3, elr = 0.7), "premium")
  expect_error(bornhuetter_ferguson(tri, rep(1, 10), elr = -1), "elr")
  expect_error(mack(tri[8:10, 1:3]), "at least 4")
})

test_that("print, summary and plot work", {
  fit <- mack(tri)
  expect_output(print(fit), "18,680,856")
  expect_s3_class(summary(fit), "data.frame")
  pdf(NULL)
  on.exit(dev.off())
  expect_error(plot(fit), NA)
})
