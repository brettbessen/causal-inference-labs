
library(pacman)
p_load(tidyverse, ggplot2, marginaleffects, stargazer)

# Read in the LAPOP colombia data 
dat <- readRDS("col_dat_save.rds")

# Recall our earlier model 
reg1 <- lm(immig ~ tx, dat)

# results:
stargazer(reg1, 
          type = "text", 
          digits = 2)

# Now estimate an interaction 
# Does tx depend on ideology? 
reg2 <- lm(immig ~ tx * lr, dat)

# results
stargazer(reg1, reg2, 
          type = "text", 
          digits = 2)

# effect of venezuelan among right  
0.29 + (-0.32) 

# plot predictions (using marginaleffects package)
plot_predictions(reg2, condition = c("tx", "lr")) +
  labs(title = "Bothered by an...", 
       x = "Treatment Assignment", 
       y = "Group Mean") +
  theme_classic() +
  theme(legend.title = element_blank()) 


# use a continous measure of ideology
reg3 <- lm(immig ~ tx * lr_ideology, dat)

plot_slopes(reg3, 
            variables = "tx", 
            condition = "lr_ideology") +
  geom_hline(yintercept = 0, linetype = "dashed", color = "red") +
  labs(x = "Ideology", title = "Effects Conditional on Ideology") +
  theme_minimal()


# control for possible confounds (Kam and Trussler 2016)
reg3 <- lm(immig ~ tx * lr_ideology + tx * gender +
             tx * urban_rural, dat)


stargazer(reg1, reg2, reg3, 
          type = "text")






