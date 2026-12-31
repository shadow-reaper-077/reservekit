\name{incr_to_cum}
\alias{incr_to_cum}
\alias{cum_to_incr}
\title{Convert between incremental and cumulative triangles}
\description{Convert between incremental and cumulative triangles.}
\usage{
incr_to_cum(tri)

cum_to_incr(tri)
}
\arguments{
\item{tri}{A claims triangle matrix.}
}
\value{A matrix of the same shape.}
\examples{
x <- cum_to_incr(taylor_ashe())
incr_to_cum(x)
}
