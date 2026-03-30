`library(tidyverse)
library(forcats) ## part of tidyverse
library(lubridate) ## part of tidyverse
library(nycflights13)
#what are factors?
#name to represent categorical variables

#foracts allows us to manipulate factors more easily 

#factors are character vectors with a fixed set of levels

majors <- c("data", "stat", "math", "stat", "data")
majors
majors_fct <- factor(c("data", "stat", "math", "stat", "data"))
majors_fct

majors_fct_2 <- factor(c("data", "stat", "math", "stat", "data"),
                       levels = c("stat", "math", "data"))
majors_fct_2



# sorts the levels by alphanumerc=ic --------------------------------------
x1 <- c("dog", "cat", "mouse")
x2 <- factor(x1)
x2

x1 <- c(3, 4, 1)
x2 <- factor(x1)
x2

x1 <- c(TRUE, FALSE, TRUE)
x2 <- factor(x1)
x2


x2 <- factor(x1, levels = c("mouse", "cat", "dog"))
str(x2)

x <- factor(c("hello", "20", "30"))
as.numeric(x)

x1
ll <- c("cat", "dog", "horse", "mouse")
factor(x1, levels = ll)

ll <- ll[1:2]
factor(x1, levels = ll)

hui <- read_csv("HUI.csv.gz", col_types = cols(
  GEO_PRV = col_factor(), # province
  GEOGCMA2 = col_factor(), # urban/rural
  DHHGAGE = col_factor(), # age categories
  DHH_SEX = col_factor(), # sex
  HUIDCOG = col_factor(), # cognitive score
  HUIGDEX = col_factor(), # dexterity score
  HUIDEMO = col_factor(), # emotional
  HUIGHER = col_factor(), # hearing
  HUIDHSI = col_double(), # index variable
  HUIGMOB = col_factor(), # mobility
  HUIGSPE = col_factor(), # speech trouble
  HUIGVIS = col_factor(), # vision
  WTS_M = col_double() # sampling weights
))
head(hui)

hui |>
  group_by(GEO_PRV) |>
  summarize(mean = weighted.mean(HUIDHSI, WTS_M, na.rm = TRUE)) |>
  ggplot(aes(x = mean, y = GEO_PRV)) +
  geom_point()

hui |>
  group_by(GEO_PRV) |>
  summarize(mean = weighted.mean(HUIDHSI, WTS_M, na.rm = TRUE)) |>
  ggplot(aes(x = mean, y = fct_reorder(GEO_PRV, mean))) +
  geom_point()

WtoE <- c(
  "BC", "AB", "SASK", "MB", "ONT", "QUE",
  "NB", "PEI", "NS", "NFLD & LAB."
)
hui |>
  group_by(GEO_PRV) |>
  summarize(mean = weighted.mean(HUIDHSI, WTS_M, na.rm = TRUE)) |>
  ggplot(aes(x = fct_relevel(GEO_PRV, WtoE), y = mean)) +
  geom_point()

ggplot(hui, aes(x = fct_infreq(GEO_PRV))) +
  geom_bar()

hui |> 
  mutate(GEO_PRV = GEO_PRV |> fct_infreq() |> fct_rev()) |> 
  ggplot(aes(x = GEO_PRV)) +
  geom_bar()

hui <- hui |>
  mutate(GEO_PRV = fct_recode(GEO_PRV,
                              "British Columbia" = "BC",
                              "Alberta" = "AB",
                              "Saskatchewan" = "SASK",
                              "Manitoba" = "MB",
                              "Ontario" = "ONT",
                              "Québec" = "QUE",
                              "New Brunswick" = "NB",
                              "Prince Edward Island" = "PEI",
                              "Nova Scotia" = "NS",
                              "Newfoundland & Labrador" = "NFLD & LAB."
  ))

hui |>
  group_by(GEO_PRV) |>
  summarize(mean = weighted.mean(HUIDHSI, WTS_M, na.rm = TRUE)) |>
  ggplot(aes(x = mean, y = fct_reorder(GEO_PRV, mean))) +
  geom_point()

hui|> summarise(GEO_PRV, HUIDCOG)

hui <- hui |>
  mutate(HUIDCOG = fct_recode(HUIDCOG,
                              "good memory, clear thinking" = "COG. ATT. LEVE 1",
                              "good memory, some difficulty thinking" = "COG. ATT. LEVE 2",
                              "somewhat forgetful, clear thinking" = "COG. ATT. LEVE 3",
                              "somewhat forgetful, some difficulty thinking" = "COG. ATT. LEVE 4",
                              "very forgetful, great difficulty thinking" = "COG. ATT. LEVE 5",
                              "unable to remember, unable to think" = "COG. ATT. LEVE 6",
                      
  ))
head(hui)

hui |> group_by(HUIDCOG) |> 
  mutate(wtd.n = sum(WTS_M)) |>
  ggplot(aes(y = HUIDCOG, x = log10(wtd.n))) + geom_point()


hui |> group_by(HUIDCOG) |> mutate(wtd.n = sum(WTS_M)) |>
  ggplot(aes(y = fct_reorder(HUIDCOG, wtd.n), x = log10(wtd.n))) + geom_point()

library(tidverse)
hui |> 
  mutate(HUIDCOG = fct_recode(HUIDCOG,
                              "good memory" = "good memory, clear thinking",
                              "good memory" = "good memory, some difficulty thinking",
                              "somewhat forgetful" = "somewhat forgetful, clear thinking",
                              "somewhat forgetful" = "somewhat forgetful, some difficulty thinking",
                              "very forgetful" = "very forgetful, great difficulty thinking",
                              "unable to remember" = "unable to remember, unable to think",
                              
  )) |> group_by(HUIDCOG) |> mutate(wtd.n = sum(WTS_M)) |>
  ggplot(aes(y = fct_reorder(HUIDCOG, wtd.n), x = log10(wtd.n))) + geom_point()

# dates -------------------------------------------------------------------

ymd("19-09-01")
ymd("20190901")
ymd("2019September01")
mdy("09-01-2019")
mdy("09012019")
mdy("Sep 1, 2019")
ymd_hm("19-09-01 2:00")



yvr <- read_csv("weatherYVROct2019.csv") |>
  select("Date/Time", Year, Month, Day, Time, "Temp (C)")
yvr

yvrdt <- yvr |>
  mutate(
    datetime =
      make_datetime(Year, Month, Day, hour(Time), minute(Time),
                    tz = "America/Vancouver"
      )
  ) |>
  select(`Date/Time`, datetime)
print(yvrdt, n = 3)

(ymd_hms("20191029 01:01:00") - ymd_hms("20191028 01:00:00"))
as.duration(ymd_hms("20191028 01:01:00") - ymd_hms("20191028 01:00:00"))


yvrdt |>
  mutate(
    diff = datetime - mean(datetime),
    diffsec = as.duration(datetime - mean(datetime))
  ) |>
  summarize(sd = sd(diff), sd2 = sd(diffsec))

yvrdt |> mutate(isequal = (Date/Time`` == datetime))
as.duration(sd(yvrdt$datetime))
yvr
























