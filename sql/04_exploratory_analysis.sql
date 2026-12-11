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

