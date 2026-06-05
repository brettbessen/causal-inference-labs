library(pwr)
library(ggplot2)
library(tidyverse)

# Estimate effect size --------------------

# Effect size
# d = (mean_a - mean_b)/pooled sd

# Use my ecu data to get a sense of effect size
ecu_dat <- readRDS("exp_data_clean.Rds")

ecu_dat %>% 
  select(pop, close)


# Look at control versus populism condition
sds <- ecu_dat %>% 
  filter(pop %in% c("none", "full_pop")) %>% 
  group_by(pop) %>% 
  summarise(mean = mean(close, na.rm = T), 
            sd = sd(close, na.rm =T),
            var = var(close, na.rm = T),
            obs = n()) 

# Look at the stats by group
sds

# pooled sd: sqrt(((n_1 - 1) * s_1^2 + (n_2 - 1) * s_2^2) / (n_1 + n_2 - 2))

# calculate the poopled sd
pooled_sd <-  sqrt((1032*1.13^2 + 1031*1.17^2)/(1033 + 1032 - 2))
pooled_sd

# Means by group
group_means <- ecu_dat %>% 
  filter(pop %in% c("none", "full_pop")) %>% 
  group_by(pop) %>% 
  summarise(mu_bar = mean(close, na.rm = T)) %>% 
  pull(mu_bar)

# The effect size
diff(group_means)
diff(group_means)/pooled_sd

# Power Analysis --------------------------

# let's just look at difference in means, comparing groups
cohen.ES(test = "t", size = "small")
cohen.ES(test = "t", size = "medium")

# Simple power analysis 
pwr.t.test(n = 300,
             d = .2, 
             alternative = "greater")


# Power by different sample and effect sizes

# with various sample sizes
n <- seq(50, 500, by = 10)

# and effect sizes
d <- c(.15, .20, .25, .30)

# save the results to this df
df <- data.frame(matrix(nrow = length(n) * length(d), ncol = 3))
colnames(df) <- c("n", "d", "power")

r <- 1 # row index

for (i in 1:length(n)) { # loop over sample sizes 
  for (m in 1:length(d)) { # loop over effect sizes 
  
  power_n <- pwr.t.test(n = n[i], # sample size
                      d = d[m],   # effect size
                      type = "two.sample", # two sample
                      sig.level = 0.05,    # sig. level = .05
                      alternative = "greater") # one tailed
  

  df[r, "n"] <- n[i] # save n
  df[r, "d"] <- d[m] # save effect size
  df[r, "power"] <- power_n[["power"]] # save power
  
  r <- r + 1
  
  }}


# Label the effect size
df <- df %>% 
  mutate(effect_size = as_factor(d))

# Caption: 
title <- "sample size and power \none-sided t-test, alpha = .05"

# Plot 
ggplot(df, aes(x = n, 
               y = power,
               color = effect_size, 
               fill_effect_size)) +
  geom_point() +
  geom_line() +
  labs(title = title) +
  theme_classic()




