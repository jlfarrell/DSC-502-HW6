library(ggplot2)
library(dplyr)
library(tidyr)

load("house_prices.rda")

# convert date to correct format
house_prices$date <- as.Date(house_prices$date)

# 2(a) facet-wrapped line plot
p1 <- ggplot(house_prices, aes(x = date, y = house_price_index)) +
  geom_line() +
  facet_wrap(~ state) +
  scale_x_date(
    breaks = as.Date(c("1980-01-01", "2000-01-01", "2020-01-01")),
    labels = c("'80", "'00", "'20")
  ) +
  labs(
    title = "House Price Index Over Time by State",
    x = "Year",
    y = "House Price Index"
  ) +
  theme_minimal()

p1

# 2(b) reshape with gather()
house_reshaped <- gather(
  house_prices,
  key = "measure",
  value = "value",
  -date,
  -state,
  -house_price_perc
)

# check result
head(house_reshaped)
str(house_reshaped)

# 2(c) replicate graph with two lines
p2 <- ggplot(house_reshaped, aes(x = date, y = value, color = measure)) +
  geom_line() +
  facet_wrap(~ state) +
  scale_x_date(
    breaks = as.Date(c("1980-01-01", "2000-01-01", "2020-01-01")),
    labels = c("'80", "'00", "'20")
  ) +
  labs(
    title = "House Price Index and Unemployment Percentage Over Time by State",
    x = "Year",
    y = "Value",
    color = "Measure"
  ) +
  theme_minimal()

p2