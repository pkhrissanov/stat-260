library(tidyverse)
library(nycflights13)


#old version, out of data
dd <- data.frame(x = c(NA, 10, 1), y = c("one", "two", "three"))
dd

#new way, nice features. gives info about collumn data 
tt <- tibble(x = c(NA, 10, 1), y = c("one", "two", "three"))
tt

#can make tibbles into data frames, tibbles are good for when to visualize data (only ten rows, however many collumns can fit on screen)
as.data.frame(flights)

myd <- data.frame(cat = c("whiskers", "paws", "tail"), dog = c("rusty", NA, "bark"), mouse = c(1, 2, 3))
myd

myt <- tibble(cat = c("whiskers", "paws", "tail"), dog = c("rusty", NA, "bark"), mouse = c(1, 2, 3))
myt
names(myd)
names(myt)
  

a1 <- c("cat", "dog", "bird", "fish")
a2 <- c("cat", "tiger")

myd[,names(myd) %in% a1]
myd[,names(myd) %in% a2]

myt[,names(myt) %in% a1]
myt[,names(myt) %in% a2]



#tibbles were always return tibbles.
#data frames could return vectors and other data frames. inconsistent 
#in general, use tibbles, as they are more consistent and will return stuff you always expect. also will be able to use other tidyverse functions. 




#have other versions, best to use this rather than read.csv
hiv <- read_csv("labs/lab_02/HIVprev.csv")

#chicken example
# IDCeggs
# 22C2
# 33C1 
#delimeter is C. 

chickens <- read_delim(chickens, delim = "C")


read_csv("class-content/week_05/lec04exfile.csv", skip = 2, comment = "#")



dat <- read_csv("class-content/week_05/lec04exfile.csv",
                skip = 2, comment = "#",
                col_types = cols(
                  A = col_integer(),
                  B = col_double(),
                  C = col_date(format = "%Y-%m-%d")
                )
)
str(dat$A)


data <- tibble(fert = c("F1A2", "F1A1", "F2A2", "F2A1"), date = "2018/04/01/12/30", "2018/04/02/12/00", "2018/04/01/12/45", "2018/04/02/12/00",
               yield = c())
fert,date,yield
F1A2,2018/04/01/12/30,22.56
F1A1,2018/04/02/12/00,26.06
F2A2,2018/04/01/12/45,32.03
F2A1,2018/04/02/12/00,33.21





