# Data

The participant-level data are **not** included in this repository. They come from an online survey of
400 U.S. adults recruited through Prolific and contain demographic information and free-text responses that
could, in combination, identify participants. Under the conditions of approval from the University of
California, Berkeley Committee for Protection of Human Subjects (protocol 2025-04-18535), the data are
shared only on request.

**To request the data**, contact the corresponding author, Alejandra Echeverri (ale.echeverri@berkeley.edu).
De-identified data are provided subject to a data use agreement.

## Files expected in this folder

Place the files you receive here, with these exact names. `.gitignore` excludes all `.csv` files so that
data cannot be committed by accident.

| File | Rows | Used by | Contents |
|---|---|---|---|
| `final survey data - manuscript_r_input.csv` | 400 (one per participant) | both `.Rmd` files | Cleaned survey responses, including per-participant sentiment scores |
| `episode_words_sentiment_manuscript.csv` | 1,200 (3 words × 400 participants) | `02_SI_analyses.Rmd` | Words participants associated with the episode, each coded for sentiment |
| `fish_words_sentiment_manuscript.csv` | 2,400 (3 words × 2 time points × 400 participants) | `02_SI_analyses.Rmd` | Words participants associated with "fish" before and after viewing, each coded for sentiment |

## Variables in `final survey data - manuscript_r_input.csv`

The survey instrument, with the exact wording of every item, is Table S1 of the Supplementary Information.
Likert items are stored as response labels (for example "Somewhat agree") and converted to numbers in the scripts.

| Column(s) | Description |
|---|---|
| `qualtrics_ID` | Survey response identifier |
| `duration` | Survey completion time in seconds (Qualtrics) |
| `tv_show` | Randomly assigned condition: `Blue Planet` or `Wicked Tuna` |
| `consent` | Consent response (all `Accept`) |
| `region`, `age`, `gender`, `education`, `ethnicity`, `occupation` | Demographics (region from Prolific; others self-reported). Age is in bands; non-binary participants (n = 5) were reassigned as described in `01_main_analyses.Rmd` |
| `word1_fish_pre` … `word3_fish_pre` | Three words associated with "fish" before viewing |
| `word1_fish_post` … `word3_fish_post` | Three words associated with "fish" after viewing |
| `word1_episode` … `word3_episode` | Three words associated with the episode |
| `attcheck_stronglydisagree`, `attncheck_somewhatdisagree`, `attncheck_somewhatagree` | Attention-check items |
| `What is the central focus of the episode you watched?` | Comprehension check |
| `previous_familiarity` | Prior familiarity with the show (4 levels) |
| `watch_more` | Interest in watching more of the show (4 levels) |
| `trust_level` | Trust in the information presented in the episode (0–10 slider) |
| `shortanswer_interested in watching more`, `shortanswer_memorable moment`, `shortanswer_people animal relations` | Open-ended responses (SR1–SR3 in the Supplementary Information) |
| `narrtrans_1` … `narrtrans_5` | Narrative transportation items (NT1–NT5) |
| `characterid_1` … `characterid_8` | Character identification items (CI1–CI8) |
| `aa_1` … `aa_5` | Attitudes toward human–fish relationships (HFR1–HFR5) |
| `ranking_fishermenlivelihood`, `ranking_inherentvalue`, `ranking_enjoyanimals`, `ranking_buyfish` | Rank (1 = most important) of four motivations for protecting fish |
| `fish_consumption_frequency`, `fishing_frequency`, `realitytv_frequency`, `naturetv_frequency` | Behavioural covariates (Never … Several times a month) |
| `fishpurchase_1` … `fishpurchase_5` | Sustainable fish purchasing items (FP1–FP5); `N/A (I never eat fish)` allowed |
| `know_fishermen`, `knowfishermen_explained` | Whether the participant has family members or close friends who are commercial fishermen, with free-text explanation |
| `petition_sign` | Signed the program-congruent petition (`yes` / `no`) |
| `donate_recipient` | Donation choice: `FishFeel`, `GFWA` or `none` |
| `donate_amount` | Amount donated from the bonus payment (US$0–3) |
| `episode_sentiment`, `fish_sentiment_pre`, `fish_sentiment_post`, `fish_sentiment_change` | Sentiment scores from the word-association tasks, rescaled to [0, 1] (calculation shown in `02_SI_analyses.Rmd`) |
| `show_attitude` | Five-level coded variable from the survey export; not used in the analyses |
| `Q69_DO`, `Q120_DO`, `Q84_DO` | Qualtrics display-order records for randomised item blocks |
| *(unnamed column after `petition_sign`)* | Qualtrics export column without a header; not used in the analyses |
