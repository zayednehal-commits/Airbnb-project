USE airbnb;

-- How many total listings, unique hosts, neighbourhood groups, neighbourhoods, and
-- room types are present?
SELECT COUNT(id) AS total_listings,
	COUNT(DISTINCT host_id) AS unique_hosts,
    COUNT(DISTINCT neighbourhood_group) AS unique_neighbourhood_group,
    COUNT(DISTINCT neighbourhood) AS unique_neighbourhood,
    COUNT(DISTINCT room_type) AS unique_room_type
    FROM listings;
    
-- Which neighbourhood group has the highest number of Airbnb listings?
SELECT neighbourhood_group, COUNT(id) FROM listings
	GROUP BY neighbourhood_group
    ORDER BY COUNT(id) DESC;

-- What percentage of total Airbnb listings does each neighbourhood group account for?
