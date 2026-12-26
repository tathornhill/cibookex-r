library(tidyverse)
library(marginaleffects)

source(here::here("R", "nhefs.R"))
source(here::here("R", "by_hand.R"))
source(here::here("R", "converge.R"))

theme_set(theme_minimal(base_size = 12))
arm_colours <- c("0" = "#4C72B0", "1" = "#DD8452")
