
# Question 1  -------------------------------------------------------------



p <- ggplot(insurance, aes(bmi, charges))

p |> geom_point(aes(color = "orange"))
p |> geom_point(aes(color = smoker))

p |> geom_point(aes(color = smoker)) |> geom_smooth(aes(color = smoker, group = smoker))




p |> geom_point(aes(color = age)) |> facet_wrap(~smoker)


# Question 2 --------------------------------------------------------------

filter(hiv_dat, Country == "Canada")


N_America_dat |> filter(hiv_dat, (Country == "Canada" | Country == "America" | Country == "Mexico"))


N_America_dat <- mutate(N_America_dat, prev1000 = prevalance / 10 )



ggplot(N_America_dat, aes(year, prev1000)) + geom_line(aes(color = Country))




ggplot(hiv_dat, aes(year, prevelance, group = Country)) + 
  geom_line(aes(color = "grey",alpha = 0.3))+
  geom_line(data = N_America_dat, aes(color = "red"))


hiv_dat |>
  group_by(Country) |>
  summarize(avg_prev = mean(prevalence, na.rm = TRUE))


select(hiv_raw, -(1979:1989))









