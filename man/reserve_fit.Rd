\name{reserve_fit}
\alias{print.reserve_fit}
\alias{summary.reserve_fit}
\alias{plot.reserve_fit}
\title{Methods for reserve fits}
\description{Methods for reserve fits.}
\usage{
\method{print}{reserve_fit}(x, ...)

\method{summary}{reserve_fit}(object, ...)

\method{plot}{reserve_fit}(x, ...)
}
\arguments{
\item{x, object}{A \code{reserve_fit} object.}
\item{...}{Passed to \code{barplot} by \code{plot}; otherwise ignored.}
}
\value{\code{summary} returns a data frame; the others return their input invisibly.}
\examples{
fit <- chain_ladder(taylor_ashe())
summary(fit)
plot(fit)
}
