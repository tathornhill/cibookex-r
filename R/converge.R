# Do the two routes agree? --------------------------------------------------

# `data` needs columns quantity, by_hand, modern and (optionally) book.
# Stops the render if by_hand and modern differ by more than `tol`.
# `book` is text, so "3.4" is compared at one decimal and "1.66" at two.
converge <- function(data, tol = 1e-6, digits = 3) {
  gap <- max(abs(data$by_hand - data$modern))
  if (is.na(gap) || gap > tol) {
    stop("By-hand and modern estimates differ by ", signif(gap, 3), call. = FALSE)
  }
  tab <- data |>
    dplyr::mutate(difference = formatC(abs(by_hand - modern), format = "e", digits = 0))
  if ("book" %in% names(data)) {
    tab <- tab |>
      dplyr::mutate(
        places = nchar(stringr::str_extract(book, "(?<=\\.)\\d+$")),
        places = dplyr::coalesce(places, 0L),
        matches_book = dplyr::case_when(
          is.na(book) ~ "",
          abs(modern - as.numeric(book)) <= 0.5 * 10^-places + 1e-9 ~ "yes",
          .default = "no"
        ),
        book = dplyr::coalesce(book, "")
      ) |>
      dplyr::select(-places)
  }
  out <- tab |>
    gt::gt() |>
    gt::fmt_number(c(by_hand, modern), decimals = digits) |>
    gt::cols_label(by_hand = "by hand") |>
    gt::cols_align("right", -quantity)
  if ("matches_book" %in% names(tab)) {
    out <- out |>
      gt::cols_label(matches_book = "matches book") |>
      gt::tab_style(
        style = list(gt::cell_fill("#FDE7D3"), gt::cell_text(weight = "bold")),
        locations = gt::cells_body(rows = matches_book == "no")
      )
  }
  out
}
