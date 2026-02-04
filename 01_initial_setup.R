# 1 - initial setup

# load package(s)
library(tidymodels)
library(tidyverse)
library(here)

# handle common conflicts
tidymodels_prefer()

# load data
life_exp <- read_rds("data/life_exp.rds") |> 
  janitor::clean_names() |> 
  mutate(status = factor(status))

# # Data checks ----
# # Outcome/target variable
ggplot(life_exp, aes(life_expectancy)) +
   geom_density()

# check missingness & look for extreme issues
naniar::miss_var_summary(life_exp)
skimr::skim_without_charts(life_exp)

################################################
# START HERE
# set seed
set.seed(2116)

# Initial split & folding ----

life_exp_split <- initial_split(data = life_exp, prop = .7, strata = life_expectancy) 

life_exp_training_data <- training(life_exp_split)
life_exp_testing_data <- testing(life_exp_split)


# write out objects


### check split proportions

# train size
nrow(life_exp_training_data)
# test size
nrow(life_exp_testing_data)
# proportion to check
round(nrow(life_exp_training_data) / nrow(life_exp), 2)

#### make recipe

life_recipe <- recipe(life_expectancy ~ ., data = life_exp_training_data) |>
  step_rm(country) |>
  step_dummy(all_nominal_predictors()) |>
  step_impute_median(all_numeric_predictors()) |>
  step_zv(all_predictors())

# looking recipe
life_recipe

# prep recipe for transformations
prepped_recipe <- prep(life_recipe)
baked_train <- bake(prepped_recipe, new_data = NULL)

# baked training data info
dim(baked_train)
names(baked_train)

# save for other scripts to load
save(life_exp_split, 
     life_exp_training_data, 
     life_exp_testing_data, 
     life_recipe, 
     file = "results/initial_setup.rda")
