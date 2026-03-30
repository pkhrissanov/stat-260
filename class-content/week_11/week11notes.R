library(tidyverse)


append1 <- function(thing){
  
  x <- NULL
  for(i in 1:thing){
    c(x,i)
  }
  x

}

system.time({
  x <- append1(10000000)
})

system.time({
  x <- 1:10000000
})


avec <- c(38, 165, 176)
lvec <- list(38, 165, 176, c("brown", "medium"))

lvec[[2]]
lvec[c(2,3)]
lvec[[4]][1]

as.vector(lvec)

safe_mean <- function(x) {
  if (!is.numeric(x)) {
    stop("Input must be numeric.")
  }
  
  mean(x, na.rm = TRUE)
}

safe_mean(c("a", 1, 2))


class_list <- list(class_day = "Thursday", class_start="10:30AM", class_end = "12:20PM", final_exam = "2026/4/18 8:30 AM", textbook = "R for Data Science")
class_list

class(class_list) <- "SFUcourse"

diff.SFUcourse <- function(c){
  as.Date(c$class_start
  
  
  
}
