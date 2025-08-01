# load packages
if (!require("pacman")) install.packages("pacman"); library(pacman)

p_load(
  here,
  sessioninfo,
  workflowr,
  assertr,
  testthat,
  assertthat,
  tidyverse,
  readxl,
  cowplot,
  brms,
  RWiener,
  tidybayes
)

# load R scripts
source(here("code/plotting.R"))


# global ggplot theming
theme_set(theme_minimal_grid())
theme_update(
  strip.text = element_text(face = "bold"),
  panel.grid.minor = element_line(),
  panel.spacing = unit(.5, "cm")
)


# knitr global/default settings
knitr::opts_chunk$set(
  echo = TRUE,
  message = FALSE,
  warning = TRUE,
  autodep = TRUE,
  cache = FALSE
)


# save session info
session_info(pkgs = "attached") %>%
  write_lines(here("output/_session_info.txt"))
