-- Airbnb Data Analysis Project
-- Step 1: Database and Table Creation

-- Create the Airbnb database
CREATE DATABASE IF NOT EXISTS airbnb;

-- Select the database
USE airbnb;

-- Create the listings table
CREATE TABLE IF NOT EXISTS listings (
    id BIGINT PRIMARY KEY,
    name TEXT,
    host_id BIGINT NOT NULL,
    host_identity_verified VARCHAR(20),
    host_name TEXT,
    neighbourhood_group VARCHAR(50),
    neighbourhood VARCHAR(100),
    lat DOUBLE,
    `long` DOUBLE,
    country VARCHAR(100),
    country_code CHAR(2),
    instant_bookable BOOLEAN,
    cancellation_policy VARCHAR(30),
    room_type VARCHAR(50),
    construction_year INT,
    price DECIMAL(10,2),
    service_fee DECIMAL(10,2),
    minimum_nights INT,
    number_of_reviews INT,
    last_review DATE,
    reviews_per_month DOUBLE,
    review_rate_number INT,
    calculated_host_listings_count INT,
    availability_365 INT,
    price_imputed BOOLEAN NOT NULL
);

-- Verify database and table creation
SHOW DATABASES;

SHOW TABLES;

-- Examine the table structure
DESCRIBE listings;