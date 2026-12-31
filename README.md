# Ghost Word Game in R

A two-player version of the word game Ghost for the R console. Players take turns adding a letter to a shared fragment while trying not to be the one who finishes a word. It is written in base R and checks every move against a list of 83,667 words.

The game is based on the Ghost problem from MIT OpenCourseWare's *Introduction to Computer Science and Programming* ([terms of use](https://ocw.mit.edu/terms)).

## Rules

1. Players take turns adding one letter to the end of the fragment.
2. You **lose** if your letter completes a word of more than three letters.
3. You also **lose** if no word starts with the new fragment.

Words of up to three letters are safe, so `CAT` continues while `CATS` ends the game.

## Run it

```bash
git clone https://github.com/DTriveni/Ghost-Word-Game.git
cd Ghost-Word-Game
Rscript "Ghost word.R"
```

In RStudio, set the working directory to this folder, open `Ghost word.R` and click **Source**. Call `ghost()` to play again.

## Example

```text
Welcome to Ghost!
Player 1, enter a letter: g
Current fragment: G

Player 2, enter a letter: h
Current fragment: GH

...

Player 1, enter a letter: t
Current fragment: GHOST

GHOST is a word. Player 1 loses and player 2 wins!
```

## Code guide

| File | Contents |
| --- | --- |
| `Ghost word.R` | The game |
| `words.txt` | The dictionary, one upper-case word per line |
| `tests/test_ghost.R` | Automated tests |

| Function | Purpose |
| --- | --- |
| `ghost()` | Runs one full game |
| `load_words()` | Reads the dictionary |
| `ask_letter()`, `is_letter()`, `read_input()` | Read and check a player's letter |
| `judge_fragment()` | Decides whether the game continues |
| `is_losing_word()`, `is_valid_prefix()` | Check the fragment against the dictionary |

## Tests

```bash
Rscript -e 'install.packages("testthat")'   # once
Rscript tests/test_ghost.R
```

## Author

Triveni Dhamdhere · [Portfolio](https://dtriveni.github.io) · [GitHub](https://github.com/DTriveni)
