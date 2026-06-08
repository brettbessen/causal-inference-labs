library(pacman)
p_load(texreg, marginaleffects)

list.files()

dat <- read.csv("anes_clean.csv")

colnames(dat)

biden_model <-  lm(ft_biden ~ ft_democrat, data = dat)

summary(biden_model)

head(dat)
tail(dat)

ggplot(dat, aes(x = ft_democrat, y = ft_biden)) +
  geom_jitter(width = .3, alpha = .5)






