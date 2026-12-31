# Run from the repository root with:  Rscript tests/test_ghost.R
library(testthat)

options(ghost.no_autostart = TRUE)
source("Ghost word.R")
words <- load_words()

test_that("the dictionary loads in upper case", {
  expect_equal(length(words), 83667)
  expect_true(all(grepl("^[A-Z]+$", words)))
})

test_that("only single letters are accepted", {
  expect_true(is_letter("a"))
  expect_true(is_letter("Z"))
  for (bad in c("", "ab", "1", "?")) expect_false(is_letter(bad))
})

test_that("a word of more than three letters loses", {
  expect_equal(judge_fragment("GHOST", words), "word")
  expect_equal(judge_fragment("WORD", words), "word")
})

test_that("a three-letter word does not end the game", {
  expect_true("CAT" %in% words)
  expect_equal(judge_fragment("CAT", words), "continue")
})

test_that("a fragment that starts no word loses", {
  expect_equal(judge_fragment("QZ", words), "no_word")
})

test_that("an unfinished fragment continues", {
  expect_equal(judge_fragment("GHOS", words), "continue")
})
