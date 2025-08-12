
# sandbox file to help with development: https://r-pkgs.org/whole-game.html

# Some useful keyboard shortcuts for package authoring:
#
#   Install Package:           'Ctrl + Shift + B'
#   Check Package:             'Ctrl + Shift + E'
#   Test Package:              'Ctrl + Shift + T'

# input: c(W=8, U=9)
# output: c(rep(W,8), rep(U,9), rep(S,23))
build_deck <- function(lands, size=40) {
  stopifnot(is.vector(lands))

  # populate deck with named lands & remaining slots with spells
  vec <- rep(names(lands), lands)
  if (length(vec) < size) {
    vec <- c(vec, rep("S", size-length(vec)) )
  }

  vec
}

shuffle <- function(d) {
  sample(d, size=length(d), replace=F)
}

one_sim <- function(d) {
  d <- shuffle(d)

  # you get a starting hand: we can use dp to enumerate these!
  # given a starting hand, you have choices about what mana to play when

  # quantities of interest:
  #  - probability that you COULD have access to X mana on turn Y
  #     - e.g., P(WWW) on turn 3
  #  - average available mana on turn Y, assuming a particular mana-playing pattern
  #     - e.g., on turn 2, average 0.8 W and 0.9 U if we always play tapped lands we draw first

  # to compute:
  #  - probability of access: need to ID if it's possible to have X mana on turn Y!
  #     - i.e., check that sources exist by turn Y, and that they aren't all tapped
  #     - TODO: more complex behavior, since in reality we don't know our future
  #             draws so we play mana in a given pattern otherwise
  #  - average available mana: code mana-playing pattern, simulate a bunch, average results
}

# convert CMC into named vector
parse_cmc <- function(cmc) {
  stopifnot(is.character(cmc))

  # calculate generic mana cost
  if (grepl("^[0-9]", cmc)) {
    vec <- c(X = cmc |> substr(1,1) |> as.numeric())
    cmc <- cmc |> substr(2, nchar(cmc))
  } else {
    vec <- c(X = 0)
  }

  tab <- cmc |>
    strsplit("") |>
    _[[1]] |>
    table()

  c(vec, tab)
}

# given the deck, is it possible to access the
# given converted mana cost on the given turn?
# TODO: figure out the best logic to use here!
can_access <- function(d, cmc, turn, play) {
  hand <- d[1:(7+turn-play)]
  cmc <- parse_cmc(cmc)

  # check that there are sufficient sources
  x <- cmc["X"]
  for (i in seq_along(cmc[-1])) {

  }
}

# TODO: basic mulligan heuristic
# TODO: basic land-playing heuristic


if (F) {
  set.seed(90210)
  d <- c(W=7, B=8, U=1, WU=1) |>
    build_deck() |>
    shuffle()
  cmc <- "2WUBBB"
  turn <- 3
  play <- T
}
















