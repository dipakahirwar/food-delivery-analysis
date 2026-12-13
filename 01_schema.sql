CREATE TABLE restaurants(restaurant_id INTEGER PRIMARY KEY, restaurant_name TEXT NOT NULL, zone TEXT NOT NULL, cuisine TEXT NOT NULL);
CREATE TABLE riders(rider_id INTEGER PRIMARY KEY, rider_name TEXT NOT NULL, home_zone TEXT NOT NULL);
CREATE TABLE orders(order_id INTEGER PRIMARY KEY, restaurant_id INTEGER NOT NULL REFERENCES restaurants(restaurant_id), rider_id INTEGER NOT NULL REFERENCES riders(rider_id), ordered_at TEXT NOT NULL, order_value INTEGER NOT NULL, prep_minutes INTEGER NOT NULL, ride_minutes INTEGER, status TEXT NOT NULL, rating INTEGER, is_rainy INTEGER NOT NULL);
