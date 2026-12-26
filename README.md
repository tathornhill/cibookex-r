# Causal Inference: What If, in R

R code for Part II (chapters 11 to 17) of [Causal Inference: What If](https://miguelhernan.org/whatifbook) by Hernán and Robins, checked against the August 2026 edition.
Every program is worked by hand and with modern packages, and the render fails if the two disagree.

## Render

```bash
quarto render                          # whole book, into docs/
quarto preview chapters/12_ip_weighting_msm.qmd # one chapter, live
```

Dependencies are listed in `DESCRIPTION`; `pak::local_install_deps()` installs them.

## Layout

| Path | Contents |
|---|---|
| `chapters/` | one file per chapter, plus the list of differences from the book |
| `R/nhefs.R` | data loading and the confounder terms |
| `R/by_hand.R` | least squares and logistic regression from matrix operations |
| `R/converge.R` | agreement tables and the check behind them |
| `data/nhefs.csv` | NHEFS data |
| `scripts/collect_figures.R` | runs after each render; gathers figures into `docs/figures/` |
| `docs/` | rendered book: `index.html`, `chapters/`, `figures/` |
| `_freeze/` | stored results; delete after editing `R/` to force a full re-run |

## Credits

Began as a fork of [cibookex-r](https://github.com/remlapmot/cibookex-r) by Tom Palmer, with R code by Joy Shi and Sean McGrath.
