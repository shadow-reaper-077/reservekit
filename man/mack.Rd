\name{mack}
\alias{mack}
\title{Chain ladder with Mack standard errors}
\description{Chain ladder with Mack standard errors.}
\usage{
mack(tri)
}
\arguments{
\item{tri}{Cumulative claims matrix: origin periods in rows, development periods in columns, NA for the future.}
}
\value{A \code{reserve_fit} with standard errors by origin period and in total. No tail factor is applied.}
\examples{
mack(taylor_ashe())
}
