library(tidyverse)

# Create a date vector: October 2023 to September 2024 (12 months)
dates <- seq(as.Date("2023-10-01"), as.Date("2024-09-01"), by = "month")

# Format dates as "MM-YYYY" strings for URL construction
date_strings <- format(dates, "%m-%Y")

# Build URL and filename vectors
urls      <- str_glue("https://warsydprdstafuelwatch.blob.core.windows.net/historical-reports/FuelWatchRetail-{date_strings}.csv")
filenames <- str_glue("FuelWatchRetail-{date_strings}.csv")

# Download all 12 monthly files
for (i in 1:length(urls)) {
  download.file(url = urls[i], destfile = filenames[i], mode = "wb")
}
