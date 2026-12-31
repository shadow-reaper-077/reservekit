# Internal: latest observed value and its column, per origin period.
latest_diagonal <- function(tri) {
  k <- rowSums(!is.na(tri))
  list(k = k, value = tri[cbind(seq_len(nrow(tri)), k)])
}

origin_labels <- function(tri) {
  if (is.null(rownames(tri))) as.character(seq_len(nrow(tri))) else rownames(tri)
}

new_fit <- function(method, tri, latest, ultimate, f, extra = list()) {
  table <- data.frame(origin = origin_labels(tri), latest = latest,
                      ultimate = ultimate, reserve = ultimate - latest,
                      row.names = NULL)
  structure(c(list(method = method, table = table, factors = f,
                   total_reserve = sum(table$reserve)), extra),
            class = "reserve_fit")
}

# Internal: factor taking column j to ultimate, for j = 1..ncol.
to_ultimate <- function(f, tail) {
  unname(rev(cumprod(rev(c(f, tail)))))
}

check_tail <- function(tail) {
  if (!is.numeric(tail) || length(tail) != 1 || !is.finite(tail) || tail <= 0) {
    stop("`tail` must be a single positive number.", call. = FALSE)
  }
}

chain_ladder <- function(tri, tail = 1) {
  check_tail(tail)
  f <- dev_factors(tri)
  d <- latest_diagonal(tri)
  ultimate <- d$value * to_ultimate(f, tail)[d$k]
  new_fit("Chain ladder", tri, d$value, ultimate, f)
}

bornhuetter_ferguson <- function(tri, premium, elr, tail = 1) {
  check_tail(tail)
  f <- dev_factors(tri)
  n <- nrow(tri)
  if (!is.numeric(premium) || length(premium) != n ||
      any(!is.finite(premium)) || any(premium <= 0)) {
    stop("`premium` must hold one positive number per origin period.",
         call. = FALSE)
  }
  if (!is.numeric(elr) || !(length(elr) %in% c(1, n)) ||
      any(!is.finite(elr)) || any(elr <= 0)) {
    stop("`elr` must be one positive number, or one per origin period.",
         call. = FALSE)
  }
  d <- latest_diagonal(tri)
  unreported <- 1 - 1 / to_ultimate(f, tail)[d$k]
  ultimate <- d$value + unname(premium) * unname(elr) * unreported
  new_fit("Bornhuetter-Ferguson", tri, d$value, ultimate, f)
}

mack <- function(tri) {
  fit <- chain_ladder(tri)
  f <- unname(fit$factors)
  n <- nrow(tri)
  m <- ncol(tri)
  if (m < 4) {
    stop("`mack()` needs at least 4 development periods.", call. = FALSE)
  }

  sigma2 <- rep(NA_real_, m - 1)
  for (j in seq_len(m - 1)) {
    rows <- !is.na(tri[, j + 1])
    if (sum(rows) > 1) {
      ratio <- tri[rows, j + 1] / tri[rows, j]
      sigma2[j] <- sum(tri[rows, j] * (ratio - f[j])^2) / (sum(rows) - 1)
    }
  }
  # Mack's extrapolation when the last factor rests on a single observation.
  if (is.na(sigma2[m - 1])) {
    a <- sigma2[m - 3]
    b <- sigma2[m - 2]
    sigma2[m - 1] <- if (a == 0) 0 else min(b^2 / a, a, b)
  }

  d <- latest_diagonal(tri)
  full <- tri
  for (j in seq_len(m - 1)) {
    miss <- is.na(full[, j + 1])
    full[miss, j + 1] <- full[miss, j] * f[j]
  }
  # Column sums used to estimate each development factor.
  s <- vapply(seq_len(m - 1), function(j) sum(tri[!is.na(tri[, j + 1]), j]),
              numeric(1))

  ult <- fit$table$ultimate
  mse <- numeric(n)
  cov_term <- numeric(n)
  for (i in seq_len(n)) {
    if (d$k[i] >= m) next
    js <- d$k[i]:(m - 1)
    q <- sigma2[js] / f[js]^2
    mse[i] <- ult[i]^2 * sum(q * (1 / full[i, js] + 1 / s[js]))
    if (i < n) {
      cov_term[i] <- ult[i] * sum(ult[(i + 1):n]) * sum(2 * q / s[js])
    }
  }

  fit$method <- "Mack chain ladder"
  fit$table$se <- sqrt(mse)
  fit$table$cv <- ifelse(fit$table$reserve != 0,
                         fit$table$se / fit$table$reserve, NA_real_)
  fit$sigma2 <- sigma2
  fit$total_se <- sqrt(sum(mse) + sum(cov_term))
  fit
}
