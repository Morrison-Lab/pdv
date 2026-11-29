# define snake_case with uppercase acronyms allowed;
# see https://github.com/r-lib/lintr/issues/2844 for details:
withr::local_package("rex")
snake_case_ACROs1 <- rex::rex(
  start,
  maybe("."),
  list(some_of(upper), maybe("s"), zero_or_more(digit)) %or% list(some_of(lower), zero_or_more(digit)),
  zero_or_more(
    "_",
    list(some_of(upper), maybe("s"), zero_or_more(digit)) %or% list(some_of(lower), zero_or_more(digit))
  ),
  end
)

linters <- lintr::linters_with_defaults(
  return_linter = NULL,
  trailing_whitespace_linter = NULL,
  lintr::pipe_consistency_linter(pipe = "|>"),
  lintr::object_name_linter(
    regexes = c(snake_case_ACROs1 = snake_case_ACROs1)
  )
)

# prevent warnings from lintr::read_settings:
rm(snake_case_ACROs1)

# `{ojs}` chunks hold Observable JavaScript, which Quarto runs in the browser.
# lintr skips a chunk whose engine knitr knows and lints every other chunk as R,
# so without this line it reports each OJS line as an R syntax error.
# Register the engine name for lintr alone;
# Quarto, not knitr, runs these chunks.
knitr::knit_engines$set(ojs = function(options) NULL)

exclusions <- list(
  `data-raw` = list(
    pipe_consistency_linter = Inf
  )
)
