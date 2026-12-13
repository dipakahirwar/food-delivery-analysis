# Query Results

## Q1. Overall delivery KPIs (late = over 45 minutes)

|delivered|avg_minutes|late_pct|avg_rating|
|---|---|---|---|
|4780|42.5|36.1|3.92|

## Q2. Demand and late rate by hour

|order_hour|orders|avg_minutes|late_pct|
|---|---|---|---|
|10|146|36.9|9.6|
|11|197|38.2|19.3|
|12|493|46.3|55.4|
|13|517|46.0|51.3|
|14|229|38.4|15.3|
|15|151|36.9|11.3|
|16|118|36.2|9.3|
|17|255|37.0|12.2|
|18|415|37.2|11.6|
|19|619|45.9|51.1|
|20|654|46.5|53.8|
|21|506|45.8|50.0|
|22|286|37.3|15.0|
|23|194|37.9|15.5|

## Q3. Zone performance

|zone|orders|avg_prep|avg_ride|late_pct|
|---|---|---|---|---|
|East|708|21.2|24.1|49.6|
|West|978|21.9|20.4|36.4|
|Central|1072|21.9|20.2|35.5|
|North|872|21.3|20.5|33.5|
|South|1150|21.2|20.3|30.1|

## Q4. Effect of rain (July-September only)

|weather|orders|avg_ride|late_pct|
|---|---|---|---|
|Dry|1653|19.9|30.7|
|Rainy|710|26.5|62.1|

## Q5. Rating by delivery time bucket

|minutes|rated_orders|avg_rating|
|---|---|---|
|1) 0-30|246|4.46|
|2) 31-45|1913|4.17|
|3) 46+|1172|3.39|

## Q6. Cuisine preparation time

|cuisine|avg_prep|late_pct|
|---|---|---|
|Biryani|24.9|49.8|
|North Indian|21.2|37.7|
|South Indian|20.9|34.8|
|Pizza|20.9|32.2|
|Chinese|20.8|30.5|

## Q7. 10 restaurants with the highest late rate (min 30 orders)

|restaurant_name|zone|cuisine|orders|late_pct|
|---|---|---|---|---|
|Restaurant 29|West|Biryani|79|57.0|
|Restaurant 48|East|South Indian|68|55.9|
|Restaurant 2|Central|Biryani|85|55.3|
|Restaurant 51|East|North Indian|83|51.8|
|Restaurant 30|East|North Indian|93|51.6|
|Restaurant 31|South|Biryani|74|51.4|
|Restaurant 52|North|Biryani|80|51.2|
|Restaurant 50|East|Chinese|75|50.7|
|Restaurant 33|West|Biryani|80|50.0|
|Restaurant 53|North|Biryani|76|50.0|

## Q8. Top 3 riders per home zone by on-time rate (min 30 deliveries)

|home_zone|rider_name|deliveries|on_time_pct|rnk|
|---|---|---|---|---|
|Central|Rider 6|54|74.1|1|
|Central|Rider 56|56|69.6|2|
|Central|Rider 45|75|66.7|3|
|East|Rider 19|53|73.6|1|
|East|Rider 7|68|70.6|2|
|East|Rider 10|50|66.0|3|
|North|Rider 1|64|76.6|1|
|North|Rider 68|60|73.3|2|
|North|Rider 77|49|69.4|3|
|South|Rider 3|49|77.6|1|
|South|Rider 16|67|77.6|1|
|South|Rider 31|49|69.4|2|
|South|Rider 64|70|68.6|3|
|West|Rider 14|49|79.6|1|
|West|Rider 63|60|71.7|2|

## Q9. Monthly orders and running revenue

|order_month|orders|order_total|running_total|
|---|---|---|---|
|2025-07|788|530650|530650|
|2025-08|812|551840|1082490|
|2025-09|763|508460|1590950|
|2025-10|834|561550|2152500|
|2025-11|770|523400|2675900|
|2025-12|813|541680|3217580|

## Q10. Cancellations: rainy vs dry (July-September only)

|is_rainy|orders|cancel_pct|
|---|---|---|
|0|1729|4.4|
|1|759|6.5|
