library(tidyverse)
 read_csv("exercise.csv", skip = 4,
         comment = "#", 
         col_types = cols(fert = col_character(),
                          date = col_datetime(format = "%Y/%m/%d/%H/%M"),
                          yield = col_double()) )
vroom("exercise.csv")
