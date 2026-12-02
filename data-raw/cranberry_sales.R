raw <- read.csv("data-raw/cranberry_sales_raw.csv")

cranberry_sales <- data.frame(
    year = raw$Year, state = raw$State, state.ANSI = raw$State.ANSI,
    value = as.numeric(gsub(",", "", raw$Value)),
    cv = as.numeric(raw$CV....)
)

usethis::use_data(cranberry_sales, overwrite = TRUE)
