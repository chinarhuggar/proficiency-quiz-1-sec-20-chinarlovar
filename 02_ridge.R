# ridge regression model for life expectancy prediction

# libraries
library(tidyverse)
library(tidymodels)
library(glmnet)

# handle common conflicts
tidymodels_prefer()

# set seed
set.seed(2116)

# load data
load("results/initial_setup.rda")

# ridge regression w penalty = 0.5
ridge_spec <- linear_reg(penalty = 0.5, mixture = 0) |>
  set_engine("glmnet") |>
  set_mode("regression")

# make wflow 

ridge_workflow <- workflow() |>
  add_recipe(life_recipe) |>
  add_model(ridge_spec)

# check w flow
ridge_workflow

# fit model

ridge_fit <- fit(ridge_workflow, data = life_exp_training_data)

# check the fitted model
ridge_fit

# coefficients
ridge_fit |>
  extract_fit_parsnip() |>
  tidy() |>
  print(n = Inf)

# save model
save(ridge_fit, ridge_workflow, 
     file = "results/models/ridge_fit.rda")