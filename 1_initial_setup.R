# 1 - initial setup

# load package(s)
library(tidymodels)
library(tidyverse)
library(here)

# handle common conflicts
tidymodels_prefer()

# load data
life_exp <- read_rds(here("proficiency_quiz_1/2026_v1/data/life_exp.rds")) |> 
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


# Initial split & folding ----


# write out objects

