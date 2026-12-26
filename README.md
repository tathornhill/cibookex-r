# Causal Inference: What If, in R

R code for Part II (chapters 11 to 17) of [Causal Inference: What If](https://miguelhernan.org/whatifbook) by Hernán and Robins, checked against the August 2026 edition.
Every program is worked by hand and with modern packages, and the render fails if the two disagree.

## Render

```bash
quarto render                          # whole book, into docs/
quarto preview chapters/12_ip_weighting_msm.qmd # one chapter, live
```

Install the packages first with `source("install_packages.R")`.

## Layout

| Path | Contents |
|---|---|
| `chapters/` | one file per chapter, plus the list of differences from the book |
| `install_packages.R` | installs the packages the book needs |
| `R/nhefs.R` | data loading and the confounder terms |
| `R/by_hand.R` | least squares and logistic regression from matrix operations |
| `R/converge.R` | agreement tables and the check behind them |
| `data/nhefs.csv` | NHEFS data |
| `scripts/collect_figures.R` | runs after each render; gathers figures into `docs/figures/` |
| `docs/` | rendered book: `index.html`, `chapters/`, `figures/` |
| `_freeze/` | stored results; delete after editing `R/` to force a full re-run |

## Reference

Hernán MA, Robins JM (2020). *Causal Inference: What If*. Boca Raton: Chapman & Hall/CRC.

## Credits

Began as a fork of [cibookex-r](https://github.com/remlapmot/cibookex-r) by Tom Palmer, with R code by Joy Shi and Sean McGrath.
Licensed under the GNU General Public License, as in the original; see `LICENSE`.
