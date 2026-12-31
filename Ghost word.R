# Ghost: a two-player word game for the R console.
#
# Players take turns adding a letter to a shared fragment. You lose if you
# complete a word of more than three letters, or if your letter leaves a
# fragment that no word starts with.
#
# Based on the Ghost problem in MIT OpenCourseWare's "Introduction to Computer
# Science and Programming".
#
# Run it from this folder with:   Rscript "Ghost word.R"
# Or, in R:                       source("Ghost word.R"); ghost()

# A completed word only loses the game if it is at least this long.
MIN_WORD_LENGTH <- 4

#' Load the dictionary.
#' @param path Text file with one word per line.
#' @return A character vector of upper-case words.
load_words <- function(path = "words.txt") {
  if (!file.exists(path)) {
    stop("Cannot find ", path, ". Set the working directory to this folder.")
  }
  toupper(trimws(readLines(path, warn = FALSE)))
}

#' Check whether text is a single letter from A to Z.
#' @param text The text the player typed.
#' @return TRUE for one letter in either case, otherwise FALSE.
is_letter <- function(text) {
  grepl("^[A-Za-z]$", text)
}

#' Check whether any word starts with the fragment.
#' @param fragment Upper-case letters played so far.
#' @param words The dictionary.
is_valid_prefix <- function(fragment, words) {
  any(startsWith(words, fragment))
}

#' Check whether the fragment is a complete word that ends the game.
#' @param fragment Upper-case letters played so far.
#' @param words The dictionary.
is_losing_word <- function(fragment, words) {
  nchar(fragment) >= MIN_WORD_LENGTH && fragment %in% words
}

#' Decide what a fragment means for the player who just moved.
#' @param fragment Upper-case letters played so far.
#' @param words The dictionary.
#' @return "word" or "no_word" if that player loses, or "continue".
judge_fragment <- function(fragment, words) {
  if (is_losing_word(fragment, words)) return("word")
  if (!is_valid_prefix(fragment, words)) return("no_word")
  "continue"
}

#' Read one line from the player.
#'
#' Uses readline() in an interactive session and standard input under Rscript,
#' where readline() does not wait for an answer.
#' @param prompt Text shown before the input.
#' @return The line that was typed. Stops if the input has ended.
read_input <- function(prompt) {
  if (interactive()) {
    return(readline(prompt))
  }
  cat(prompt)
  if (is.null(input$connection)) input$connection <- file("stdin", "r")
  line <- readLines(input$connection, n = 1)
  if (length(line) == 0) stop("No more input: the game was stopped.")
  line
}
input <- new.env()

#' Ask a player for a letter until the input is valid.
#' @param player The player's number, 1 or 2.
#' @return One upper-case letter.
ask_letter <- function(player) {
  repeat {
    text <- trimws(read_input(paste0("Player ", player, ", enter a letter: ")))
    if (is_letter(text)) {
      return(toupper(text))
    }
    cat("Please enter a single letter from A to Z.\n")
  }
}

#' Play one full game in the console.
#' @param words The dictionary, loaded from words.txt by default.
#' @return Invisibly, the number of the winning player.
ghost <- function(words = load_words()) {
  cat("Welcome to Ghost!\n")
  fragment <- ""
  player <- 1

  repeat {
    fragment <- paste0(fragment, ask_letter(player))
    cat("Current fragment:", fragment, "\n\n")

    verdict <- judge_fragment(fragment, words)
    if (verdict != "continue") {
      reason <- if (verdict == "word") "is a word" else "does not start any word"
      winner <- 3 - player
      cat(fragment, " ", reason, ". Player ", player, " loses and player ",
          winner, " wins!\n", sep = "")
      return(invisible(winner))
    }
    player <- 3 - player
  }
}

# Start a game when the file is run or sourced. The tests turn this off.
if (!isTRUE(getOption("ghost.no_autostart"))) {
  ghost()
}
