\name{chain_ladder}
\alias{chain_ladder}
\title{Chain ladder reserve estimate}
\description{Chain ladder reserve estimate.}
\usage{
chain_ladder(tri, tail = 1)
}
\arguments{
\item{tri}{Cumulative claims matrix: origin periods in rows, development periods in columns, NA for the future.}
\item{tail}{Tail factor applied after the last development period.}
}
\value{An object of class \code{reserve_fit}.}
\examples{
chain_ladder(taylor_ashe())
}
