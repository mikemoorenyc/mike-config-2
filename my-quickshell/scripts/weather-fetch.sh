 #!/bin/bash




CACHE="/home/admin/.cache/current-weather"




api_url="https://api.open-meteo.com/v1/forecast?latitude=40.72&longitude=-73.95&hourly=apparent_temperature,temperature_2m,weather_code,precipitation_probability,precipitation,is_day&current=temperature_2m,apparent_temperature,is_day,weather_code&timezone=America%2FNew_York&temperature_unit=fahrenheit&forecast_days=3"


output_file="$CACHE"


curl -s "$api_url" -o "$output_file"

echo "API response saved to $output_file"