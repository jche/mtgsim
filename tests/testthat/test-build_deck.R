test_that("Deck size works", {
  c(R=7, G=10) |>
    build_deck() |>
    length() |>
    expect_equal(40)
})
