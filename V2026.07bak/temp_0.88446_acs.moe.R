#' ---
#' title: ACS Margins of Error Datatype
#' author: Nick C
#' date: last-modified
#' date-format: YYYY-MM-DD
#' format:
#'   html:
#'     toc: true
#'     number-sections: false
#'     toc-depth: 2
#'     back-to-top-navigation: true
#'     code-overflow: wrap
#'     self-contained: true
#' editor: visual
#' ---
#' 


library(tidyverse)
library(tidycensus)


.acs.est.raw <- setClass("ACS.Est", representation(est = "numeric", moe = "numeric"))
.acs.est.single <- function(est, moe)
  .acs.est.raw(est = est, moe = moe)


acs.est <- function(est, moe) {
  if(rlang::is_scalar_vector(est) &
     rlang::is_scalar_vector(moe)) {
    .acs.est.single(est, moe)
  } else {
    fn <- Vectorize(.acs.est.single)
    fn(est, moe)
  }
}

is.scalar.acs.est <- function(x) {
   "ACS.Est" == (x %>% class)
}

est <- function(x) {
  if(is.scalar.acs.est(x)) {
    x@est
  } else {
    x %>% purrr::map_dbl(\(x) x@est)
  }
}

moe <- function(x) {
  if(is.scalar.acs.est(x)) {
    x@moe
  } else {
    x %>% purrr::map_dbl(\(x) x@moe)
  }
}

unpack.acs.est.col <- function(tbl, acs.est.col.var) {
  tbl %>% dplyr::rowwise() %>%
    dplyr::mutate(
      .keep = "unused",
      dplyr::across(
        {{acs.est.col.var}}, list(est = \(e) e@est, moe = \(e) e@moe),
        .names = "{.fn}.{.col}"
      )
    )%>%
    dplyr::ungroup()
}


vectorize.acs.est.fn.2 <- function(fn) {
  function(x, y) {
    if(is.scalar.acs.est(x) && is.scalar.acs.est(y)) {
      fn(x, y)
    } else {
      Vectorize(fn, SIMPLIFY = FALSE)(x,y)
    }
  }
}


sum.acs.est <- function(x) {
  if(is.scalar.acs.est(x)) {
    x
  } else {
    ests <- x %>% purrr::map_dbl(\(y) y@est)
    moes <- x %>% purrr::map_dbl(\(y) y@moe)
    c(acs.est(sum(ests), tidycensus::moe_sum(moes, ests)))
  }
}

.sub.acs.est <- function(x, y) {
    acs.est(
      x@est - y@est,
      tidycensus::moe_sum(
        moe = c(x@moe, y@moe),
        c(x@est, y@est)
      )
    )
}
sub.acs.est <- vectorize.acs.est.fn.2(.sub.acs.est)

.prop.acs.est <- function(x, y) {
  acs.est(
    est1@est/est2@est,
    tidycensus::moe_prop(est1@est, est2@est, est1@moe, est2@moe)
  )
}

prop.acs.est <- vectorize.acs.est.fn.2(.prop.acs.est)


.ratio.acs.est <- function(est1, est2) {
  acs.est(
    est1@est/est2@est,
    tidycensus::moe_ratio(est1@est, est2@est, est1@moe, est2@moe)
  )
}
ratio.acs.est <- vectorize.acs.est.fn.2(.ratio.acs.est)

