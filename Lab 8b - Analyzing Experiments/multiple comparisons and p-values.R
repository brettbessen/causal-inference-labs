
set.seed(45315) # set seed

# vector for results
p_values <- c() 

# conduct 20 hypothesis tests
for (i in 1:20) {

  # the means are set to be identical   
  y_0 <-  rnorm(n = 100, mean = 0, sd = 1) # group 1
  y_1 <-  rnorm(n = 100, mean = 0, sd = 1) # group 2
  
  compare <- t.test(y_0, y_1) # t-test 
  p <- compare[["p.value"]] # grab the p-value 
  
  p_values <- c(p_values, p) # save o values to our vector
  
}

round(p_values, 2) # our p-values

hist(p_values) # histogram of p-values

# We can correct the p-values
p.adjust(p_values, method = "bonferroni")

# What happens when we change the sample size, etc? 



