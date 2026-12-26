# NHEFS analysis data -------------------------------------------------------

# One row per person (n = 1629). `cens` flags a missing 1982 weight.
read_nhefs <- function(path = here::here("data", "nhefs.csv")) {
  readr::read_csv(path, show_col_types = FALSE) |>
    dplyr::mutate(
      cens = as.integer(is.na(wt82)),
      uncens = 1L - cens,
      dplyr::across(c(education, exercise, active), factor)
    )
}

# The nine baseline confounders L, with quadratics for the continuous ones.
# Used as reformulate(l_terms, "qsmk"), reformulate(c("qsmk", l_terms), "wt82_71"), ...
l_terms <- c(
  "sex", "race", "age", "I(age^2)", "education",
  "smokeintensity", "I(smokeintensity^2)",
  "smokeyrs", "I(smokeyrs^2)",
  "exercise", "active", "wt71", "I(wt71^2)"
)
