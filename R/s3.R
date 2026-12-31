print.reserve_fit <- function(x, ...) {
  cat(x$method, "\n\n", sep = "")
  show <- x$table
  money <- intersect(c("latest", "ultimate", "reserve", "se"), names(show))
  show[money] <- lapply(show[money], function(v) {
    format(round(v), big.mark = ",", scientific = FALSE, trim = TRUE)
  })
  if (!is.null(show$cv)) show$cv <- round(show$cv, 3)
  print(show, row.names = FALSE)
  cat("\nTotal reserve: ",
      format(round(x$total_reserve), big.mark = ",", scientific = FALSE), "\n", sep = "")
  if (!is.null(x$total_se)) {
    cat("Total standard error: ",
        format(round(x$total_se), big.mark = ",", scientific = FALSE), "\n", sep = "")
  }
  invisible(x)
}

summary.reserve_fit <- function(object, ...) {
  object$table
}

plot.reserve_fit <- function(x, ...) {
  barplot(x$table$reserve, names.arg = x$table$origin,
          xlab = "Origin period", ylab = "Reserve",
          main = paste(x$method, "reserve"), ...)
  invisible(x)
}
