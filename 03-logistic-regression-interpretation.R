# Choose your model and your comparison and view!
source("01-generate-fake-eval-data.R")
source("02-logistic-regression.R")
install.packages("remotes")
remotes::install_github("larasouthard/guardrails@main", upgrade = "never")
library(guardrails)

#a categorical exmaple
logistic_comms(
  model_adjusted,
  predictor = c("system", "prompt_difficulty"),
  group = c("retrieval", "challenging"),
  reference = c("baseline", "standard"),
  measure = c("probability_ratio", "percentage_points"),
  event = "pass the rubric") %>% 
  mutate(estimate = round(estimate, digits =2)) %>% 
  kableExtra::kbl()

#a mixed model example
logistic_comms(
  model_mixed,
  predictor = c("system", "prompt_word_count"),
  group = list("retrieval", 100),
  reference = list("baseline", 50),
  type = c("categorical", "numeric"),
  event = "pass the rubric",
  at = list(prompt_word_count = 50)) %>% 
  mutate(estimate = round(estimate, digits =2)) %>% 
  kableExtra::kbl()

?logistic_comms
