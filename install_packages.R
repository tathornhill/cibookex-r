# Installs the packages the book needs. Packages already installed are skipped.
# Quarto itself is a separate download: https://quarto.org

packages <- c(
  # data and plots
  "tidyverse", "here", "fs", "gt", "ggthemes",
  # estimation
  "marginaleffects", "WeightIt", "cobalt", "ivreg", "survival",
  "survey", "geepack", "sandwich", "broom",
  # rendering
  "knitr", "rmarkdown"
)

install.packages(setdiff(packages, rownames(installed.packages())))
