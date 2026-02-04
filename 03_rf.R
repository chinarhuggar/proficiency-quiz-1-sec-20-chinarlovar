# Random Forest model 

# libraries
library(tidyverse)
library(tidymodels)
library(ranger)

# handle common conflicts
tidymodels_prefer()

# set seed
set.seed(9845)

# load data
load("results/initial_setup.rda")

# define rf model

# trees = 300, min_n = 2, mtry = 8
rf_spec <- rand_forest(trees = 300, min_n = 2, mtry = 8) |>
  set_engine("ranger") |>
  set_mode("regression")

# make workflow 

rf_workflow <- workflow() |> 
  add_recipe(life_recipe) |>
  add_model(rf_spec)

# verify wflow

rf_workflow

# fit to model

rf_fit <- fit(rf_workflow, data = life_exp_training_data)

# check fit model

rf_fit

# save rf model

save(rf_fit, rf_workflow, file = "results/models/rf_fit.rda")
