# Generate the example data for ai_eval_logistic_walkthrough.R.
# Run from your project folder with Rscript generate_synthetic_ai_eval.R.
library(dplyr)

set.seed(1825)

# Set the number of responses and rubric passes for each combination.
cells <- tribble(
  ~system,     ~prompt_difficulty, ~requires_citation, ~n_responses, ~n_pass,
  "baseline",  "standard",         "no",                         112,      56,
  "retrieval", "standard",         "no",                         112,      80,
  "baseline",  "standard",         "yes",                        108,      36,
  "retrieval", "standard",         "yes",                        108,      60,
  "baseline",  "challenging",      "no",                         108,      36,
  "retrieval", "challenging",      "no",                         108,      60,
  "baseline",  "challenging",      "yes",                        130,      26,
  "retrieval", "challenging",      "yes",                        130,      50)

# Expand the counts to one row per response and assign the passes.
eval_data <- cells %>%
  slice(rep(row_number(), times = n_responses)) %>%
  group_by(system, prompt_difficulty, requires_citation) %>%
  mutate(rubric_pass = as.integer(row_number() <= n_pass)) %>%
  ungroup() %>%
  # Shuffle the responses before assigning IDs.
  slice(sample.int(n())) %>%
  transmute(
    index = row_number() - 1L,
    prompt_id = sprintf("P%04d", row_number()),
    system,
    prompt_difficulty,
    requires_citation,
    prompt_word_count = sample(20:100, size = n(), replace = TRUE) +
      if_else(prompt_difficulty == "challenging", 20L, 0L),
    rubric_pass)

