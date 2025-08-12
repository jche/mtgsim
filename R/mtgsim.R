
#' Run a sample simulation
#'
#' @param lands Named list of lands
#' @param numsim Number of simulations to run
#' @param ... Additional arguments
#'
#' @return TODO
#' @export
#'
#' @examples mtgsim(list(W=8, U=8, WU=1))
mtgsim <- function(lands, numsim=1000, ...) {
  args <- list(...)

  lands |>
    build_deck(...) |>
    shuffle()
}
