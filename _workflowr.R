### workflowr management
#
# Note: `dry_run` is set to `TRUE`


# project files
# (in their order of processing)
files <- c(
  "analysis/index.Rmd",
  "analysis/make_data.Rmd",
  "analysis/models_run.Rmd",
  "analysis/hypotheses.Rmd"
)


# Building the project website
workflowr::wflow_build(
  files = files,
  verbose = TRUE,
  republish = FALSE,
  update = FALSE,
  delete_cache = TRUE,
  dry_run = TRUE
)


# Publishing/updating the project website
workflowr::wflow_publish(
  files = files,
  verbose = TRUE,
  republish = FALSE,  # set to FALSE whenever menu etc. changes
  delete_cache = TRUE,
  dry_run = TRUE
)
