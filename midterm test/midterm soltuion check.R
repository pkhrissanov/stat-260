

#q1f ascii and alphanumeric are the same. 



#q1e facet grid results in one row. 

library(tidyhydat)
rivers <- hy_stations() |>
  select(name = STATION_NAME,
         prov = PROV_TERR_STATE_LOC,
         status = HYD_STATUS,
         drain_area = DRAINAGE_AREA_GROSS,
         lat = LATITUDE, long = LONGITUDE) |>
  mutate(log_drain = log(drain_area)) |>
  filter(prov %in% c("AB", "BC", "MB", "NB", "NL", "NS",
                     "NT", "NU", "ON", "PE",
                     "QC", "SK", "YT"))
rivers <- as_tibble(as.data.frame(rivers)) |>
  drop_na(status)

rivers_west <- rivers |> filter(prov == "BC" | prov == "AB" | prov == "SK" | prov == "MB")

ggplot(rivers_west, aes(lat, log_drain)) + geom_point() + geom_smooth() + facet_grid(.~prov)







library(OlympicRshiny)
Olympic_tidy <- Olympic |> select(-NOC, -Games, -Event)

winter_olympics <- Olympic_tidy |> filter(Year > 2000 & Season == "Winter")
winter <- winter_olympics |> select( -Season, - City)
winter
unique(winter$Medal)
  winter_medal <- drop_na(winter, Medal)
winter_medal
unique(winter_medal$Medal)
  

  






