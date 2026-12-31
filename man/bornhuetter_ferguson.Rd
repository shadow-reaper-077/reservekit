\name{bornhuetter_ferguson}
\alias{bornhuetter_ferguson}
\title{Bornhuetter-Ferguson reserve estimate}
\description{Bornhuetter-Ferguson reserve estimate.}
\usage{
bornhuetter_ferguson(tri, premium, elr, tail = 1)
}
\arguments{
\item{tri}{Cumulative claims matrix: origin periods in rows, development periods in columns, NA for the future.}
\item{premium}{Earned premium, one value per origin period.}
\item{elr}{Expected loss ratio: one value, or one per origin period.}
\item{tail}{Tail factor applied after the last development period.}
}
\value{An object of class \code{reserve_fit}.}
\examples{
bornhuetter_ferguson(taylor_ashe(), premium = rep(8e6, 10), elr = 0.7)
}
