-- Airbnb Data Analysis Project
-- Step 2: Data Import

USE airbnb;

-- Check MySQL file import permissions
SHOW VARIABLES LIKE 'secure_file_priv';

SHOW VARIABLES LIKE 'local_infile';

-- Import the cleaned Airbnb dataset
-- Copy airbnb_cleaned.csv into the permitted MySQL
-- import directory before executing this query.
-- Update the file path if necessary.
-- Execute only once on an empty listings table.

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/airbnb_cleaned.csv'
INTO TABLE listings
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(
    id,
    @name,
    host_id,
    @host_identity_verified,
    @host_name,
    @neighbourhood_group,
    @neighbourhood,
    @lat,
    @long,
    @country,
    @country_code,
    @instant_bookable,
    @cancellation_policy,
    @room_type,
    @construction_year,
    @price,
    @service_fee,
    @minimum_nights,
    @number_of_reviews,
    @last_review,
    @reviews_per_month,
    @review_rate_number,
    @calculated_host_listings_count,
    @availability_365,
    @price_imputed
)
SET
    name = NULLIF(@name, ''),
    host_identity_verified = NULLIF(@host_identity_verified, ''),
    host_name = NULLIF(@host_name, ''),
    neighbourhood_group = NULLIF(@neighbourhood_group, ''),
    neighbourhood = NULLIF(@neighbourhood, ''),
    lat = NULLIF(@lat, ''),
    `long` = NULLIF(@long, ''),
    country = NULLIF(@country, ''),
    country_code = NULLIF(@country_code, ''),
    instant_bookable = CASE
        WHEN @instant_bookable = 'True' THEN 1
        WHEN @instant_bookable = 'False' THEN 0
        ELSE NULL
    END,
    cancellation_policy = NULLIF(@cancellation_policy, ''),
    room_type = NULLIF(@room_type, ''),
    construction_year = NULLIF(@construction_year, ''),
    price = NULLIF(@price, ''),
    service_fee = NULLIF(@service_fee, ''),
    minimum_nights = NULLIF(@minimum_nights, ''),
    number_of_reviews = NULLIF(@number_of_reviews, ''),
    last_review = NULLIF(@last_review, ''),
    reviews_per_month = NULLIF(@reviews_per_month, ''),
    review_rate_number = CAST(
        NULLIF(@review_rate_number, '') AS DECIMAL(10,0)
    ),
    calculated_host_listings_count = NULLIF(
        @calculated_host_listings_count, ''
    ),
    availability_365 = NULLIF(@availability_365, ''),
    price_imputed = CASE
        WHEN @price_imputed = 'True' THEN 1
        WHEN @price_imputed = 'False' THEN 0
        ELSE NULL
    END;

-- Check for import warnings
SHOW WARNINGS;