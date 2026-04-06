# Weather Fetch

A simple R script that fetches current weather data from the Open-Meteo API and determines if it's a good day for the beach based on temperature, wind, precipitation, and weather conditions.

## Features

- Fetches real-time weather data (temperature, wind speed, precipitation, weather code)
- Calculates a "beach day" score based on optimal conditions
- Provides recommendations for beach outings
- Uses free Open-Meteo API (no API key required)

## Prerequisites

- R (version 3.0 or higher)
- Internet connection for API access

## Installation

1. Install required R packages:
   ```r
   install.packages(c("httr", "jsonlite"))
   ```

2. Clone or download the `weather_fetch.R` file.

## Usage

1. Open `weather_fetch.R` in R or RStudio.

2. (Optional) Modify the latitude and longitude coordinates for your location:
   ```r
   lat <- 9.9312   # Your latitude
   lon <- 76.2673  # Your longitude
   ```

3. Run the script:
   ```r
   source("weather_fetch.R")
   ```

The script will output the current weather conditions and a recommendation for beach activities.

## Scoring System

The beach day score is calculated as follows:
- Temperature 28-35°C: +3 points
- Wind speed < 20 km/h: +2 points
- No precipitation: +3 points
- Weather code ≤ 3 (clear to partly cloudy): +2 points

**Score Interpretation:**
- 8+ points: Beach day approved! ☀️
- 5-7 points: Maybe... if you're brave ⛅
- < 5 points: Stay home 🌧️

## API Information

This script uses the [Open-Meteo API](https://open-meteo.com/), which provides free weather data without requiring an API key. The API endpoint used is:
```
https://api.open-meteo.com/v1/forecast?latitude={lat}&longitude={lon}&current=temperature_2m,windspeed_10m,precipitation,weathercode
```

## License

This project is open source and available under the MIT License.