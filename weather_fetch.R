#install.packages(c("httr", "jsonlite"))
library(httr)
library(jsonlite)

# Coordinates for your city (change these!)
lat <- 9.9312   # Kochi, Kerala
lon <- 76.2673

url <- paste0(
  "https://api.open-meteo.com/v1/forecast?latitude=", lat,
  "&longitude=", lon,
  "&current=temperature_2m,windspeed_10m,precipitation,weathercode"
)

response <- GET(url)
data <- fromJSON(content(response, as = "text"))
current <- data$current

temp     <- current$temperature_2m      # °C
wind     <- current$windspeed_10m       # km/h
rain     <- current$precipitation       # mm
wcode    <- current$weathercode         # 0 = clear, higher = worse

score <- 0
if (temp >= 28 & temp <= 35) score <- score + 3
if (wind < 20)               score <- score + 2
if (rain == 0)               score <- score + 3
if (wcode <= 3)              score <- score + 2

if (score >= 8) {
  cat("\n☀️  BEACH DAY APPROVED ☀️\n")
  cat("Grab your towel. Conditions are perfect.\n")
} else if (score >= 5) {
  cat("\n⛅  MAYBE... if you're brave.\n")
  cat("Could be okay. Bring sunscreen AND a jacket.\n")
} else {
  cat("\n🌧️  STAY HOME.\n")
  cat("The beach will still be there tomorrow.\n")
}

cat(paste0("\nTemp: ", temp, "°C  |  Wind: ", wind, " km/h  |  Rain: ", rain, "mm\n"))