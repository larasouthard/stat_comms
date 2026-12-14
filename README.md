# Are presenting or communicating statistics breaking your brain?
We all know that the running joke is that you spend 90% of the time cleaning data and 10% running models; however, I always feel like I'm suddenly reduced to 1 brain-cell, folded in half the second marketing or communication ask me to translate these statistics into sentences that real people might actually read. 

The premise is simple. Fit a model, take the results apart, and write out what I would actually say to someone who needs to make sense of them. The age old brain breaker is logistic regression where suddenly the nuance between `as likely` and `more likely` and `as likely as` matter. 

# The Code
## `01-generate-fake-data.R`
Synthetic AI evaluation dataset
Each of the 916 rows represents one simulated response to a prompt from either the baseline or retrieval AI system. The row records the prompt's difficulty, whether it required a citation, and whether the response passed the evaluation rubric (1 = pass, 0 = fail).

## `02-logistic-regression.R`
Here I fit two models, `model_intercept` is at it sounds - simply the overall probability of passing the rubric. Second, `model-adjusted` represents the probability of passing, with a few predictors: `system`, `difficulty`, `requires_citation`. 

## `03-logistic-regression-interpretation.R`
In this code, you can source `01` and `02` so you don't have to open them. Theis will dump all need items into your enviornment, call the `logistic_comms.R` file which holds the reusable function to interpret your model output. 
Here, you will see a neat little way to build a table that will let you compare the ways you can communicate your stats. Now we have guard rails, horray!

## `logistic.comms.R`
This code holds the function that will translate 1+ predictor comparisons from the same logistic regression. You supply your predictor, group, reference, and type (as `numeric` or `categorical`) from your model. You may choose from a list of measures:
| Argument | Options |
|---|---|
| `model` | Your fitted logistic regression object, such as `model_adjusted`. |
| `predictor` | The name of the variable you’re comparing, in quotes, such as `"system"`. Use `c(...)` to request more than one. |
| `group` | The category or number you want to describe, such as `"retrieval"` or `25`. Use `c(...)` to request more than one. |
| `reference` | The category or number you’re comparing it with, such as `"baseline"` or `20`. This can be specific to your variable as well like `standard`. Use ` c(...)` to request more than one. |
| `measure` | `"odds_ratio"`, `"probability_ratio"`, or `"percentage_points"`. Use `c(...)` to request more than one. |
| `event` | What the model predicts, written as a verb phrase, such as `"pass the rubric"`. Defined by the user. |
| `at` | A named list of settings for the other predictors. If you omit it, categorical predictors use their first fitted levels. Supply values for any other numeric predictors in the model. |
| `type` | `"categorical"` for a comparison between categories or `"numeric"` for a comparison between two numbers. Defaults to `"categorical"`.  Use ` c(...)` to request more than one. |

