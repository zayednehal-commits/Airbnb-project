-- Airbnb Data Analysis Project
-- Step 3: Data Validation

USE airbnb;

-- 1. Verify total number of records
-- Expected: 102058 records

SELECT COUNT(*) AS total_records
FROM listings;


-- 2. Check for duplicate listing IDs
-- Expected: No duplicate IDs

SELECT id, COUNT(*) AS occurrences
FROM listings
GROUP BY id
HAVING COUNT(*) > 1;


-- 3. Preview the imported dataset

SELECT *
FROM listings
LIMIT 10;


-- 4. Verify missing values
-- Expected:
-- Missing prices: 34
-- Missing service fees: 34
-- Missing last reviews: 15834
-- Missing availability: 3633

SELECT
    COUNT(*) - COUNT(price) AS missing_prices,
    COUNT(*) - COUNT(service_fee) AS missing_service_fees,
    COUNT(*) - COUNT(last_review) AS missing_last_reviews,
    COUNT(*) - COUNT(availability_365) AS missing_availability
FROM listings;


-- 5. Verify price imputation
-- Expected:
-- 0 (Not imputed): 101845
-- 1 (Imputed): 213

SELECT price_imputed, COUNT(*) AS total
FROM listings
GROUP BY price_imputed;