# short lowerd case words seperated by  _ for variable names
# for <-, make sure to add spaces before and after. same thing for operators expect ^
# space before (but not after)
# next later/fucntion on new lines
# same idea for gg plot.


# ctrl +shift + R to create sections

# Week 5 notes -----------------------------------------------------------


table1


table2



table4a
table4b

table4a |>
  pivot_longer(
    cols = c(`1999`, `2000`),
    names_to = "year",
    values_to = "cases"
  )



table4b |>
  pivot_longer(
    cols = c('1999', '2000'),
    names_to = "year",
    values_to = "population"
  )


table4a |> mutate(population = table4b$population)





billboard |> pivot_longer(
  cols = (wk1:wk76),
  names_to = "weeks",
  values_to = "ranking",
  values_drop_na = TRUE
) |> mutate(week = parse_number(weeks)) |> # replace wk1 with 1, etc.
  arrange(artist, track, week) # sorting by artist, track, week



tidy_billboard <- billboard |>
  pivot_longer(
    cols = wk1:wk76,
    names_to = "week",
    values_to = "rank",
    values_drop_na = TRUE
  ) |>
  mutate(week = parse_number(week)) |> # replace wk1 with 1, etc.
  arrange(artist, track, week) # sorting by artist, track, week


tidy_billboard |>
  ggplot(aes(week, rank, group = track)) +
  geom_line(alpha = 0.25) +
  scale_y_reverse()


table2 |>
  pivot_wider(
    names_from = type,
    values_from = count
  )


table1 |> 
  select(country, year, cases)|>
  pivot_wider(
    names_from = country,
    values_from = cases
  )




# Case Study --------------------------------------------------------------

tb <- read_csv("tb.csv")
head(tb)


names(tb)[1:10]

tb_mod <- select(
  tb, -new_sp, -contains("04"), -contains("514"),
  -new_sp_mu, -new_sp_fu
)
head(tb_mod)

tb_longer <- tb_mod |>
  pivot_longer(c(new_sp_m014:new_sp_f65),
               names_to = "demog",
               values_to = "count",
               values_drop_na = TRUE
  )

maxlen <- max(nchar(tb_longer$demog))
tb_final <- tb_longer |>
  mutate(demog = substr(demog, 8, maxlen)) |>
  separate(demog, into = c("gender", "agecat"), sep = 1)
## don't worry if don't understand this code
head(tb_final)














