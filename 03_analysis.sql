-- Q1. Overall delivery KPIs (late = over 45 minutes)
SELECT COUNT(*) delivered, ROUND(AVG((prep_minutes+ride_minutes)),1) avg_minutes, ROUND(100.0*AVG(CASE WHEN (prep_minutes+ride_minutes)>45 THEN 1 ELSE 0 END),1) late_pct, ROUND(AVG(rating),2) avg_rating FROM orders o JOIN restaurants r ON r.restaurant_id=o.restaurant_id WHERE o.status='Delivered';

-- Q2. Demand and late rate by hour
SELECT CAST(strftime('%H',ordered_at) AS INT) order_hour, COUNT(*) orders, ROUND(AVG((prep_minutes+ride_minutes)),1) avg_minutes, ROUND(100.0*AVG(CASE WHEN (prep_minutes+ride_minutes)>45 THEN 1 ELSE 0 END),1) late_pct FROM orders o JOIN restaurants r ON r.restaurant_id=o.restaurant_id WHERE o.status='Delivered' GROUP BY 1 ORDER BY 1;

-- Q3. Zone performance
SELECT r.zone, COUNT(*) orders, ROUND(AVG(prep_minutes),1) avg_prep, ROUND(AVG(ride_minutes),1) avg_ride, ROUND(100.0*AVG(CASE WHEN (prep_minutes+ride_minutes)>45 THEN 1 ELSE 0 END),1) late_pct FROM orders o JOIN restaurants r ON r.restaurant_id=o.restaurant_id WHERE o.status='Delivered' GROUP BY 1 ORDER BY late_pct DESC;

-- Q4. Effect of rain (July-September only)
SELECT CASE is_rainy WHEN 1 THEN 'Rainy' ELSE 'Dry' END weather, COUNT(*) orders, ROUND(AVG(ride_minutes),1) avg_ride, ROUND(100.0*AVG(CASE WHEN (prep_minutes+ride_minutes)>45 THEN 1 ELSE 0 END),1) late_pct FROM orders o JOIN restaurants r ON r.restaurant_id=o.restaurant_id WHERE o.status='Delivered' AND ordered_at<'2025-10-01' GROUP BY 1;

-- Q5. Rating by delivery time bucket
SELECT CASE WHEN (prep_minutes+ride_minutes)<=30 THEN '1) 0-30' WHEN (prep_minutes+ride_minutes)<=45 THEN '2) 31-45' ELSE '3) 46+' END minutes, COUNT(rating) rated_orders, ROUND(AVG(rating),2) avg_rating FROM orders o JOIN restaurants r ON r.restaurant_id=o.restaurant_id WHERE o.status='Delivered' GROUP BY 1 ORDER BY 1;

-- Q6. Cuisine preparation time
SELECT r.cuisine, ROUND(AVG(prep_minutes),1) avg_prep, ROUND(100.0*AVG(CASE WHEN (prep_minutes+ride_minutes)>45 THEN 1 ELSE 0 END),1) late_pct FROM orders o JOIN restaurants r ON r.restaurant_id=o.restaurant_id WHERE o.status='Delivered' GROUP BY 1 ORDER BY avg_prep DESC;

-- Q7. 10 restaurants with the highest late rate (min 30 orders)
SELECT r.restaurant_name, r.zone, r.cuisine, COUNT(*) orders, ROUND(100.0*AVG(CASE WHEN (prep_minutes+ride_minutes)>45 THEN 1 ELSE 0 END),1) late_pct FROM orders o JOIN restaurants r ON r.restaurant_id=o.restaurant_id WHERE o.status='Delivered' GROUP BY r.restaurant_id, r.restaurant_name, r.zone, r.cuisine HAVING COUNT(*)>=30 ORDER BY late_pct DESC LIMIT 10;

-- Q8. Top 3 riders per home zone by on-time rate (min 30 deliveries)
WITH t AS (SELECT d.home_zone, d.rider_name, COUNT(*) deliveries, ROUND(100.0*AVG(CASE WHEN (prep_minutes+ride_minutes)<=45 THEN 1 ELSE 0 END),1) on_time_pct FROM orders o JOIN riders d ON d.rider_id=o.rider_id WHERE status='Delivered' GROUP BY d.rider_id, d.home_zone, d.rider_name HAVING COUNT(*)>=30), k AS (SELECT *, DENSE_RANK() OVER(PARTITION BY home_zone ORDER BY on_time_pct DESC) rnk FROM t) SELECT * FROM k WHERE rnk<=3 ORDER BY home_zone,rnk;

-- Q9. Monthly orders and running revenue
WITH m AS (SELECT substr(ordered_at,1,7) order_month, COUNT(*) orders, SUM(order_value) order_total FROM orders WHERE status='Delivered' GROUP BY 1) SELECT *, SUM(order_total) OVER(ORDER BY order_month) running_total FROM m ORDER BY order_month;

-- Q10. Cancellations: rainy vs dry (July-September only)
SELECT is_rainy, COUNT(*) orders, ROUND(100.0*AVG(CASE WHEN status='Cancelled' THEN 1 ELSE 0 END),1) cancel_pct FROM orders WHERE ordered_at<'2025-10-01' GROUP BY 1;
