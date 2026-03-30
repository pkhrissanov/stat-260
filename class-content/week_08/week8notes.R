library(tidyverse)
library(stringr)

responses <- tibble(
  major = c("stat", "Statistics", "STAT", "stats", "Statistical Science")
)

dates <- tibble(
  date = c("2025-01-04", "Jan 4 2025", "04/01/2025")
)

#coutning how many characters are in a string
mystrings <- c(
  "one fish", "two fish",
  "red fish", "blue fish"
)
str_length(mystrings)

#combining strings
str_c(mystrings[1], mystrings[2]) #no seperation 
str_c(mystrings[1], mystrings[2], sep = ", ") #how to specify "space" between strings
str_c(mystrings[1], NA, sep = ", ") #will result in NA
str_c(mystrings[1], str_replace_na(NA), sep = ", ") #will replace the NA value with "NA" string 
str_c(mystrings, collapse = ", ")

#subsetting strings 
str_sub(mystrings, 1, 3) #will return characters 1 2 3 
str_sub(mystrings, -4, -1) # negative means back from end
str_sub(mystrings, 1, 10000) #will return characters 1 2 3 .... 10000
str_sub(mystrings, 9, 10000)


demog <- c("new_sp_f014", "new_sp_m1524", "new_sp_mu")
sub <- str_sub(demog, 8, 12)

new_sub <- str_sub(demog, 8, 12) 
str_c(demog,collapse = "+")
new_sub  

pattern <- "red"
str_detect(mystrings, pattern)
mystrings[str_detect(mystrings, pattern)] 
pattern <- "fish"
str_detect(mystrings, pattern)



Seuss <- str_c(mystrings, collapse = ", ")
Seuss
str_locate(Seuss, pattern) #finds the first instance of "fish"
str_locate_all(Seuss, pattern) #finds all instances of fish 

str_replace(Seuss, "fish", "bird") # replace first occurance
str_replace_all(Seuss, "fish", "bird") # replace all
str_replace_all(Seuss, c("one" = "1", "two" = "2")) # multiple replacements



#how to find something that follows a specific pattern 
#dots are any value 
pattern <- "p.n"
mystrings <- c("pineapple", "apple", "pen")
str_detect(mystrings, pattern)



pattern2 <- "3.40"
mystrings2 <- c("33.40", "3340")
str_detect(mystrings2, pattern2)
pattern2 <- "3\\.40"
str_detect(mystrings2, pattern2)



pattern <- "\\\\"

exstring <- c("$55.30", "$22.43")
str_replace(exstring, pattern, ",")



files <- c("C:\\Users\\me\\Documents\\data.csv", 
           "C:\\Users\\me\\Desktop\\figure.png")
str_replace_all(files, pattern, "/")

mystrings <- c("fed", "feed", "food", "feeeeeeed", "bed", "beeeeed")
str_extract(mystrings, "[^e]ed$")

words <- c("running", "walking", "jumping", "thing", "anything")

str_extract("sitting" , ".*[^t][^h]ing$")













