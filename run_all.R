# Reproduce all analyses for
# "Entertainment television and a wildlife documentary produce equal engagement
#  but opposite conservation behavior" (Boren et al.)
#
# Usage, from the repository root:
#   Rscript run_all.R
#
# Requires the three data files described in data/README.md to be placed in data/.
# Knitted reports are written to output/, together with the R session information.

required_files <- c(
  "final survey data - manuscript_r_input.csv",
  "episode_words_sentiment_manuscript.csv",
  "fish_words_sentiment_manuscript.csv"
)
missing <- required_files[!file.exists(file.path("data", required_files))]
if (length(missing) > 0) {
  stop(
    "Missing data file(s) in data/: ", paste(missing, collapse = ", "),
    "\nThe data are available from the corresponding author on request; see data/README.md.",
    call. = FALSE
  )
}

# Check that the packages used by the analyses are installed.
# For the exact versions used to verify the code, run renv::restore() first (see README).
pkgs <- c("tidyverse", "effectsize", "psych", "car", "DescTools", "ggeffects", "sandwich",
          "lmtest", "biotools", "lavaan", "semTools", "emmeans", "mlogit", "nnet",
          "marginaleffects", "irr", "mediation", "ordinal", "e1071", "patchwork", "here", "lavaan.mi",
          "rmarkdown", "knitr")
not_installed <- pkgs[!vapply(pkgs, requireNamespace, logical(1), quietly = TRUE)]
if (length(not_installed) > 0) {
  stop("Install these packages first: ", paste(not_installed, collapse = ", "),
       "\n(or run renv::restore() to install the recorded versions).", call. = FALSE)
}

# The reported MG-SEM standard errors and scaled chi-square difference tests were computed with
# lavaan 0.6-20. lavaan 0.7 gives the same estimates but different robust standard errors.
if (packageVersion("lavaan") >= "0.7") {
  warning("lavaan ", packageVersion("lavaan"), " is installed; the manuscript used lavaan 0.6-20. ",
          "MG-SEM standard errors and model-comparison tests will differ. Run renv::restore() to match.",
          call. = FALSE, immediate. = TRUE)
}

dir.create("output", showWarnings = FALSE)
for (f in c("01_main_analyses", "02_SI_analyses")) {
  message("Rendering ", f, " ...")
  rmarkdown::render(
    file.path("analysis_scripts", paste0(f, ".Rmd")),
    output_dir   = "output",
    knit_root_dir = getwd(),
    envir        = new.env(),
    quiet        = TRUE
  )
}

writeLines(capture.output(sessionInfo()), file.path("output", "sessionInfo.txt"))
message("Done. Reports are in output/.")
