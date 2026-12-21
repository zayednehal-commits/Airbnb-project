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
SELECT
	ROUND(MIN(availability_365),2) AS minimum_availability,
    ROUND(MAX(availability_365),2) AS maximum_availability,
    ROUND(AVG(availability_365),2) AS average_availability,
    ROUND(STDDEV_POP(availability_365), 2) AS standard_deviation,
    SUM(CASE
		WHEN availability_365 BETWEEN 0 AND 365
			THEN 1 ELSE 0
		END) AS valid_values,
    SUM(CASE
		WHEN availability_365 NOT BETWEEN 0 AND 365
			THEN 1 ELSE 0
		END) AS invalid_values,
	COUNT(*) - COUNT(availability_365) AS missing_values
FROM listings;

-- Q16. How are Airbnb listings distributed across different
-- levels of annual availability?
SELECT COUNT(*) AS total_listings,
	ROUND((COUNT(id) / (SELECT COUNT(*) FROM listings
      WHERE availability_365 BETWEEN 0 AND 365))*100,2) AS percentage,
	ROUND(AVG(price),2) AS average_price,
CASE
	WHEN availability_365 = 0 THEN "Unavailable"
    WHEN availability_365 BETWEEN 1 AND 90 THEN "Low availability"
    WHEN availability_365 BETWEEN 91 AND 180 THEN "Moderate availability"
    WHEN availability_365 BETWEEN 181 AND 270 THEN "High availability"
    WHEN availability_365 BETWEEN 271 AND 365 THEN "Very High availability"
END AS availability_category
FROM listings
WHERE availability_365 BETWEEN 0 AND 365
GROUP BY availability_category
ORDER BY total_listings DESC;

-- Q17. How do listings that allow instant booking compare with listings
-- that require host approval in terms of price, availability, 
-- and customer ratings?
SELECT 
	COUNT(*) AS total_listings,
	ROUND((COUNT(id) / (SELECT COUNT(*) FROM listings
      WHERE instant_bookable = 0 OR
			instant_bookable = 1))*100,2) AS percentage,
	ROUND(AVG(price),2) AS average_price,
    ROUND(AVG(availability_365),2) AS average_availability,
    ROUND(AVG(review_rate_number),2) AS average_rating,
    CASE
		WHEN instant_bookable = 0 THEN "Host Approval Required"
        WHEN instant_bookable = 1 THEN "Instant Bookable"
	END AS booking_type
FROM listings
WHERE instant_bookable = 0 OR 
		instant_bookable = 1
GROUP BY booking_type
ORDER BY total_listings DESC;

-- Q18.How do different cancellation policies compare in terms of listing prices
-- minimum stay requirements, annual availability, and customer ratings?
SELECT cancellation_policy,
	COUNT(*) AS total_listings,
	ROUND((COUNT(id) / (SELECT COUNT(*) FROM listings
      WHERE cancellation_policy IS NOT NULL))*100,2) AS percentage,
	ROUND(AVG(price),2) AS average_price,
    ROUND(AVG(minimum_nights),2) AS average_minimum_nights,
    ROUND(AVG(availability_365),2) AS average_availability,
    ROUND(AVG(review_rate_number),2) AS average_rating
FROM listings
WHERE cancellation_policy IS NOT NULL
GROUP BY cancellation_policy
ORDER BY total_listings DESC;

-- Q19. What is the overall customer review and rating structure of Airbnb listings in our
-- dataset
SELECT
	SUM(number_of_reviews) AS total_reviews,
    MIN(number_of_reviews) AS minimum_reviews,
    MAX(number_of_reviews) AS maximum_reviews,
    ROUND(AVG(number_of_reviews),2) AS average_reviews,
    ROUND(AVG(reviews_per_month),2) AS average_reviews_per_month,
    ROUND(AVG(review_rate_number),2) AS average_rating,
    SUM(
		CASE WHEN number_of_reviews = 0 THEN 1 ELSE 0
    END ) AS listings_without_reviews,
    SUM(
		CASE WHEN number_of_reviews > 0 THEN 1 ELSE 0
    END ) AS listings_with_reviews,
    SUM(
		CASE WHEN number_of_reviews IS NULL THEN 1 ELSE 0
    END ) AS missing_review_counts
FROM listings;

-- Q20.How are Airbnb listings distributed across different review ratings, and
-- how do their average prices and customer engagement compare?
SELECT review_rate_number,
	COUNT(*) AS total_listings,
	ROUND((COUNT(id) / (SELECT COUNT(*) FROM listings
      WHERE review_rate_number IS NOT NULL))*100,2) AS percentage,
	ROUND(AVG(price),2) AS average_price,
    ROUND(AVG(number_of_reviews),2) AS average_reviews,
    ROUND(AVG(reviews_per_month),2) AS average_reviews_per_month
FROM listings
WHERE review_rate_number IS NOT NULL
GROUP BY review_rate_number
ORDER BY review_rate_number DESC;

-- Q21. Which 10 neighbourhoods have the highest average number of monthly reviews, 
-- considering only neighbourhoods with at least 100 listings with valid monthly 
-- review values?
SELECT neighbourhood,
	neighbourhood_group,
    COUNT(*) AS total_listings,
    SUM(number_of_reviews) AS total_reviews,
    ROUND(AVG(reviews_per_month),2) AS average_reviews_per_month,
    ROUND(AVG(review_rate_number),2) AS average_rating
FROM listings
WHERE reviews_per_month >= 0
    AND neighbourhood IS NOT NULL
GROUP BY neighbourhood, neighbourhood_group
HAVING total_listings >= 100
ORDER BY average_reviews_per_month DESC LIMIT 10;

-- Q22. Which neighbourhoods have an average listing price higher than the overall Airbnb 
-- average price, considering only neighbourhoods with at least 100 listings with valid prices?
WITH neighbourhood_prices AS (
	SELECT 
		neighbourhood_group,
        neighbourhood,
		COUNT(*) AS total_listings,
        AVG(price) AS average_price
    FROM listings
    WHERE price IS NOT NULL AND 
		neighbourhood IS NOT NULL
    GROUP BY neighbourhood_group, neighbourhood
    HAVING total_listings >= 100
)
SELECT neighbourhood_group, neighbourhood,
	total_listings,
	ROUND(average_price,2) AS average_price,
	ROUND((SELECT AVG(price) AS average_price
		FROM listings),2) AS overall_average_price,
	ROUND((average_price - (SELECT ROUND(AVG(price),2) AS average_price
		FROM listings)),2) AS price_difference
FROM neighbourhood_prices
WHERE average_price > (SELECT AVG(price) FROM listings)
ORDER BY price_difference DESC LIMIT 10;

-- Q23.How does each Airbnb listing's price compare with the average listing price of its 
-- respective borough?
SELECT id, neighbourhood_group,
	price,
    ROUND(AVG(price) OVER (PARTITION BY 
		neighbourhood_group
        ),2) AS borough_average,
	ROUND(price - AVG(price) OVER (PARTITION BY 
		neighbourhood_group
        ),2) AS price_difference
FROM listings
WHERE price IS NOT NULL
ORDER BY price_difference DESC;

-- Q24. Which three neighbourhoods have the highest average listing prices within each borough,
-- considering only neighbourhoods with at least 100 listings with valid prices?
WITH neighbourhood_prices AS (
	SELECT neighbourhood_group,
		neighbourhood,
        COUNT(*) AS total_listings,
        AVG(price) AS average_price
	FROM listings
    WHERE price IS NOT NULL
		AND neighbourhood IS NOT NULL
    GROUP BY neighbourhood_group, neighbourhood
    HAVING total_listings >= 100
),
	ranked_neighbourhood AS (
	SELECT neighbourhood_group,
		neighbourhood,
        total_listings,
        average_price AS average_price,
        DENSE_RANK() OVER(
			PARTITION BY neighbourhood_group
            ORDER BY average_price DESC
        ) AS price_rank
	FROM neighbourhood_prices
)
SELECT neighbourhood_group,
	neighbourhood,
    total_listings,
    ROUND(average_price,2) AS average_price,
    price_rank
FROM ranked_neighbourhood
WHERE price_rank <= 3
ORDER BY neighbourhood_group ASC, price_rank ASC;
-- Q24 with one CTE
WITH neighbourhood_prices AS (
	SELECT neighbourhood_group,
		neighbourhood,
        COUNT(*) AS total_listings,
        AVG(price) AS average_price,
		DENSE_RANK() OVER(
			PARTITION BY neighbourhood_group
            ORDER BY AVG(price) DESC
        ) AS price_rank
	FROM listings
    WHERE price IS NOT NULL
		AND neighbourhood IS NOT NULL
    GROUP BY neighbourhood_group, neighbourhood
    HAVING total_listings >= 100
)
SELECT neighbourhood_group,
	neighbourhood,
    total_listings,
    ROUND(average_price,2) AS average_price,
    price_rank
FROM neighbourhood_prices
WHERE price_rank <= 3
ORDER BY neighbourhood_group ASC, price_rank ASC;

-- Q25. How consistent are the reported host listing counts with the actual 
-- number of listings associated with each host ID in our dataset?
WITH host_count AS (
	SELECT id, host_id,
		calculated_host_listings_count AS reported_count,
        COUNT(*) OVER (
			PARTITION BY host_id) AS actual_count
	FROM listings
),
	host_count_status AS (
    SELECT host_id,
		reported_count,
        actual_count,
	CASE
		WHEN reported_count = actual_count THEN "Matching Count"
        WHEN reported_count > actual_count THEN "Reported Count Higher"
        WHEN reported_count < actual_count THEN "Reported Count Lower"
	END AS count_status
    FROM host_count
    WHERE reported_count > 0
)
SELECT count_status, 
	COUNT(*) AS total_listings,
    ROUND(COUNT(host_id) / (SELECT COUNT(*)
		FROM host_count_status)*100,2) AS percentage
FROM host_count_status
GROUP BY count_status
ORDER BY total_listings DESC;
-- More than one-third of the eligible listing record have reported
-- host listing counts that disagree with the observed counts in our
-- dataset.