USE airbnb;

-- Q1. How many total listings, unique hosts, neighbourhood groups, neighbourhoods, and
-- room types are present?
SELECT COUNT(id) AS total_listings,
	COUNT(DISTINCT host_id) AS unique_hosts,
    COUNT(DISTINCT neighbourhood_group) AS unique_neighbourhood_group,
    COUNT(DISTINCT neighbourhood) AS unique_neighbourhood,
    COUNT(DISTINCT room_type) AS unique_room_type
    FROM listings;
    
-- Q2 Which neighbourhood group has the highest number of Airbnb listings?
SELECT neighbourhood_group, COUNT(id) FROM listings
	GROUP BY neighbourhood_group
    ORDER BY COUNT(id) DESC;

-- Q3 What percentage of total Airbnb listings does each neighbourhood group account for?
SELECT neighbourhood_group, COUNT(id) AS total_listings,
    ROUND((COUNT(id) / (SELECT COUNT(*) FROM listings)) * 100,2) AS percentage
    FROM listings
	GROUP BY neighbourhood_group
    ORDER BY COUNT(id) DESC;
-- Manhattan and Brooklyn account for approx 83.50% of all the AirBnB listings.alter
-- Indicating a high geographical concentration.alter

-- Q4 Which room type is the most common among Airbnb listings, and what percentage of
-- total listings does each room type represent?
SELECT room_type, COUNT(id) AS total_listings,
	ROUND((COUNT(id) / (SELECT COUNT(*) FROM listings)) * 100,2) AS percentage
	FROM listings
    GROUP BY room_type
    ORDER BY COUNT(id) DESC;

-- Q5. What is the overall pricing structure of Airbnb listings in our dataset?
SELECT MIN(price) AS minimum_price,
	MAX(price) AS maximum_price,
    ROUND(AVG(price),2) AS average_price,
    ROUND(STDDEV_POP(price),2) AS standard_deviation,
	(SELECT COUNT(price) FROM listings) AS valid_values,
    (SELECT COUNT(*) FROM listings
		WHERE price IS NULL) AS null_values
	FROM listings;
-- below is a simpler and optimized version of the same query
SELECT MIN(price) AS minimum_price,
       MAX(price) AS maximum_price,
       ROUND(AVG(price), 2) AS average_price,
       ROUND(STDDEV_POP(price), 2) AS standard_deviation,
       COUNT(price) AS valid_values,
       COUNT(*) - COUNT(price) AS null_values
FROM listings;

-- Q6. Which borough has the highest average Airbnb listing price?
SELECT neighbourhood_group,
	COUNT(id) AS total_listings,
	MIN(price) AS minimum_price,
	MAX(price) AS maximum_price,
	ROUND(AVG(price), 2) AS average_price,
	ROUND(STDDEV_POP(price), 2) AS standard_deviation
FROM listings
GROUP BY neighbourhood_group
ORDER BY average_price DESC;
-- some observations:
	-- Every borough has the same min and max price
    -- STD.dev is similar across all 5 boriughs

-- Q7. Does the type of accommodation affect the average listing price?
SELECT room_type,
	COUNT(id) AS total_listings,
	MIN(price) AS minimum_price,
	MAX(price) AS maximum_price,
	ROUND(AVG(price), 2) AS average_price,
	ROUND(STDDEV_POP(price), 2) AS standard_deviation
FROM listings
GROUP BY room_type
ORDER BY average_price DESC;
-- Hotel rooms have the highest average listing price at $666.39.
-- Pricing differences across the remaining room types are minimal,
	-- suggesting that accommodation type may have limited association with pricing 
		-- within this dataset.

-- Q8. What is the average listing price for each room type within each borough?
SELECT neighbourhood_group, room_type,
	COUNT(id) AS total_listings,
    ROUND(AVG(price), 2) AS average_price
FROM listings
GROUP BY neighbourhood_group, room_type
ORDER BY neighbourhood_group ASC, average_price DESC;