library(tidyverse)
mpg
data <- mpg
ggplot(mpg, aes(x = displ, y = hwy, shape = class)) + geom_point()
