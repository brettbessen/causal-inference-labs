

set.seed(1234)

# Generate some data --------------------------------

# Population of 1 million
population <- runif(1000000, min = 0, max = 100) #the underlying population 

hist(population)
mu <- mean(population) #true mean (we usually never observe this) 


# Now, we'll simulate taking many samples from the population 

reps <- 1000 # how many samples we'll take
sample_size <- 100 # what size sizes
sample_means <- vector(length = reps) #empty vector to store the sample means

# Run our loop to take 1000 samples
for (i in 1:reps) {
  
  x <- sample(population, size = sample_size) #take a sample from the population
  
  sample_means[i] <- mean(x)
  
}

plot(density(sample_means))

hist(sample_means, breaks = 30)
abline(v=mu, col = "red", cex = 3)


# What happens if we decrease the sample size? If we decrease it? 

# What about if we change the shape of the population distribution?

# We normally only take one sample. What are the chance of getting a sample more
#more than 2 standard deviations from the population mean?

# ------------------------------------------------------------------#


# Let's draw one sample and create confidence intervals 


# One sample from the population
sample1 <- sample(population, 100) # one sample of size 100

# Sample mean
mean1 <- mean(sample1)

# standard error
se1 <- sd(sample1)/sqrt(length(sample1))

# upper ci
mean1 + (2*se1)

# lower ci 
mean1 - (2*se1)

qt(.975, df = 100*100)
