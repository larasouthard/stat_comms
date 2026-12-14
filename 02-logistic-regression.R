library(dplyr)

eval_data <- eval_data %>% 
  mutate(system = factor(system, levels = c("baseline", "retrieval")),
    prompt_difficulty = factor(
      prompt_difficulty, levels = c("standard", "challenging")),
    requires_citation = factor(requires_citation, levels = c("no", "yes")))

# Model 1: Overall probability of passing the rubric
model_intercept <- glm(rubric_pass ~ 1, data = eval_data, family = binomial())

# Model 2: Pass probability by system, difficulty, and citation requirement
model_adjusted <- glm(rubric_pass ~ system + prompt_difficulty + requires_citation,
                      data = eval_data, family = binomial())

summary(model_intercept)
summary(model_adjusted)
