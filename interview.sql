-- create database interview

-- use interview

-- CREATE TABLE fct_guest_inquiries (
--     inquiry_id INT,
--     host_id INT,
--     guest_id INT,
--     inquiry_date DATE,
--     response_time_hours FLOAT
-- );

-- INSERT INTO fct_guest_inquiries 
-- (host_id, guest_id, inquiry_id, inquiry_date, response_time_hours)
-- VALUES
-- (101, 201, 1, '2024-01-01', 0.5),
-- (101, 202, 2, '2024-01-05', 1),
-- (102, 203, 3, '2024-01-10', 2.5),
-- (103, 204, 4, '2024-01-16', 3),
-- (101, 205, 5, '2024-01-18', 1.5),
-- (102, 201, 6, '2024-01-20', 2.1),
-- (104, 206, 7, '2024-01-22', 4),
-- (105, 207, 8, '2024-01-25', 1.2),
-- (103, 208, 9, '2024-01-28', 3.5),
-- (104, 202, 10, '2024-01-31', 2.5),
-- (105, 203, 11, '2024-01-22', 0.8),
-- (103, 207, 12, '2024-01-15', 2),
-- (101, 209, 13, '2024-01-03', 1.8),
-- (102, 210, 14, '2024-01-17', 2.3),
-- (103, 211, 15, '2024-01-05', 0.9);

-- select * from fct_guest_inquiries

-- QUESTION 1
-- What is the minimum host response time in hours for guest inquiries in January 2024? 
-- This metric will help identify if any hosts are setting an exceptionally quick response standard.

-- SELECT 
--     MIN(response_time_hours) AS min_response_time
-- FROM 
--     fct_guest_inquiries
-- WHERE 
--     inquiry_date >= '2024-01-01' 
--     AND inquiry_date <= '2024-01-31';

-- For guest inquiries made in January 2024, what is the average host response time rounded to the nearest hour? 
-- This average will provide insight into overall host responsiveness.

-- QUESTION 2
-- SELECT 
--     ROUND(AVG(response_time_hours)) AS avg_response_time
-- FROM 
--     fct_guest_inquiries
-- WHERE 
--     inquiry_date BETWEEN '2024-01-01' AND '2024-01-31';

-- List the inquiry_id and response_time_hours for guest inquiries made between January 16th and January 31st, 2024 that took longer than 2 hours to respond. 
-- This breakdown will help pinpoint hosts with slower response times

-- QUESTION 3

-- SELECT 
--     inquiry_id, 
--     response_time_hours
-- FROM 
--     fct_guest_inquiries
-- WHERE 
--     inquiry_date BETWEEN '2024-01-16' AND '2024-01-31'
--     AND response_time_hours > 2;


-- Subscription Churn Impact on Recurring Revenue

-- CREATE TABLE fct_subscriptions (
--     subscription_id INT,
--     customer_id INT,
--     tier_name VARCHAR(50),
--     start_date DATE,
--     end_date DATE
-- );



-- INSERT INTO fct_subscriptions
-- (subscription_id, customer_id, tier_name, start_date, end_date)
-- VALUES
-- (1, 101, 'Basic', '2024-01-15', '2024-07-10'),
-- (2, 102, 'Premium', '2024-03-01', '2024-08-05'),
-- (3, 103, 'Enterprise', '2024-02-20', '2024-07-20'),
-- (4, 104, 'Plus', '2024-04-10', '2024-09-15'),
-- (5, 105, 'Standard', '2024-05-15', NULL),
-- (6, 106, 'Basic', '2024-06-01', '2024-08-10'),
-- (7, 107, 'Premium', '2024-07-01', NULL),
-- (8, 108, 'Enterprise', '2024-09-01', NULL),
-- (9, 109, 'Basic', '2024-06-15', '2024-07-25'),
-- (10, 110, 'Premium', '2024-03-15', '2024-08-20'),
-- (11, 111, 'Premium', '2024-04-12', '2024-07-15'),
-- (12, 112, 'Ultimate', '2024-05-10', '2024-07-22'),
-- (13, 113, 'Basic', '2024-06-20', '2024-08-15');

-- select * from fct_subscriptions

-- Identify the first 3 subscription tiers in alphabetical order. 
-- Don't forget to remove duplicate values. This query will help us understand what values are in the tier_name column.

-- SELECT 
-- 	distinct tier_name
-- FROM
-- 	fct_subscriptions
-- ORDER BY 
-- 	tier_name ASC
-- LIMIT 3

-- Determine how many customers canceled their subscriptions in August 2024 for tiers labeled ''Basic'' or ''Premium''. 
-- This query is used to evaluate cancellation trends for these specific subscription levels.

-- SELECT 
--     COUNT(customer_id) AS cancellation_count
-- FROM 
--     fct_subscriptions
-- WHERE 
--     tier_name IN ('Basic', 'Premium')
--     AND end_date >= '2024-08-01' 
--     AND end_date <= '2024-08-31';

-- Find the subscription tier with the highest number of cancellations during Quarter 3 2024 (July 2024 through September 2024). 
-- This query will guide retention strategies by identifying the tier with the most significant dropout case.

-- SELECT 
--     tier_name, 
--     COUNT(subscription_id) AS cancellation_count
-- FROM 
--     fct_subscriptions
-- WHERE 
--     end_date BETWEEN '2024-07-01' AND '2024-09-30'
-- GROUP BY 
--     tier_name
-- ORDER BY 
--     cancellation_count DESC
-- LIMIT 1;
-- 	



-- Facebook Marketplace Item Price Analyses

-- CREATE TABLE Listings (
--     listing_id INT,
--     category VARCHAR(50),
--     price DECIMAL(10,2),
--     city VARCHAR(50),
--     user_id INT
-- );

-- INSERT INTO Listings
-- (listing_id, category, price, city, user_id)
-- VALUES
-- (1, 'Electronics', 150, 'New York', 101),
-- (2, 'Electronics', 120, 'San Francisco', 102),
-- (3, 'Furniture', 300, 'New York', 103),
-- (4, 'Furniture', 250, 'Los Angeles', 104),
-- (5, 'Clothing', 50, 'Los Angeles', 105),
-- (6, 'Clothing', 70, 'San Francisco', 106),
-- (7, 'Electronics', 180, 'Los Angeles', 107),
-- (8, 'Furniture', 350, 'San Francisco', 108),
-- (9, 'Clothing', 60, 'New York', 109);

-- select * from Listings

-- Can you find the average price of items listed in each category on Facebook Marketplace?
--  We want to understand the pricing trends across different categories.

-- SELECT
-- 	ROUND(AVG(price),2),
-- 	category
-- FROM
-- 	Listings
-- GROUP BY
-- 	category

-- Which city has the lowest average price? This will help us identify the most affordable cities for buyers.
-- SELECT
--  city
--  category,
--  ROUND(AVG(PRICE),2) AS low
-- FROM
--   Listings
-- GROUP by 
--   city
-- ORDER BY 
--   low ASC 
-- LIMIT 1


-- TOP RATED LISTINGS

-- CREATE TABLE listings_rated (
--     id INT,
--     name VARCHAR(100),
--     neighborhood VARCHAR(100),
--     rating DECIMAL(2,1),
--     price INT,
--     is_superhost BOOLEAN
-- );

-- INSERT INTO listings_rated 
-- (id, name, neighborhood, rating, price, is_superhost)
-- VALUES
-- (1, 'Cozy Downtown Loft', 'Downtown', 4.9, 150, TRUE),
-- (2, 'Beachfront Paradise', 'Venice Beach', 4.7, 280, TRUE),
-- (3, 'Budget Studio', 'East LA', 4.2, 65, FALSE),
-- (4, 'Luxury Penthouse', 'Beverly Hills', 4.8, 520, TRUE),
-- (5, 'Charming Bungalow', 'Silver Lake', 4.6, 175, TRUE),
-- (6, 'Modern Apartment', 'Santa Monica', 4.3, 195, FALSE),
-- (7, 'Historic Guest House', 'Pasadena', 4.9, 140, TRUE),
-- (8, 'Quiet Retreat', 'Glendale', 4.1, 85, FALSE),
-- (9, 'Artsy Hideaway', 'Arts District', 4.5, 125, FALSE),
-- (10, 'Family-Friendly Home', 'Burbank', 4.7, 210, TRUE);


-- Question 1
-- Airbnb wants to feature top-rated listings on their homepage. 
-- Write a query to return the name, neighborhood, and rating of all listings with a rating of 4.5 or higher.
-- SELECT 
-- 	name,
--     neighborhood,
--     rating
-- FROM
-- 	listings_rated
-- WHERE
-- 	rating >= 4.5
-- 	


-- Game Library Health for User Retention

-- How many users have no games installed in their library during the third quarter of 2024? Use the dim_users table and filter for users where has_game_installed is 0 and the library_last_updated date is between July and September 2024. This helps identify users that can be targeted for increased engagement.


-- Tables
-- Explore data
-- dim_users(user_id, has_game_installed, library_last_updated, installed_games_count)
-- fct_user_game_activity(user_id, game_id, install_date, last_played_date)


-- CREATE TABLE dim_users (
--     user_id INT PRIMARY KEY,
--     has_game_installed BOOLEAN,
--     library_last_updated DATE,
--     installed_games_count INT
-- );


-- INSERT INTO dim_users VALUES
-- (1,0,'2024-07-05',0),
-- (2,0,'2024-07-10',0),
-- (3,0,'2024-07-15',0),
-- (4,0,'2024-07-20',0),
-- (5,0,'2024-07-25',0),
-- (6,1,'2024-07-30',4),
-- (7,0,'2024-08-04',0),
-- (8,0,'2024-08-10',0),
-- (9,1,'2024-08-15',3),
-- (10,0,'2024-08-20',0),
-- (11,1,'2024-08-25',6),
-- (12,1,'2024-08-30',4),
-- (13,0,'2024-09-05',0),
-- (14,1,'2024-09-10',3),
-- (15,0,'2024-09-15',0),
-- (16,1,'2024-09-20',5),
-- (17,0,'2024-09-25',0),
-- (18,0,'2024-09-30',0),
-- (19,1,'2024-10-05',4),
-- (20,1,'2024-10-10',5),
-- (21,0,'2024-10-15',0),
-- (22,1,'2024-10-18',3),
-- (23,0,'2024-07-12',0),
-- (24,0,'2024-08-22',0),
-- (25,1,'2024-09-02',4);


-- CREATE TABLE fct_user_game_activity (
--     game_id INT,
--     user_id INT,
--     install_date DATE,
--     last_played_date DATE
-- );


-- INSERT INTO fct_user_game_activity VALUES
-- (186,1,'2024-07-01','2024-07-02'),
-- (186,4,'2024-07-03','2024-07-03'),
-- (186,6,'2024-07-04','2024-07-04'),
-- (186,8,'2024-07-05','2024-07-05'),
-- (186,10,'2024-07-06','2024-07-06'),
-- (186,12,'2024-07-07','2024-07-07'),
-- (186,14,'2024-07-07','2024-07-08'),
-- (186,16,'2024-07-08','2024-07-09'),
-- (186,18,'2024-07-09','2024-07-10'),
-- (186,20,'2024-07-10','2024-07-11'),
-- (186,22,'2024-07-11','2024-07-12'),
-- (186,23,'2024-07-12','2024-07-13'),
-- (186,24,'2024-07-13','2024-07-14'),
-- (186,25,'2024-07-14','2024-07-15'),

-- (187,1,'2024-08-01','2024-08-02'),
-- (187,3,'2024-08-02','2024-08-03'),
-- (187,5,'2024-08-03','2024-08-04'),
-- (187,7,'2024-08-04','2024-08-05'),
-- (187,9,'2024-08-05','2024-08-06'),
-- (187,11,'2024-08-06','2024-08-07'),
-- (187,13,'2024-08-07','2024-08-08'),
-- (187,15,'2024-08-08','2024-08-09'),
-- (187,17,'2024-08-09','2024-08-10'),
-- (187,19,'2024-08-10','2024-08-11'),
-- (187,21,'2024-08-11','2024-08-12'),
-- (187,22,'2024-08-12','2024-08-13'),

-- (183,2,'2024-09-01','2024-09-02'),
-- (183,4,'2024-09-02','2024-09-03'),
-- (183,6,'2024-09-03','2024-09-04'),
-- (183,8,'2024-09-04','2024-09-05'),
-- (183,10,'2024-09-05','2024-09-06'),
-- (183,12,'2024-09-06','2024-09-07'),
-- (183,14,'2024-09-07','2024-09-08'),
-- (183,16,'2024-09-08','2024-09-09'),
-- (183,18,'2024-09-09','2024-09-10'),
-- (183,20,'2024-09-10','2024-09-11'),

-- (184,1,'2024-07-15','2024-07-16'),
-- (184,3,'2024-07-16','2024-07-17'),
-- (184,5,'2024-07-17','2024-07-18'),
-- (184,7,'2024-07-18','2024-07-19'),
-- (184,9,'2024-07-19','2024-07-20'),
-- (184,11,'2024-07-20','2024-07-21'),
-- (184,13,'2024-07-21','2024-07-22');

-- How many users have no games installed in their library during the third quarter of 2024? 
-- Use the dim_users table and filter for users where has_game_installed is 0 and the library_last_updated date is between July and September 2024. 
-- This helps identify users that can be targeted for increased engagement.

-- SELECT 
-- 	count(user_id) AS no_of_user_id
-- FROM 
-- 	dim_users
-- WHERE
--   has_game_installed = 0 and library_last_updated BETWEEN '2024-07-01' AND '2024-09-30';


-- Which 5 games had the highest number of installs during the third quarter of 2024? This helps reveal the most popular games among users.

-- SELECT 
-- 	game_id,
-- 	count(*) as total_installs
-- FROM 
-- 	fct_user_game_activity
-- WHERE
-- 	install_date BETWEEN '2024-07-01' AND '2024-09-30'
-- GROUP BY
-- 	game_id
-- ORDER BY 
-- 	total_installs desc
-- LIMIT 5

-- How many users, whose libraries were last updated between July and September 2024, have 3 or more games installed in their library?
-- SELECT 
-- 	COUNT(user_id) AS users_count
-- FROM 
-- 	dim_users
-- WHERE 
-- 	library_last_updated BETWEEN '2024-07-01' AND '2024-09-30' AND
-- 	installed_games_count >= 3



-- One Touch Conversion Performance for Mobile Shoppers
-- For our analysis of the PayPal One Touch feature, what is the total number of mobile transactions that used One Touch during July 2024? You might notice that the login_method doesn't have consistent capitalization, so make sure to account for this in your query!


-- Tables
-- Explore data
-- fct_mobile_transactions(transaction_id, user_id, transaction_date, login_method, transaction_status)

-- CREATE TABLE fct_mobile_transactions (
--     transaction_id INT,
--     user_id INT,
--     transaction_date DATE,
--     login_method VARCHAR(50),
--     transaction_status VARCHAR(20)
-- );

-- INSERT INTO fct_mobile_transactions 
-- (user_id, login_method, transaction_id, transaction_date, transaction_status)
-- VALUES
-- (1,'One Touch',1001,'2024-07-01','Success'),
-- (2,'Standard',1002,'2024-07-02','Success'),
-- (3,'one touch',1003,'2024-07-03','Success'),
-- (1,'STANDARD',1004,'2024-07-04','Failed'),
-- (4,'One Touch',1005,'2024-07-05','Success'),
-- (5,'Standard',1006,'2024-07-06','Success'),
-- (3,'one touch',1007,'2024-07-07','Success'),
-- (2,'One Touch',1008,'2024-07-08','Success'),
-- (6,'Standard',1009,'2024-07-09','Success'),
-- (7,'One Touch',1010,'2024-07-10','Success'),
-- (5,'Standard',1011,'2024-07-11','Failed'),
-- (8,'standard',1012,'2024-07-12','Success'),
-- (9,'One Touch',1013,'2024-07-15','Success'),
-- (10,'one touch',1014,'2024-07-20','Failed'),
-- (11,'One Touch',1015,'2024-07-25','Success'),
-- (12,'One Touch',1016,'2024-06-30','Success');

-- For our analysis of the PayPal One Touch feature, what is the total number of mobile transactions that used One Touch during July 2024? 
-- You might notice that the login_method doesn't have consistent capitalization, so make sure to account for this in your query!
-- Tables
-- Explore data
-- fct_mobile_transactions(transaction_id, user_id, transaction_date, login_method, transaction_status)

-- SELECT 
-- 	COUNT(transaction_id) AS count
-- FROM 
-- 	fct_mobile_transactions
-- WHERE
-- 	lower(login_method) = 'one touch' AND transaction_date between '2024-07-01' AND  '2024-07-31'

-- To determine user adoption of the One Touch feature, how many distinct users had sucesssful mobile transactions using One Touch during July 2024? 
-- Rename the column for user counts to 'Unique_Users'. This information will support our investigation of transaction engagement.


-- SELECT 
-- 	COUNT(DISTINCT user_id) as Unique_Users
-- FROM 
-- 	fct_mobile_transactions
-- WHERE
-- 	lower(login_method) = 'one touch'
--     AND transaction_status  = 'Success'
--     AND transaction_date BETWEEN '2024-07-01' AND '2024-07-31'



-- Eats Order Tracking Partner Performance Evaluation

-- CREATE TABLE fct_orders (
--     order_id INT,
--     order_date DATE,
--     delivery_partner_id INT,
--     delivery_partner_name VARCHAR(50),
--     expected_delivery_time TIMESTAMP,
--     actual_delivery_time TIMESTAMP
-- );

-- INSERT INTO fct_orders
-- (order_id, order_date, delivery_partner_id, actual_delivery_time, delivery_partner_name, expected_delivery_time)
-- VALUES
-- (1,'2024-01-05',1,'2024-01-05 11:45:00','Alice','2024-01-05 12:00:00'),
-- (2,'2024-01-12',1,'2024-01-12 13:00:00','Alice','2024-01-12 13:00:00'),
-- (3,'2024-01-20',1,'2024-01-20 12:35:00','Alice','2024-01-20 12:30:00'),

-- (4,'2024-01-07',2,'2024-01-07 13:50:00','Bob','2024-01-07 14:00:00'),
-- (5,'2024-01-15',2,'2024-01-15 15:05:00','Bob','2024-01-15 15:00:00'),
-- (6,'2024-01-25',2,'2024-01-25 14:00:00','Bob','2024-01-25 14:30:00'),

-- (7,'2024-01-03',3,'2024-01-03 15:55:00','Charlie','2024-01-03 16:00:00'),
-- (8,'2024-01-10',3,'2024-01-10 17:10:00','Charlie','2024-01-10 17:00:00'),
-- (9,'2024-01-18',3,'2024-01-18 16:40:00','Charlie','2024-01-18 16:45:00'),

-- (10,'2024-01-04',4,'2024-01-04 12:15:00','Dawn','2024-01-04 12:00:00'),
-- (11,'2024-01-11',4,'2024-01-11 12:20:00','Dawn','2024-01-11 12:30:00'),
-- (12,'2024-01-19',4,'2024-01-19 13:30:00','Dawn','2024-01-19 13:00:00'),

-- (13,'2024-01-06',5,'2024-01-06 10:50:00','Eve','2024-01-06 11:00:00'),
-- (14,'2024-01-14',5,'2024-01-14 11:28:00','Eve','2024-01-14 11:30:00'),
-- (15,'2024-01-22',5,'2024-01-22 11:10:00','Eve','2024-01-22 11:00:00'),

-- (16,'2024-01-09',6,'2024-01-09 17:50:00','Frank','2024-01-09 18:00:00'),
-- (17,'2024-01-16',6,'2024-01-16 18:20:00','Frank','2024-01-16 18:30:00'),
-- (18,'2024-01-23',6,'2024-01-23 18:55:00','Frank','2024-01-23 19:00:00');

-- What is the percentage of orders delivered on time in January 2024? 
-- Consider an order on time if its actual_delivery_time is less than or equal to its expected_delivery_time. 
-- This will help us assess overall tracking precision.

-- SELECT 
-- 	ROUND(
--     (COUNT(CASE WHEN actual_delivery_time <= expected_delivery_time THEN 1 END)*100) / COUNT(*),2) AS perc_of_delivery_on_time
-- FROM
-- 	fct_orders
-- WHERE 
-- 	order_date BETWEEN '2024-01-01' AND '2024-01-31'

-- List the top 5 delivery partners in January 2024 ranked by the highest percentage of on-time deliveries.
--  Use the delivery_partner_name field from the records. This will help us identify which partners perform best.

-- SELECT 
-- 	delivery_partner_name,
--     ROUND((COUNT(CASE WHEN actual_delivery_time <= expected_delivery_time THEN 1 END)*100)/ COUNT(*),2) AS on_time
-- FROM 
-- 	fct_orders
-- WHERE
-- 	order_date BETWEEN '2024-01-01' AND '2024-01-31' 
-- GROUP BY
-- 	delivery_partner_name
-- ORDER BY
-- 	on_time desc
-- LIMIT 5

-- Identify the delivery partner(s) in January 2024 whose on-time delivery percentage is below 50%. Return their partner names in uppercase.
--  We need to work with these delivery partners to improve their on-time delivery rates.

-- SELECT  
-- 	UPPER(delivery_partner_name),
--     ROUND((COUNT(CASE WHEN actual_delivery_time<=expected_delivery_time THEN 1 END) * 100) / COUNT(*),2) AS on_time_perc
-- FROM 
-- 	fct_orders
-- WHERE
-- 	order_date BETWEEN '2024-01-01' AND '2024-01-31'
-- GROUP BY
-- 	delivery_partner_name
-- HAVING 
-- 	on_time_perc < 50


-- Ride Acceptance Rates Across Geographic Zones


-- For each geographic zone, what is the minimum acceptance rate observed during Quarter 2 2024? 
-- This information will help assess the worst-case driver acceptance performance by zone.

-- CREATE TABLE fct_zone_daily_rides (
--     zone_name VARCHAR(50),
--     ride_date DATE,
--     total_requests INT,
--     accepted_requests INT,
--     declined_requests INT,
--     acceptance_rate FLOAT
-- );


-- INSERT INTO fct_zone_daily_rides
-- (zone_name, ride_date, total_requests, accepted_requests, declined_requests, acceptance_rate)
-- VALUES
-- ('Downtown','2024-04-10',100,80,20,0.8),
-- ('Downtown','2024-05-01',90,40,50,0.4444444444),
-- ('Downtown','2024-06-20',100,90,10,0.9),

-- ('Suburban','2024-04-05',80,60,20,0.75),
-- ('Suburban','2024-05-10',80,30,50,0.375),
-- ('Suburban','2024-06-25',80,50,30,0.625),

-- ('Airport','2024-04-15',110,100,10,0.9090909091),
-- ('Airport','2024-05-20',32,20,12,0.625),
-- ('Airport','2024-06-05',17,5,12,0.2941176471),

-- ('Midtown','2024-04-20',80,70,10,0.875),
-- ('Midtown','2024-05-15',80,30,50,0.375),

-- ('Uptown','2024-05-30',80,60,20,0.75),
-- ('Uptown','2024-06-10',80,30,50,0.375),
-- ('Uptown','2024-04-25',80,55,25,0.6875),
-- ('Uptown','2024-06-15',90,70,20,0.7777777778);

-- For each geographic zone, what is the minimum acceptance rate observed during Quarter 2 2024? 
-- This information will help assess the worst-case driver acceptance performance by zone.

-- SELECT 
-- 	zone_name,
-- 	min(acceptance_rate) as min_acceptance_rate
-- FROM
-- 	fct_zone_daily_rides
-- WHERE
-- 	ride_date BETWEEN '2024-04-01' AND '2024-06-30'
-- GROUP BY
-- 	zone_name

-- List the distinct geographic zones that had at least one day in Quarter 2 2024 with an acceptance rate below 50%.
--  This list will be used to identify zones where drivers are generally more reluctant to accept rides.


-- SELECT DISTINCT zone_name, round(acceptance_rate,1) FROM fct_zone_daily_rides WHERE acceptance_rate < 0.5 and ride_date BETWEEN '2024-04-01' AND  '2024-06-31'

-- Which geographic zone had the lowest ride acceptance rate on a single day in Q2 2024, 
-- while also having at least 10 declined ride requests on that same day? Recall that each row in the table represents data for 
-- a single data in a single geographic region.
-- This helps us identify specific zone-day combinations where acceptance was especially poor, to guide targeted improvements.

-- SELECT
--   zone_name,
--   (acceptance_rate),
--   declined_requests
-- FROM
--   fct_zone_daily_rides
-- WHERE 
--   ride_date BETWEEN '2024-04-01' AND '2024-06-30' AND
--   declined_requests >= 10
-- order by 
-- 	acceptance_rate asc
-- limit 1

-- or

-- SELECT 
--   zone_name, 
--   acceptance_rate, 
--   declined_requests
-- FROM fct_zone_daily_rides
-- WHERE ride_date BETWEEN '2024-04-01' AND '2024-06-30'
--   AND declined_requests >= 10
--   AND acceptance_rate = (
--     SELECT MIN(acceptance_rate)
--     FROM fct_zone_daily_rides
--     WHERE ride_date BETWEEN '2024-04-01' AND '2024-06-30'
--       AND declined_requests >= 10
--   );



-- GPT-4 Response Context Depth Analysis



	


-- LinkedIn Messaging: User Engagement Insights

-- CREATE TABLE fct_messages (
--     message_id INT,
--     user_id INT,
--     message_sent_date DATE
-- );

-- INSERT INTO fct_messages (user_id, message_id, message_sent_date) VALUES
-- (1,1,'2020-08-01'),
-- (1,2,'2020-08-02'),
-- (1,4,'2020-08-04'),
-- (1,5,'2020-08-05'),
-- (1,6,'2020-08-06'),
-- (1,7,'2020-08-07'),
-- (1,8,'2020-08-08'),
-- (1,9,'2020-08-09'),
-- (1,10,'2020-08-10'),
-- (1,11,'2020-08-11'),
-- (1,12,'2020-08-12'),
-- (1,13,'2020-08-13'),
-- (1,14,'2020-08-14'),
-- (1,15,'2020-08-15'),
-- (1,16,'2020-08-16'),
-- (1,17,'2020-08-17'),
-- (1,18,'2020-08-18'),
-- (1,19,'2020-08-19'),
-- (1,20,'2020-08-20'),
-- (1,21,'2020-08-21'),
-- (1,22,'2020-08-22'),
-- (1,23,'2020-08-23'),
-- (1,24,'2020-08-24'),
-- (1,25,'2020-08-25'),
-- (1,26,'2020-08-26'),
-- (1,27,'2020-08-27'),
-- (1,28,'2020-08-28'),
-- (1,29,'2020-08-29'),
-- (1,30,'2020-08-30'),

-- (2,55,'2020-08-16'),
-- (2,57,'2020-08-18'),
-- (2,58,'2020-08-19'),
-- (2,59,'2020-08-20'),

-- (4,61,'2020-08-05'),
-- (6,62,'2020-08-10'),
-- (7,63,'2020-08-20'),
-- (7,64,'2020-08-01'),
-- (2,66,'2020-08-15');


-- What is the total number of messages sent during April 2024? This information will help us quantify overall 
-- engagement as a baseline for targeted product enhancements.
-- Tables
-- Explore data
-- fct_messages(message_id, user_id, message_sent_date)

-- SELECT
--   COUNT(message_id)
-- FROM
--   fct_messages
-- WHERE
--   message_sent_date BETWEEN '2024-04-01' and '2024-04-31'

-- What is the average number of messages sent per user during April 2024? Round your result to the nearest whole number.
--  This metric provides insight into individual engagement levels for refining our communication features.

-- SELECT
--   ROUND(COUNT(message_id)*1.0/COUNT(DISTINCT user_id)) AS avg
-- FROM
--   fct_messages
-- WHERE
--   message_sent_date BETWEEN '2024-04-01' and '2024-04-31'

-- What percentage of users sent more than 50 messages during April 2024? 
-- This calculation will help identify highly engaged users and support recommendations for enhancing messaging interactions.
-- Tables
-- Explore data
-- fct_messages(message_id, user_id, message_sent_date)

-- with user_counts AS 
-- (SELECT
--   user_id,
--   COUNT(message_id) as total_mess_per_user
-- FROM
--   fct_messages
-- WHERE
--   message_sent_date BETWEEN '2024-04-01' AND '2024-04-31'
-- GROUP BY
--   user_id)
-- SELECT
--   ROUND(COUNT(CASE WHEN total_mess_per_user > 50 THEN 1 END)*100/COUNT(*)) AS per
-- FROM
--   user_counts


-- Pharmacy Consultation Privacy for Patient Comfort

-- CREATE TABLE fct_consultations (
--     consultation_id INT,
--     pharmacy_name VARCHAR(100),
--     consultation_date DATE,
--     consultation_room_type VARCHAR(50),
--     privacy_level_score INT
-- );

-- INSERT INTO fct_consultations
-- (consultation_id, pharmacy_name, consultation_date, privacy_level_score, consultation_room_type)
-- VALUES
-- (1,'Walmart Pharmacy North','2024-07-05',8,'private'),
-- (2,'Walmart Pharmacy South','2024-07-07',6,'semi-private'),
-- (3,'Walmart Pharmacy East','2024-07-10',5,'open'),
-- (4,'Walmart Pharmacy West','2024-07-12',9,'private'),
-- (5,'Walmart Pharmacy Central','2024-07-14',7,'group'),
-- (6,'Walmart Pharmacy North','2024-07-20',6,'open'),
-- (7,'Walmart Pharmacy South','2024-07-21',8,'private'),
-- (8,'Walmart Pharmacy East','2024-07-22',7,'semi-private'),
-- (9,'Walmart Pharmacy West','2024-07-23',4,'group'),
-- (10,'Walmart Pharmacy Central','2024-07-24',9,'soundproof'),
-- (11,'Walmart Pharmacy Central','2024-07-25',8,'private'),
-- (12,'Walmart Pharmacy North','2024-07-29',7,'semi-private'),
-- (13,'Walmart Pharmacy South','2024-08-05',5,'open'),
-- (14,'Walmart Pharmacy East','2024-08-06',10,'soundproof'),
-- (15,'Walmart Pharmacy West','2024-08-07',7,'semi-private');

-- select * FROM fct_consultations

-- What are the names of the 3 pharmacies that conducted the fewest number of consultations in July 2024? 
-- This will help us identify locations with potentially less crowded consultation spaces.
-- Tables
-- Explore data
-- fct_consultations(consultation_id, pharmacy_name, consultation_date, consultation_room_type, privacy_level_score)


-- SELECT
--   pharmacy_name,
--   count(consultation_id) as cnt
-- FROM
--   fct_consultations
-- WHERE
--   consultation_date BETWEEN '2024-07-01' and '2024-07-31'
-- GROUP BY
--   pharmacy_name
-- ORDER BY
--   cnt ASC
-- limit 3

-- For the pharmacies identified in the previous question (ie. the 3 pharmacies with a fewest consultations in July 2024), 
-- what is the uppercase version of the consultation room types available? Understanding the room types can provide insights into the privacy features offered.
-- Tables
-- Explore data
-- fct_consultations(consultation_id, pharmacy_name, consultation_date, consultation_room_type, privacy_level_score)

-- SELECT
--   pharmacy_name,
--   COUNT(consultation_id) AS total_consultations,
--   UPPER(consultation_room_type) AS upper_case
-- FROM
--   fct_consultations
-- WHERE
--   consultation_date BETWEEN '2024-07-01' AND '2024-07-31'
-- GROUP BY
--   pharmacy_name,upper_case
-- ORDER BY
--   total_consultations ASC
-- LIMIT 3;


-- Employee Retention and Satisfaction

-- CREATE TABLE employee_satisfaction (
--     employee_id INT,
--     department_id INT,
--     job_category_id INT,
--     satisfaction_score FLOAT,
--     evaluation_date DATE
-- );
-- 	


-- INSERT INTO employee_satisfaction
-- (employee_id, department_id, evaluation_date, job_category_id, satisfaction_score)
-- VALUES
-- (1,1,'2024-10-15',1,4.5),
-- (2,1,'2024-10-15',2,3.8),
-- (3,2,'2024-10-15',1,4.2),
-- (4,2,'2024-10-15',3,3.5),
-- (5,3,'2024-10-15',2,4.9),
-- (6,3,'2024-10-15',3,3.7),
-- (7,1,'2024-10-15',1,4.0),
-- (8,2,'2024-10-15',2,3.9),
-- (9,3,'2024-10-15',1,4.6),
-- (10,1,'2024-10-15',3,3.4);


-- The HR te-- am wants to understand the average satisfaction score of employees across different departments. 
-- Can you provide the average satisfaction score rounded down to the nearest whole number for each department?

-- SELECT
-- department_id,
-- round(AVG(satisfaction_score)) AS avg_satisfaction
-- FROM employee_satisfaction
-- GROUP BY department_id
-- ORDER BY avg_satisfaction DESC;


-- In addition to the previous analysis,
-- the HR team is interested in knowing the average satisfaction score rounded up to the nearest whole 
-- number for each job category. Can you calculate this using the same data?

-- SELECT 
-- 	ceil(AVG(satisfaction_score)) AS avg_score,
--     job_category_id
-- FROM 
-- 	employee_satisfaction
-- group by
-- 	job_category_id

-- The HR team wants a consolidated report that includes both the rounded down and rounded up average satisfaction scores for each department and job category. 
-- Please rename the columns appropriately to 'Floor_Avg_Satisfaction' and 'Ceil_Avg_Satisfaction'.






-- User Engagement with Search Quality

-- CREATE TABLE users (
--     user_id INT,
--     user_name VARCHAR(100),
--     signup_date DATE
-- );

-- INSERT INTO users (user_id, user_name, signup_date) VALUES
-- (1,'Alice Smith','2024-10-02'),
-- (2,'Bob Johnson','2024-10-05'),
-- (3,'Carol Williams','2024-10-10'),
-- (4,'David Brown','2024-10-15'),
-- (5,'Eva Davis','2024-10-20'),
-- (6,'Frank Miller','2024-10-25'),
-- (7,'Grace Wilson','2024-10-28'),
-- (8,'Henry Moore','2024-10-30'),
-- (9,'Irene Taylor','2024-10-12'),
-- (10,'Jack Anderson','2024-10-18'),
-- (11,'Liam Edwards','2024-09-05'),
-- (12,'Sophia Martinez','2024-09-15'),
-- (13,'Oliver Clark','2024-11-01');

-- SELECT * FROM USERS

-- CREATE TABLE search_queries (
--     query_id INT,
--     user_id INT,
--     clicks INT,
--     dwell_time_seconds INT,
--     query_date DATE
-- );


-- INSERT INTO search_queries 
-- (query_id, user_id, clicks, dwell_time_seconds, query_date)
-- VALUES
-- (1,1,1,45,'2024-10-03'),
-- (2,2,0,25,'2024-10-06'),
-- (3,3,1,35,'2024-10-11'),
-- (4,4,0,15,'2024-10-16'),
-- (5,5,1,50,'2024-10-21'),
-- (6,6,0,40,'2024-10-26'),
-- (7,7,1,20,'2024-10-29'),
-- (8,8,0,10,'2024-10-31'),
-- (9,9,1,60,'2024-10-13'),
-- (10,10,0,5,'2024-10-19'),
-- (11,1,0,31,'2024-10-04'),
-- (12,2,1,29,'2024-10-07'),
-- (13,3,0,45,'2024-10-12'),
-- (14,4,1,50,'2024-10-17'),
-- (15,5,0,20,'2024-10-22'),
-- (16,6,1,10,'2024-10-27'),
-- (17,7,0,35,'2024-10-30'),
-- (18,8,1,55,'2024-10-30'),
-- (19,9,0,15,'2024-10-14'),
-- (20,10,1,40,'2024-10-20'),
-- (21,11,1,35,'2024-09-06'),
-- (22,12,0,45,'2024-09-18'),
-- (23,13,1,20,'2024-11-03'),
-- (24,14,0,30,'2024-11-12');

-- How many search queries had either a link click or more than 30 second dwell time in October 2024?
-- Tables
-- Explore data
-- search_queries(query_id, user_id, clicks, dwell_time_seconds, query_date)
-- users(user_id, user_name, signup_date)

-- SELECT 
-- 	COUNT(query_id) as count_of_query
-- FROM 
-- 	search_queries
-- WHERE
-- 	query_date BETWEEN '2024-10-01' AND '2024-10-31'
-- 	AND(dwell_time_seconds >= 30 OR clicks = 1)

-- Can you find out how many search queries in 
-- October 2024 were made by users who clicked on a link and spent more than 30 seconds on the search results page?
-- SELECT 
-- 	count(query_id)
-- FROM 
-- 	search_queries
-- WHERE
-- 	query_date BETWEEN '2024-10-01' AND '2024-10-31'
--     AND clicks = 1 
--     AND dwell_time_seconds >= 30

-- For users who signed up in the first week of October 2024 (e.g. October 1 - 7), how many search queries did they make in total?
-- Tables
-- Explore data
-- search_queries(query_id, user_id, clicks, dwell_time_seconds, query_date)
-- users(user_id, user_name, signup_date)

-- SELECT 
-- 	COUNT(s.user_id) as count_users
-- FROM
-- 	users u
-- JOIN
-- 	search_queries s
-- ON 
-- 	u.user_id = s.user_id
-- WHERE
-- 	u.signup_date BETWEEN '2024-10-01' AND '2024-10-07'



	-- Gmail Label Usage and User Efficiency


-- CREATE TABLE emails (
--     email_id INT,
--     label_id INT
-- );

-- INSERT INTO emails (email_id, label_id) VALUES
-- (1,1),
-- (2,1),
-- (4,2),
-- (6,2),
-- (6,2),
-- (7,3),
-- (8,2),
-- (9,3),
-- (10,2),
-- (11,4),
-- (12,4),
-- (13,4),
-- (14,4),
-- (15,4),
-- (16,4),
-- (17,4),
-- (18,4),
-- (19,4),
-- (20,4),
-- (21,5),
-- (22,6),
-- (23,6),
-- (24,6),
-- (25,6),
-- (26,6),
-- (27,7),
-- (28,8),
-- (29,9),
-- (30,10),
-- (31,11),
-- (32,12),
-- (33,13),
-- (34,14),
-- (35,15),
-- (36,16),
-- (37,16),
-- (38,16),
-- (39,16),
-- (40,16);

-- CREATE TABLE email_labels (
--     label_id INT,
--     user_id INT,
--     created_date DATE
-- );


-- INSERT INTO email_labels (label_id, user_id, created_date) VALUES
-- (1,101,'2020-10-05'),
-- (2,102,'2020-10-10'),
-- (3,102,'2020-10-15'),
-- (4,103,'2020-10-20'),
-- (5,104,'2020-10-25'),
-- (6,105,'2020-10-28'),
-- (7,106,'2020-11-01'),
-- (8,107,'2020-11-05'),
-- (9,108,'2020-11-10'),
-- (10,109,'2020-11-15'),
-- (11,110,'2020-11-20'),
-- (12,111,'2020-11-25'),
-- (13,112,'2020-11-28'),
-- (14,113,'2020-12-01'),
-- (15,114,'2020-12-05');

-- n you find out the number of labels created by each user? We are interested in understanding how many labels users typically create to manage their emails.
-- Tables
-- Explore data
-- email_labels(label_id, user_id, created_date)
-- emails(email_id, label_id)

-- SELECT count(label_id), user_id FROM email_labels group by user_id

-- Your team wants to know which labels had more than 5 emails assigned to them. Can you retrieve these?
-- Tables
-- Explore data
-- email_labels(label_id, user_id, created_date)
-- emails(email_id, label_id)

-- SELECT el.label_id from email_labels el join emails e on el.label_id = e.label_id group by el.label_id having count(e.email_id) > 5



-- For labels created in October 2024, determine the number of emails associated with each label. If any labels created in October did not have any emails associated with it, still return these labels in your output.
--  This will help us understand the distribution of email usage across labels.
-- Tables
-- Explore data
-- email_labels(label_id, user_id, created_date)
-- emails(email_id, label_id)

-- SELECT count(email_id), (el.label_id) from email_labels el left join emails e ON el.label_id = e.label_id where el.created_date between '2024-10-01' and '2024-10-31'
-- group by el.label_id


-- Advertising Campaign Performance and ROI Impact

-- CREATE TABLE ad_campaigns (
--     campaign_id INT,
--     campaign_name VARCHAR(100),
--     start_date DATE,
--     conversions INT,
--     revenue DECIMAL(10,2),
--     ad_type VARCHAR(50)
-- );

-- INSERT INTO ad_campaigns 
-- (campaign_id, campaign_name, start_date, conversions, revenue, ad_type)
-- VALUES
-- (1,'Spring Sale','2024-04-01',150,1200.5,'Search'),
-- (2,'Summer Launch','2024-05-05',130,950,'Display'),
-- (3,'April Discounts','2024-04-10',200,1800.75,'Video'),
-- (4,'May Madness','2024-05-15',110,500,'Search'),
-- (5,'June Offers','2024-06-01',0,0,'Display'),
-- (6,'April Promo','2024-04-20',180,1500,'Shopping'),
-- (7,'May Deals','2024-05-10',105,400,'Video'),
-- (8,'June Bonanza','2024-06-10',0,0,'Search'),
-- (9,'April Flash Sale','2024-04-15',160,1300,'Display'),
-- (10,'May Extravaganza','2024-05-20',115,600,'Shopping'),
-- (11,'June Surprise','2024-06-15',0,0,'Video');

-- SELECT * FROM ad_campaigns

-- What are the top 5 ad campaign IDs with the highest number of conversions, that started in April 2024?
-- Tables
-- Explore data
-- ad_campaigns(campaign_id, campaign_name, start_date, conversions, revenue, ad_type)

-- SELECT 
-- 	campaign_id,
--     conversions
-- FROM 
-- 	ad_campaigns
-- where
-- 	start_date between '2024-04-01' and '2024-04-31'
-- order by
-- 	conversions desc
-- LIMIT 5


-- Identify the distinct ad types with more than 100 conversions that started in May 2024.
-- Tables
-- Explore data
-- ad_campaigns(campaign_id, campaign_name, start_date, conversions, revenue, ad_type)

-- select DISTINCT(ad_type) from ad_campaigns where conversions > 100  and  start_date between '2024-05-01' and '2024-05-31'

-- Of the campaigns that started in June 2024, find the ones that did not generate any revenue. Please list the campaign names and start dates.
-- Tables
-- Explore data
-- ad_campaigns(campaign_id, campaign_name, start_date, conversions, revenue, ad_type)

-- SELECT
--   campaign_name,
--   start_date
-- FROM
--   ad_campaigns
-- WHERE
--     start_date BETWEEN '2024-06-01' and '2024-06-31' and revenue = 0


-- Marketing Segment Strategy Cross-Brand Alignment


-- CREATE TABLE brand_score_metrics (
--     metric_date DATE,
--     segment_id INT,
--     key_message VARCHAR(255),
--     brand_score DECIMAL(5,2)
-- );


-- INSERT INTO brand_score_metrics 
-- (metric_date, segment_id, key_message, brand_score)
-- VALUES
-- ('2024-10-05',1,'Exceptional customer service drives loyalty',85.5),
-- ('2024-10-10',2,'Innovative cloud solutions powering business',92),
-- ('2024-10-15',3,'Quality content with a personal touch',88),
-- ('2024-11-02',2,'Scalable infrastructure to empower enterprises',89),
-- ('2024-11-05',3,'Engaging digital narratives win hearts',81.5),
-- ('2024-11-18',1,'Convenience meets quality in every delivery',87),
-- ('2024-12-01',2,'Seamless cloud integration and security',95),
-- ('2024-12-12',3,'Delivering immersive viewing experiences',82),
-- ('2024-12-20',2,'Advanced analytics for a smarter future',90),
-- ('2024-10-30',3,'A vibrant mix of classic and modern storytelling',79),
-- ('2024-09-20',1,'Pre-Q4 promo boost for holiday season',84),
-- ('2024-10-22',2,'Pioneering technology in a dynamic market',88),
-- ('2024-12-25',3,'Festive specials capture family memories',92),
-- ('2024-11-30',2,'Reliable cloud performance even under pressure',91.5),
-- ('2024-12-28',3,'Entertaining audiences with groundbreaking series',83);

-- SELECT * FROM brand_score_metrics

-- The Marketing team wants to start their evaluation of brand messaging for Q4 2024. Could you provide a list of the key messaging and brand score details recorded between October 1, 2024 and December 31, 2024?
-- Tables
-- Explore data
-- brand_score_metrics(metric_date, segment_id, key_message, brand_score)
-- dim_segment(segment_id, segment_name, description)

-- SELECT
-- 	key_message, brand_score
-- FROM
-- 	brand_score_metrics
-- WHERE
-- 	brand_score between '2024-10-01' AND '2024-12-31' 

-- For a more focused analysis, the Marketing team needs the key messaging and brand score details for the AWS segment (represented by segment_id = 2)
--  in Q4 2024, 
-- but only for records where the brand score is at or above 90. Could you retrieve these details?

-- SELECT 
-- metric_date,
-- key_message, 
-- brand_score
-- FROM 
-- brand_score_metrics
-- where 
-- segment_id = 2 and metric_date between '2024-10-01' AND '2024-12-31' and brand_score > 90

-- To quickly review a snapshot of the findings, the Marketing team would like to see a sample of the key messaging and brand score details 
-- for the Entertainment segment (represented by segment_id = 3)
--  with a brand score above 80. Could you provide the 5 most recent records that meet these criteria?

-- SELECT 
-- 	key_message,
--     brand_score
-- FROM 
-- 	brand_score_metrics
-- WHERE
-- 	segment_id = 3 and brand_score > 80
-- ORDER BY
-- 	metric_date desc 
-- LIMIT 5

-- Prime Video Content Performance by Category

-- CREATE TABLE content_views_daily_agg (
--     content_id INT,
--     category VARCHAR(50),
--     view_date DATE,
--     views INT
-- );

-- INSERT INTO content_views_daily_agg
-- (content_id, category, view_date, views)
-- VALUES
-- (101,'Action','2024-07-15',60000),
-- (101,'Action','2024-08-05',50000),
-- (101,'Action','2024-09-10',300000),
-- (101,'Action','2024-09-20',250000),

-- (102,'Drama','2024-08-12',40000),
-- (102,'Drama','2024-09-15',35000),
-- (102,'Drama','2024-09-25',45000),
-- (102,'Drama','2024-07-20',15000),

-- (103,'Comedy','2024-08-18',25000),
-- (103,'Comedy','2024-08-28',30000),
-- (103,'Comedy','2024-09-05',20000),
-- (103,'Comedy','2024-07-22',15000),

-- (104,'Thriller','2024-08-31',120000),
-- (104,'Thriller','2024-09-12',150000),
-- (104,'Thriller','2024-07-10',50000),

-- (105,'Documentary','2024-08-22',20000),
-- (105,'Documentary','2024-09-25',30000),
-- (105,'Documentary','2024-07-30',10000);


-- What is the aggregated view events across each content category in August 2024? 
-- This information will help the Prime Video team understand which content genres are engaging users during that month.

-- Tables
-- Explore data
-- content_views_daily_agg(content_id, category, view_date, views)

-- SELECT 
-- 	category,
-- 	SUM(views) as total_views
-- from
-- 	content_views_daily_agg
-- where
--     view_date BETWEEN '2024-08-01' AND '2024-08-31'
-- group by
-- 	category
-- order by 
-- 	total_views desc


-- Which content categories accumulated over 100,000 total views during the third quarter of 2024? 
-- This analysis will help identify the genres that are attracting a high volume of viewer engagement.
-- Tables
-- Explore data
-- content_views_daily_agg(content_id, category, view_date, views)

-- SELECT 
-- 	category,
-- 	sum(views) as total_views
-- FROM content_views_daily_agg
-- where
--     view_date BETWEEN '2024-07-01' AND '2024-09-30'
-- group by 
-- 	category
-- having 
-- 	sum(views) > 100000
-- order by 
-- 	sum(views) desc
--     

-- n September 2024, for content categories that received more than 500,000 aggregated views, 
-- what is the total views for the month for each content category?

-- Table
-- Explore data
-- content_views_daily_agg(content_id, category, view_date, views)

-- select 
-- 	category,
-- 	SUM(VIEWS) AS TOTAL
-- FROM 
-- 	content_views_daily_agg
-- where
-- 	view_date between '2024-09-01' and '2024-09-30'
-- group by 
-- 	category
-- having
-- 	SUM(VIEWS) > 500000 
-- ORDER BY 
--     total DESC;


-- Music Discovery Performance for New Artists

-- CREATE TABLE agg_daily_creative_shares (
--     user_id INT,
--     content_type VARCHAR(50),
--     share_count INT,
--     share_date DATE
-- );


-- INSERT INTO agg_daily_creative_shares
-- (user_id, share_date, share_count, content_type)
-- VALUES
-- (101,'2024-04-05',6,'photo'),
-- (101,'2024-04-20',7,'video'),
-- (101,'2024-05-08',5,'photo'),
-- (101,'2024-05-21',4,'video'),
-- (101,'2024-06-10',6,'photo'),

-- (102,'2024-04-08',3,'photo'),
-- (102,'2024-05-11',6,'photo'),
-- (102,'2024-06-05',2,'video'),

-- (103,'2024-04-12',11,'video'),
-- (103,'2024-05-12',3,'photo'),
-- (103,'2024-05-15',3,'video'),
-- (103,'2024-06-06',5,'video'),

-- (104,'2024-04-20',5,'photo'),
-- (104,'2024-04-25',6,'photo'),
-- (104,'2024-05-10',2,'photo'),
-- (104,'2024-05-18',8,'video'),
-- (104,'2024-06-30',3,'video'),

-- (105,'2024-04-02',2,'video'),
-- (105,'2024-05-22',2,'video'),
-- (105,'2024-06-10',2,'video'),

-- (106,'2024-04-01',10,'photo'),
-- (106,'2024-04-10',1,'video'),
-- (106,'2024-05-05',7,'photo'),
-- (106,'2024-05-25',7,'video'),
-- (106,'2024-06-15',8,'photo');

-- Which users shared creative photos or videos (i.e. total sum of shares) more than 10 times in April 2024? 
-- This analysis will help determine which users are highly engaged in content sharing.
-- Tables
-- Explore data
-- agg_daily_creative_shares(user_id, content_type, share_count, share_date)

-- SELECT 
-- user_id 
-- FROM agg_daily_creative_shares
-- where share_date between '2024-04-01' and '2024-04-30'  and content_type IN ('photo', 'video')
-- group by user_id 
-- having
-- 	sum(share_count) > 10


-- Cloud Service Customer Retention and Cost Efficiency


-- Windows Update Adoption and Performance Metrics

-- CREATE TABLE fct_update_installations (
--     user_id INT,
--     installation_date DATE,
--     installation_error BOOLEAN,
--     installation_time_minutes INT
-- );

-- INSERT INTO fct_update_installations
-- (user_id, installation_date, installation_error, installation_time_minutes)
-- VALUES
-- (1,'2024-10-05',0,10),
-- (2,'2024-10-10',1,3),
-- (3,'2024-10-15',0,15),
-- (4,'2024-10-20',0,8),
-- (5,'2024-10-25',1,12),

-- (1,'2024-11-03',0,9),
-- (2,'2024-11-10',0,11),
-- (3,'2024-11-15',1,7),
-- (4,'2024-11-18',0,6),
-- (6,'2024-11-25',0,10),
-- (7,'2024-11-28',0,13),
-- (1,'2024-11-29',0,8),

-- (8,'2024-12-02',0,12),
-- (9,'2024-12-05',0,4),
-- (3,'2024-12-10',0,9),
-- (10,'2024-12-15',1,6),
-- (11,'2024-12-20',0,8),
-- (12,'2024-12-28',0,10),
-- (9,'2024-12-30',0,5);

-- SELECT * FROM fct_update_installations

-- In October 2024, what is the fastest successful (no error) installation time recorded for a Windows update? 
-- This metric will help us benchmark the best-case update performance for our deployment strategy.
-- Tables
-- Explore data
-- fct_update_installations(user_id, installation_date, installation_time_minutes, installation_error)

-- select 
-- min(installation_time_minutes)
-- from fct_update_installations
-- where
-- installation_date between '2024-10-01' and '2024-01-30' and installation_error  = 0


-- In November 2024, how many unique users successfully installed a Windows update without encountering any installation errors? 
-- This figure will help us assess update reliability.

 -- SELECT
--    COUNT(DISTINCT user_id)
--   FROM
--   fct_update_installations
-- WHERE installation_date BETWEEN '2024-11-01' AND '2024-11-31' AND installation_error = 0


-- In December 2024, what is the fastest installation time for Windows updates among users who did not experience any errors? 
-- This metric will directly inform our update communication and deployment strategy to increase adoption rates.

--  SELECT
--    min(installation_time_minutes)
-- FROM
--   fct_update_installations
-- WHERE
--     installation_date BETWEEN '2024-12-01' and '2024-12-31' and installation_error = 0


