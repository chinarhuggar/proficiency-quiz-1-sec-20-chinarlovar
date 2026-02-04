# make Figure 1 plot

# libraries 

library(tidyverse)
library(tidymodels)

# load evaluation results

load("results/initial_setup.rda")
load("results/models/rf_fit.rda")
load("results/evaluation_results.rda")

#### making plot

# create the plot

plot <- ggplot(rf_predictions, 
                   aes(x = life_expectancy, y = .pred)) +
  geom_point(alpha = 0.5) +
  geom_abline(intercept = 0, slope = 1, linetype = "dashed") +
  coord_fixed(ratio = 1) +
  labs(
    x = "Actual life expectancy",
    y = "Predicted life expectancy"
  ) +
  theme_minimal() 

plot

ggsave(filename = "results/figures/plot.png",
       plot = plot,
       width = 9,
       height = 9,
       dpi = 300
       )