p <- ggplot(mpg, aes(displ, hwy))
p1 <- p + geom_point()
p2 <- p + geom_point(aes(color = class))
p3 <- p + geom_point(aes(color = class)) + geom_smooth(aes(color = class))
p4 <- p + geom_point() + geom_smooth() + facet_wrap(~class)




late_flights |> select(flights, ( (month == 1 | month == 2 ) & dep_delay >= 10 ) )
flights |> arrange(desc(dep_delay))
flights |> arrange(dep_delay)
flights |> mutate(speed = distance / airtime)
flights |> select(year, month, day, dep_delay, arr_delay)