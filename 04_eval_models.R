# make predictions and compute RMSE for both models

# libraries
library(tidyverse)
library(tidymodels)

# handle common conflicts
tidymodels_prefer()

# load data and things
load("results/initial_setup.rda")
load("results/models/ridge_fit.rda")
load("results/models/rf_fit.rda")

# make pred and compute RMSE

# Ridge Regression predictions
ridge_predictions <- predict(ridge_fit, new_data = life_exp_testing_data) |>
  bind_cols(life_exp_testing_data |> select(life_expectancy))

# Random Forest predictions
rf_predictions <- predict(rf_fit, new_data = life_exp_testing_data) |>
  bind_cols(life_exp_testing_data |> select(life_expectancy)) 

# calc RMSE for Ridge Regression

ridge_rmse <- ridge_predictions |>
  rmse(truth = life_expectancy, estimate = .pred)

# calc RMSE for Random Forest
rf_rmse <- rf_predictions |>
  rmse(truth = life_expectancy, estimate = .pred)

#### RMSE results

# ridge RMSE

round(ridge_rmse$.estimate, 4)

# Random Forest RMSE

round(rf_rmse$.estimate, 4)

# determine best model 

# random forest has lower RMSE so it seems to be the better model 

# save evaluation results

best_fit <- rf_fit
evaluation_results <- tibble(
  model = c("Ridge Regression", "Random Forest"),
  rmse = c(ridge_rmse$.estimate, rf_rmse$.estimate)
)

save(ridge_predictions, rf_predictions, 
     ridge_rmse, rf_rmse,
     evaluation_results,
     file = "results/evaluation_results.rda")