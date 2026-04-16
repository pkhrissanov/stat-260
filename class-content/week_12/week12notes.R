library(tidyverse)

set.seed(1014)
df <- tibble(
  a = rnorm(10),
  b = rnorm(10),
  c = rnorm(10),
  d = rnorm(10)
)

df |> summarize(
  n = n(),
  a = median(a),
  b = median(b),
  c = median(c),
  d = median(d),
)

df |> summarize(
  n = n(),
  across(a:d, median),
)


# Exersice 3 not working..... ---------------------------------------------


set.seed(42)
n <- 100; x1 <- rnorm(n); x2 <- rnorm(n)
y1 <- x1 + rnorm(n, sd = .5)
y2 <- x1 + x2 + rnorm(n, sd = .5)
y3 <- x2 + rnorm(n, sd = .5)
y4 <- rnorm(n, sd = .5)
rr <- list(
  fit1 = lm(y1 ~ x1 + x2),
  fit2 = lm(y2 ~ x1 + x2),
  fit3 = lm(y3 ~ x1 + x2),
  fit4 = lm(y4 ~ x1 + x2)
)
coef(rr$fit1)

class(rr) <- "lm_vec"

coef.lmvec <- function(rr){
  lapply(rr,coef)
}

coef(rr)








betahat <- vector("double", length(rr))
for (i in seq_along(rr)) {
  betahat[i] <- coef(rr[[i]])["x1"]
}
betahat


means <- seq.int(1000)
set.seed(123)
system.time({
  output <- double()
  for (i in seq_along(means)) {
    n <- sample(100, 1)
    output <- c(output, rnorm(n, means[[i]]))
  }
})


df1 <- data.frame(
  id = 1:3,
  x = c(10, 20, 30)
)
df2 <- data.frame(
  id = 4:6,
  x = c(40, 50, 60)
)
df_new <- list(df1 = df1, df2 = df2)
  
  
  
  
  

  
  
  
  
  # bind_cols(); recall that the length(means) = 1000
out <- vector("list", length(means))
n <- 100
for (i in seq_along(means)) {
  out[[i]] <- rnorm(n, means[[i]])
}
out <- bind_cols(out)
dim(out)


dim(nycflights13::flights)[2]
storage <- vector(mode = "numeric", length = dim(nycflights13::flights)[2])
storage
for(i in seq_along(nycflights13::flights)[2]){
  storage[i] <- mode(nycflights13::flights[i])
  
  
}
storage

library(tidyverse)
x <- list(
  c(1,2),
  c(1,2,3),
  c(3,1)
)
map(x, sort)
map_dbl(x, sort)

data <- nycflights13::flights
map_chr(data, mode)
map(data, summary)




map_dbl




















