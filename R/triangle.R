# Internal: stop unless `tri` is a valid cumulative run-off triangle.
check_triangle <- function(tri) {
  if (!is.matrix(tri) || !is.numeric(tri)) {
    stop("`tri` must be a numeric matrix.", call. = FALSE)
  }
  n <- nrow(tri)
  m <- ncol(tri)
  if (m < 2 || n < m) {
    stop("`tri` needs at least 2 columns and at least as many rows as columns.",
         call. = FALSE)
  }
  for (i in seq_len(n)) {
    k <- min(m, n - i + 1)
    expected <- seq_len(m) <= k
    if (!identical(as.vector(!is.na(tri[i, ])), expected)) {
      stop("Row ", i, " must have values in its first ", k,
           " columns and NA elsewhere.", call. = FALSE)
    }
  }
  obs <- tri[!is.na(tri)]
  if (any(!is.finite(obs)) || any(obs <= 0)) {
    stop("Observed cumulative claims must be finite and positive.",
         call. = FALSE)
  }
  invisible(tri)
}

incr_to_cum <- function(tri) {
  out <- t(apply(tri, 1, cumsum))
  dimnames(out) <- dimnames(tri)
  out
}

cum_to_incr <- function(tri) {
  out <- tri
  if (ncol(tri) > 1) {
    out[, -1] <- tri[, -1, drop = FALSE] - tri[, -ncol(tri), drop = FALSE]
  }
  out
}

dev_factors <- function(tri) {
  check_triangle(tri)
  f <- vapply(seq_len(ncol(tri) - 1), function(j) {
    rows <- !is.na(tri[, j + 1])
    sum(tri[rows, j + 1]) / sum(tri[rows, j])
  }, numeric(1))
  setNames(f, paste(seq_along(f), seq_along(f) + 1, sep = "-"))
}

taylor_ashe <- function() {
  x <- list(
    c(357848, 766940, 610542, 482940, 527326, 574398, 146342, 139950, 227229, 67948),
    c(352118, 884021, 933894, 1183289, 445745, 320996, 527804, 266172, 425046),
    c(290507, 1001799, 926219, 1016654, 750816, 146923, 495992, 280405),
    c(310608, 1108250, 776189, 1562400, 272482, 352053, 206286),
    c(443160, 693190, 991983, 769488, 504851, 470639),
    c(396132, 937085, 847498, 805037, 705960),
    c(440832, 847631, 1131398, 1063269),
    c(359480, 1061648, 1443370),
    c(376686, 986608),
    c(344014)
  )
  tri <- t(vapply(x, function(r) c(cumsum(r), rep(NA_real_, 10 - length(r))),
                  numeric(10)))
  dimnames(tri) <- list(origin = 1:10, dev = 1:10)
  tri
}
