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

-- Q9. How many Airbnb listings fall into each of the following price categories?
SELECT COUNT(id) AS total_listings,
	ROUND((COUNT(id) / (SELECT COUNT(*) FROM listings
		WHERE price IS NOT NULL)) * 100,2) AS percentage,
CASE
	WHEN price < 200 THEN "Budget"
    WHEN price < 400 THEN "Economy"
    WHEN price < 600 THEN "Mid-range"
    WHEN price < 800 THEN "Premium"
    WHEN price >= 800 THEN "Luxury" -- or write ELSE Luxury
    END AS price_category
FROM listings
WHERE price IS NOT NULL
GROUP BY price_category;
-- The result is correct as the sum of total_listing = 102024.
	-- Also, the total percentage is 100.
    
-- Q10. Which 10 neighbourhoods have the highest average Airbnb listing prices,
-- considering only neighbourhoods with at least 100 listings with non-NULL prices?
SELECT neighbourhood_group,
	neighbourhood, COUNT(*) AS total_listings,
	ROUND(AVG(price),2) AS average_price
FROM listings
WHERE price IS NOT NULL
	AND neighbourhood IS NOT NULL
GROUP BY neighbourhood_group, neighbourhood
HAVING total_listings >= 100
ORDER BY average_price DESC
LIMIT 10;
-- All ten neighbourhoods have average prices above the overall dataset average of $625.30.

-- Host Analysis
-- Q11. Which hosts have more than one listing in our dataset, and how many listings
-- does each of these hosts have?
SELECT host_id,
	COUNT(*) AS total_listings
FROM listings
GROUP BY host_id
HAVING total_listings > 1
ORDER BY total_listings DESC;

-- Q12.How are listings distributed according to their reported calculated_host_listings_count?
SELECT COUNT(*) AS total_listings,
	ROUND((COUNT(id) / (SELECT COUNT(*) FROM listings
		WHERE calculated_host_listings_count > 0)) * 100,2) AS percentage,
CASE
	WHEN calculated_host_listings_count = 1 THEN "Single-listing host"
    WHEN calculated_host_listings_count BETWEEN 2 AND 5 THEN "Small-scale host"
    WHEN calculated_host_listings_count BETWEEN 6 AND 10 THEN "Medium-scale host"
    WHEN calculated_host_listings_count > 10 THEN "Large-scale host"
END AS host_listing_category
FROM listings
WHERE calculated_host_listings_count > 0
GROUP BY host_listing_category
ORDER BY total_listings DESC;

-- Q13. What percentage of Airbnb listings are associated with verified and 
-- unconfirmed hosts, and how do their average listing prices and review ratings 
-- compare?
SELECT host_identity_verified,
	ROUND((COUNT(*) / (SELECT COUNT(*) FROM listings
		WHERE host_identity_verified IS NOT NULL))*100,2) AS percentage_listing,
	COUNT(*) AS total_listings,
    ROUND(AVG(price),2) AS average_price,
    ROUND(AVG(review_rate_number),2) AS average_rating
FROM listings
WHERE host_identity_verified IS NOT NULL
GROUP BY host_identity_verified
ORDER BY total_listings DESC;

-- Q14.Which borough has the highest percentage of listings associated with verified hosts?
SELECT neighbourhood_group,
	COUNT(*) AS total_listings,
    SUM(CASE
		WHEN host_identity_verified = 'verified' 
			THEN 1 ELSE 0
		END) AS verified_listings,
	SUM(CASE
		WHEN host_identity_verified = 'unconfirmed' 
			THEN 1 ELSE 0
		END) AS unconfirmed_listings,
	ROUND((SUM(CASE
		WHEN host_identity_verified = 'verified' 
			THEN 1 ELSE 0
		END) / COUNT(*))*100,2) AS verified_percentage
FROM listings
WHERE host_identity_verified IS NOT NULL
GROUP BY neighbourhood_group
ORDER BY verified_percentage DESC;

-- Q15. What is the overall availability structure of Airbnb listings throughout the year?
