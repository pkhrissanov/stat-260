library(tidyverse)
library(nycflights13)
# Example from http://www.itl.nist.gov/div897/ctg/dm/sql_examples.htm
station <- read_csv("station.csv", col_types = cols(ID = col_integer()))
stats <- read_csv("stats.csv", col_types = cols(ID = col_integer()))
# The above path should be to where the file is located on your machine


station
stats
colnames(airports)
colnames(weather)
unique(colnames(airports))

flights |> select(year, month, day, flight, tailnum) |> mutate(id = row_number()) |> count(id) |> filter(n > 1)




#primary key gets copy pasted into each foreign key point. 
#primary key is like backround info for the foreign key   

stats |> left_join(station)




flights2 <- flights |>
  select(year:day, hour, origin, dest, tailnum, carrier)
flights2

flights2 |> left_join(weather)

#tailnum is the primary key from planes. 
flights2 |> left_join(planes, by = "tailnum")


#how to specify what is the joining by.
flights2 |> left_join(airports, by = c("dest" = "faa"))


print(stats, n = 3)
print(station, n = 3)

stats <- stats |> rename(station = ID)

stats |> left_join(station, by = c("station" = "ID" ))



top_dest <- flights2 |>
  count(dest, sort = TRUE) |>
  head(n = 10)
print(top_dest, n = 4)

flights2 |>
  filter(dest %in% top_dest$dest) |>
  print(n = 4)



#come back to this 






top_dep_delay <- flights |> group_by(year, month, day) |> summarize(tot_delay = sum(dep_delay, na.rm = TRUE)) |> arrange(desc(tot_delay)) |> head(n = 3)
top_dep_delay |> filter(year == 2013, day == 1, month == 7)
flights |> semi_join(top_dep_delay)



tb <- read_csv("tb.csv") |>
  select(
    -new_sp, -contains("04"), -contains("514"),
    -new_sp_mu, -new_sp_fu
  ) |>
  pivot_longer(new_sp_m014:new_sp_f65,
               names_to = "demog", values_to = "count"
  ) |>
  mutate(demog = substr(demog, 8, 12)) |>
  separate(demog, into = c("gender", "agecat"), sep = 1)

tb2 <- tb |>
  pivot_wider(names_from = gender, values_from = count) |>
  mutate(count = m + f) |>
  select(-m, -f) |>
  filter(!is.na(iso2))
tb2
library(maps) # install.packages("maps") first
ww <- as_tibble(map_data("world")) |>
  mutate(iso2 = iso.alpha(region))
ww

tbchild00 <- tb2 |>
  filter(agecat == "014", year == 2000) |>
  select(iso2, count)
wwchild00 <- ww |> left_join(tbchild00)
wwchild00


ggplot(wwchild00, aes(
  x = long, y = lat, fill = log(count + 1),
  group = group
)) +
  geom_polygon() +
  coord_quickmap()














