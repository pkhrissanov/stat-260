library(gapminder)
library(dplyr)
library(nycflights13)
head(flights)


gapminder <- mutate(gapminder, log10GdpPercap = log10(gdpPercap))


#this makes a object gm07, where we take the data from gapminder data set, and only 
#letting through anything where year is == 2007
gm07 <- filter(gapminder, year == 2007)

jan13 <- filter(flights, month == 1 & dep_delay > 1)

janorfeb <- filter(flights, month == 1  | month == 2)

janorfebdelay <- filter(flights, (month == 1  | month == 2) & dep_delay >= 1)

head(airlines, 20)

airlines <- c("DL", "AA", "UA")


specifcfligts <- filter(flights, carrier %in% airlines)

nodepart <- filter(flights, month == 1 & is.na(dep_delay) == TRUE )




library(tidyverse)
data(mpg)

arrange(mpg, desc(cyl), displ)

distinct(flights, origin, dest)


select(flights, contains("dep"), contains("arr"))

