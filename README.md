# Entertainment television and a wildlife documentary produce equal engagement but opposite conservation behavior

Analysis code for:

> Boren, A., Veríssimo, D., Niesner, C. A., Zhao, J., Ara, N. & Echeverri, A. *Entertainment television and a wildlife documentary produce equal engagement but opposite conservation behavior.* Manuscript submitted to *Nature Human Behaviour*.

In a preregistered experiment ([AsPredicted #p836-2yr7](https://aspredicted.org/p836-2yr7.pdf)), 400 U.S. adults recruited through Prolific were randomly assigned to watch an episode of a wildlife documentary (*Blue Planet II*, n = 201) or a commercial-fishing reality programme (*Wicked Tuna*, n = 199). We measured narrative transportation, character identification, attitudes toward the episode and toward human–fish relationships, petition signing, and real donations, and modelled the pathways between them with regressions and a multi-group structural equation model (MG-SEM).

## Repository contents

```
.
├── analysis_scripts/
│   ├── 01_main_analyses.Rmd   # analyses reported in the main text
│   └── 02_SI_analyses.Rmd     # analyses reported in the Supplementary Information
├── data/
│   └── README.md              # how to obtain the data, expected file names, variable descriptions
├── run_all.R                  # renders both analysis files into output/
├── renv.lock                  # exact R and package versions used to verify the code
├── television_viewing_experiment.Rproj
├── CITATION.cff
└── LICENSE
```

### Where each result comes from

| Manuscript section | File | Section of the file |
|---|---|---|
| Engagement, trust and sentiment (Results; SI 2.1, Tables S5–S6) | `01_main_analyses.Rmd` | *Engagement, trust, and sentiment analyses* |
| Ranking of motivations for protecting fish (Table S11) | `01_main_analyses.Rmd` | *Rank choice analyses* |
| Donation amounts (Tables S12–S13) | `01_main_analyses.Rmd` | *Donation amount analysis* |
| Measurement model and reliability (Methods; SI 2.2) | `01_main_analyses.Rmd` | *Measurement Model* |
| Hypothesised pathways H1–H5 (Results; Tables S7–S10; Fig. S4) | `01_main_analyses.Rmd` | *Structural pathway analyses* |
| Measurement invariance and MG-SEM (Results; Fig. 5; Tables S14–S18) | `01_main_analyses.Rmd` | *Measurement invariance testing*, *Multi-Group Structural Equation Model* |
| Data preparation: skew, kurtosis and transformations (Table S19) | `02_SI_analyses.Rmd` | *Data loading and preparation for Likert analyses* |
| Item-level ANOVAs, MANOVAs and ordinal regressions (Tables S20–S23) | `02_SI_analyses.Rmd` | *Type III ANOVA and MANOVA…*, *Ordinal regression analyses…* |
| Sentiment scores for the word-association tasks | `02_SI_analyses.Rmd` | *Calculating sentiment scores for word association tasks* |

Code for the remaining display items (the word clouds in Figs. S2–S3, the Likert plots in Figs. S6–S9, the Sankey diagram in Fig. 4) and for the pilot power analysis and the qualitative coding (Table S24) is being consolidated into this repository.

## Data availability

Data are available from the University of California Berkeley and are stored in the Department of Environmental Science, Policy and Management following the guidelines of the Institutional Review Board for researchers who meet the criteria for access to behavioral and social science data. Contact the authors for information regarding access.

To ask about access, contact the corresponding author, Alejandra Echeverri (ale.echeverri@berkeley.edu). No participant data are in this repository or its history. [`data/README.md`](data/README.md) describes the three files and every variable, so the code can be read without the data.

## Ethics

The study was approved by the University of California, Berkeley Committee for Protection of Human Subjects (protocol 2025-04-18535). Participants gave informed consent online. The study used incomplete disclosure (the petitions were created for the study), and participants could request a debriefing that explained this.

## Reproducing the analyses

1. Install R (the code was verified with R 4.3.3 and lavaan 0.6-20) and, optionally, RStudio.
2. Clone this repository and place the three data files in `data/` with the names given in `data/README.md`.
3. Install the packages. To get the exact versions used to verify the code, run this from the repository root (it installs into a project library and leaves your other R projects untouched):

   ```r
   install.packages("renv")
   renv::activate()   # then restart R in the repository folder
   renv::restore()
   ```

   Or install the current CRAN versions of the packages listed in `run_all.R`. Note that lavaan 0.7 or later gives the same MG-SEM estimates but different robust standard errors and scaled chi-square difference tests; the reported values need lavaan 0.6-20, and `run_all.R` warns if a different version is installed.
4. From the repository root, run:

   ```sh
   Rscript run_all.R
   ```

   This knits both `.Rmd` files to HTML in `output/` and writes `output/sessionInfo.txt`. Each file takes a few minutes; the causal mediation analysis (5,000 bootstrap draws) is the slowest step.

   You can also open `television_viewing_experiment.Rproj` in RStudio and knit either `.Rmd` file directly; file paths are resolved from the project root with the [here](https://here.r-lib.org/) package.

Random seeds are fixed where results depend on them (`set.seed(123)` before the mediation bootstrap).

### Verification

Both files were knitted top to bottom on 19 December 2026 with R 4.3.3 and the package versions in `renv.lock` (lavaan 0.6-20). Every number in Supplementary Tables S5–S24 was checked automatically against the knitted output and matches. Spot checks against the main text:

| Result | Manuscript | Reproduced |
|---|---|---|
| Effect of show on interest in watching more | F(1,383) = 44.44 | 44.44 |
| Effect of show on trust | F(1,383) = 59.64, ηp² = .135 | 59.64, .135 |
| H1: narrative transportation → character identification | F(1,380) = 362.97 | 362.97 |
| H3.2: identification × show interaction | F(1,378) = 16.08 | 16.08 |
| H5: petition signing → donation choice, LR test | χ²(2) = 35.04 | 35.04 |
| MG-SEM: constraining the episode attitude → human–fish attitude path | χ²(1) = 22.4 | 22.36 |
| MG-SEM freed path, Blue Planet II | β = .01, p = .943 | .014, .943 |
| MG-SEM freed path, Wicked Tuna | β = −.69, p = .018 | −.688, .018 |

Not yet reproducible from this repository: the composite-score robustness checks (SI 2.2), the short-answer sentiment chi-square tests and qualitative coding (SI 3.3), the pilot power analysis, and the code for the figures (see *Where each result comes from*).

### Changes from the development version

To make the files knit from top to bottom on a clean machine and reproduce the reported values, the following changes were made to the authors' working scripts.

- Data are read with project-relative paths (`here::here("data", …)`) instead of absolute paths.
- `options(contrasts = c("contr.sum", "contr.poly"))` is set once at the top of `01_main_analyses.Rmd`. In the working script it was set part-way through, so the Type III tests for H1–H2.2 depended on the order in which chunks had been run; set at the top, the knitted file reproduces the values in the manuscript.
- An interactive `View()` call, which stops knitting, is commented out.
- Two objects that were used but not created in the scripts are now defined: `ethnicity_model` (H5, initialised from `ethnicity_collapsed` before the categories are merged as described in the code) and `sw` (Shapiro–Wilk test in the sustainable-fish-purchasing assumption checks).
- `library(patchwork)` is loaded in `02_SI_analyses.Rmd`, which uses `wrap_plots()`.
- H5 prediction plots attach the prediction grid explicitly, because `marginaleffects` ≥ 1.0 can omit those columns from its output.
- The response identifiers of participants whose gender was reassigned are no longer listed in the code; the record is kept with the restricted data.
- `02_SI_analyses.Rmd` sets treatment contrasts explicitly, because the sum contrasts set in `01_main_analyses.Rmd` otherwise carry over when both files run in one session.
- The odds-ratio models for the human–fish attitude items (Table S23) now use the same covariates as the omnibus models (fishing and fish consumption frequency); the working script used the TV-viewing covariates.
- The MG-SEM model that frees only the character identification → human–fish attitude path (`SEM_fit_CIHFR_freed`) also freed the episode-attitude path in the working script, making it identical to the both-freed model. It now frees only its own path, and its estimates (Table S18) are printed.
- Added code for the H5 overall model fit (likelihood ratio test and Nagelkerke R², Table S8) and Type III HC3 F-tests for the character identification items (Table S21).
- `renv.lock` pins lavaan 0.6-20 and semTools 0.5-7, the versions that reproduce the reported MG-SEM results.

## Citation

If you use this code, please cite the article (see `CITATION.cff`).

## License

Code is released under the MIT License (see `LICENSE`).

## Contact

Alexandra Boren (aboren@stanford.edu) — questions about the code
Alejandra Echeverri (ale.echeverri@berkeley.edu) — corresponding author and data requests
