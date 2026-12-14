# Build your data for a model ready df
# Run two logistic regressions and save them
library(dplyr)

set.seed(1825)
#you can run the code in 01 or source it
source("01-generate-fake-eval-data.R")


eval_data_model_df <- eval_data %>% 
  mutate(system = factor(system, levels = c("baseline", "retrieval")),
    prompt_difficulty = factor(
      prompt_difficulty, levels = c("standard", "challenging")),
    requires_citation = factor(requires_citation, levels = c("no", "yes")))

# Model 1: Overall probability of passing the rubric
model_intercept <- glm(rubric_pass ~ 1, data = eval_data_model_df, family = binomial())

# Model 2: Pass probability by system, difficulty, and citation requirement
model_adjusted <- glm(rubric_pass ~ system + prompt_difficulty + requires_citation,
                      data = eval_data_model_df, family = binomial())

# Model 3: Pass probability by system, difficulty, and the numeric variable prompt_word_count
model_mixed <- glm(rubric_pass ~ system + prompt_difficulty + prompt_word_count,
                      data = eval_data_model_df, family = binomial())

summary(model_intercept)
summary(model_adjusted)
summary(model_mixed)
