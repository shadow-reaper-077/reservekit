\name{dev_factors}
\alias{dev_factors}
\title{Volume-weighted development factors}
\description{Volume-weighted development factors.}
\usage{
dev_factors(tri)
}
\arguments{
\item{tri}{Cumulative claims matrix: origin periods in rows, development periods in columns, NA for the future.}
}
\value{A named numeric vector.}
\examples{
dev_factors(taylor_ashe())
}
