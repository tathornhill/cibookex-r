# Runs after every `quarto render` (see _quarto.yml).
# Moves figures from docs/chapters/<chapter>_files/figure-html/ to
# docs/figures/<chapter>/ and points the pages at the new location.

chapters_dir <- here::here("docs", "chapters")
figure_dirs <- fs::dir_ls(chapters_dir, glob = "*_files", type = "directory")

purrr::walk(figure_dirs, \(dir) {
  chapter <- stringr::str_remove(fs::path_file(dir), "_files$")
  page <- fs::path(chapters_dir, chapter, ext = "html")
  pngs <- fs::dir_ls(dir, recurse = TRUE, type = "file")

  # Rendering one chapter can leave empty folders for the others.
  # Keep the figures already collected for them.
  if (length(pngs) == 0) {
    fs::dir_delete(dir)
    return()
  }
  stopifnot(fs::file_exists(page), all(fs::path_ext(pngs) == "png"))

  target <- here::here("docs", "figures", chapter)
  if (fs::dir_exists(target)) fs::dir_delete(target)
  fs::dir_create(target)
  fs::file_copy(pngs, target)

  readr::read_file(page) |>
    stringr::str_replace_all(
      stringr::fixed(stringr::str_c(chapter, "_files/figure-html/")),
      stringr::str_c("../figures/", chapter, "/")
    ) |>
    readr::write_file(page)
  fs::dir_delete(dir)
})
