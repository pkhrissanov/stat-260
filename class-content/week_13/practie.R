library(stringr)
our_words <- c("yellow", "hello", "ye", "yell")
str_extract_all(our_words, "^ye{4}")


exam_info <- class(){
  
  
  
}


exam_info <- list(semester = "Fall2024", day = "Sunday", start = hm("15:30"), end = hm("18:30"))

class(exam_info) <- "Fall2022exam"

diff.exam_info <- function(d) {
  return(as.durantion(x$end - x$start))

}


y <- 1
my_fun <- function(x = 2) {
  x + y
}
my_fun(3)
my_fun()


dfiles |> map(read_rename_csv) |> 
  bind_rows(.id="study") |>
  mutate(study = as.factor(study)) |>
  ggplot(aes(x = x, y=y, color = study)) + geom_point()


data <- read_csv("billboard.csv")  

bboard <- bboard |> filter(-time, -genre, -date.entered, -date.peaked) |> rename(artist.inverted = artist)


bboard <- bboard |> pivot_longer(cols("week1st.week": "week76th.week"), names_to= "weeks", values_to = "ranks", values_drop_na=TRUE)


bboard <- bboard |> mutate(weeks = parse_number(week))  
  
