CREATE SCHEMA SILVER;
GO

CREATE TABLE SILVER.listings (
-- surrogate key because the original Id column repeats across all 20 tables
-- so once the tabels are join those Ids will conflict
    listing_sk                  INT IDENTITY(1,1) PRIMARY KEY,
    source_id                   INT,
    city                        NVARCHAR(50),
    day_type                    NVARCHAR(10),
    realSum                     DECIMAL(10,2),
    room_type                   NVARCHAR(50),
    room_shared                 BIT,
    room_private                BIT,
    person_capacity             INT,
    host_is_superhost           BIT,
    multi                       BIT,
    biz                         BIT,
    cleanliness_rating          INT,
    guest_satisfaction_overall  INT,
    bedrooms                    INT,
    dist                        DECIMAL(10,4),
    metro_dist                  DECIMAL(10,4),
    attr_index                  DECIMAL(10,4),
    attr_index_norm             DECIMAL(10,4),
    rest_index                  DECIMAL(10,4),
    rest_index_norm             DECIMAL(10,4),
    lng                         DECIMAL(10,6),
    lat                         DECIMAL(10,6)
);

-- Union all 20 tables tagging city and day_type

INSERT INTO SILVER.listings
(source_id, city, day_type, realSum, room_type, room_shared, room_private, person_capacity,
 host_is_superhost, multi, biz, cleanliness_rating, guest_satisfaction_overall, bedrooms,
 dist, metro_dist, attr_index, attr_index_norm, rest_index, rest_index_norm, lng, lat)

SELECT id, 'Amsterdam', 'weekday', realSum, room_type, room_shared, room_private, person_capacity, host_is_superhost, multi, biz, cleanliness_rating, guest_satisfaction_overall, bedrooms, dist, metro_dist, attr_index, attr_index_norm, rest_index, rest_index_norm, lng, lat FROM AirBnb.BRONZE.amsterdam_weekdays
UNION ALL
SELECT id, 'Amsterdam', 'weekend', realSum, room_type, room_shared, room_private, person_capacity, host_is_superhost, multi, biz, cleanliness_rating, guest_satisfaction_overall, bedrooms, dist, metro_dist, attr_index, attr_index_norm, rest_index, rest_index_norm, lng, lat FROM AirBnb.BRONZE.amsterdam_weekends
UNION ALL
SELECT id, 'Athens', 'weekday', realSum, room_type, room_shared, room_private, person_capacity, host_is_superhost, multi, biz, cleanliness_rating, guest_satisfaction_overall, bedrooms, dist, metro_dist, attr_index, attr_index_norm, rest_index, rest_index_norm, lng, lat FROM AirBnb.BRONZE.athens_weekdays
UNION ALL
SELECT id, 'Athens', 'weekend', realSum, room_type, room_shared, room_private, person_capacity, host_is_superhost, multi, biz, cleanliness_rating, guest_satisfaction_overall, bedrooms, dist, metro_dist, attr_index, attr_index_norm, rest_index, rest_index_norm, lng, lat FROM AirBnb.BRONZE.athens_weekends
UNION ALL
SELECT id, 'Barcelona', 'weekday', realSum, room_type, room_shared, room_private, person_capacity, host_is_superhost, multi, biz, cleanliness_rating, guest_satisfaction_overall, bedrooms, dist, metro_dist, attr_index, attr_index_norm, rest_index, rest_index_norm, lng, lat FROM AirBnb.BRONZE.barcelona_weekdays
UNION ALL
SELECT id, 'Barcelona', 'weekend', realSum, room_type, room_shared, room_private, person_capacity, host_is_superhost, multi, biz, cleanliness_rating, guest_satisfaction_overall, bedrooms, dist, metro_dist, attr_index, attr_index_norm, rest_index, rest_index_norm, lng, lat FROM AirBnb.BRONZE.barcelona_weekends
UNION ALL
SELECT id, 'Berlin', 'weekday', realSum, room_type, room_shared, room_private, person_capacity, host_is_superhost, multi, biz, cleanliness_rating, guest_satisfaction_overall, bedrooms, dist, metro_dist, attr_index, attr_index_norm, rest_index, rest_index_norm, lng, lat FROM AirBnb.BRONZE.berlin_weekdays
UNION ALL
SELECT id, 'Berlin', 'weekend', realSum, room_type, room_shared, room_private, person_capacity, host_is_superhost, multi, biz, cleanliness_rating, guest_satisfaction_overall, bedrooms, dist, metro_dist, attr_index, attr_index_norm, rest_index, rest_index_norm, lng, lat FROM AirBnb.BRONZE.berlin_weekends
UNION ALL
SELECT id, 'Budapest', 'weekday', realSum, room_type, room_shared, room_private, person_capacity, host_is_superhost, multi, biz, cleanliness_rating, guest_satisfaction_overall, bedrooms, dist, metro_dist, attr_index, attr_index_norm, rest_index, rest_index_norm, lng, lat FROM AirBnb.BRONZE.budapest_weekdays
UNION ALL
SELECT id, 'Budapest', 'weekend', realSum, room_type, room_shared, room_private, person_capacity, host_is_superhost, multi, biz, cleanliness_rating, guest_satisfaction_overall, bedrooms, dist, metro_dist, attr_index, attr_index_norm, rest_index, rest_index_norm, lng, lat FROM AirBnb.BRONZE.budapest_weekends
UNION ALL
SELECT id, 'Lisbon', 'weekday', realSum, room_type, room_shared, room_private, person_capacity, host_is_superhost, multi, biz, cleanliness_rating, guest_satisfaction_overall, bedrooms, dist, metro_dist, attr_index, attr_index_norm, rest_index, rest_index_norm, lng, lat FROM AirBnb.BRONZE.lisbon_weekdays
UNION ALL
SELECT id, 'Lisbon', 'weekend', realSum, room_type, room_shared, room_private, person_capacity, host_is_superhost, multi, biz, cleanliness_rating, guest_satisfaction_overall, bedrooms, dist, metro_dist, attr_index, attr_index_norm, rest_index, rest_index_norm, lng, lat FROM AirBnb.BRONZE.lisbon_weekends
UNION ALL
SELECT id, 'London', 'weekday', realSum, room_type, room_shared, room_private, person_capacity, host_is_superhost, multi, biz, cleanliness_rating, guest_satisfaction_overall, bedrooms, dist, metro_dist, attr_index, attr_index_norm, rest_index, rest_index_norm, lng, lat FROM AirBnb.BRONZE.london_weekdays
UNION ALL
SELECT id, 'London', 'weekend', realSum, room_type, room_shared, room_private, person_capacity, host_is_superhost, multi, biz, cleanliness_rating, guest_satisfaction_overall, bedrooms, dist, metro_dist, attr_index, attr_index_norm, rest_index, rest_index_norm, lng, lat FROM AirBnb.BRONZE.london_weekends
UNION ALL
SELECT id, 'Paris', 'weekday', realSum, room_type, room_shared, room_private, person_capacity, host_is_superhost, multi, biz, cleanliness_rating, guest_satisfaction_overall, bedrooms, dist, metro_dist, attr_index, attr_index_norm, rest_index, rest_index_norm, lng, lat FROM AirBnb.BRONZE.paris_weekdays
UNION ALL
SELECT id, 'Paris', 'weekend', realSum, room_type, room_shared, room_private, person_capacity, host_is_superhost, multi, biz, cleanliness_rating, guest_satisfaction_overall, bedrooms, dist, metro_dist, attr_index, attr_index_norm, rest_index, rest_index_norm, lng, lat FROM AirBnb.BRONZE.paris_weekends
UNION ALL
SELECT id, 'Rome', 'weekday', realSum, room_type, room_shared, room_private, person_capacity, host_is_superhost, multi, biz, cleanliness_rating, guest_satisfaction_overall, bedrooms, dist, metro_dist, attr_index, attr_index_norm, rest_index, rest_index_norm, lng, lat FROM AirBnb.BRONZE.rome_weekdays
UNION ALL
SELECT id, 'Rome', 'weekend', realSum, room_type, room_shared, room_private, person_capacity, host_is_superhost, multi, biz, cleanliness_rating, guest_satisfaction_overall, bedrooms, dist, metro_dist, attr_index, attr_index_norm, rest_index, rest_index_norm, lng, lat FROM AirBnb.BRONZE.rome_weekends
UNION ALL
SELECT id, 'Vienna', 'weekday', realSum, room_type, room_shared, room_private, person_capacity, host_is_superhost, multi, biz, cleanliness_rating, guest_satisfaction_overall, bedrooms, dist, metro_dist, attr_index, attr_index_norm, rest_index, rest_index_norm, lng, lat FROM AirBnb.BRONZE.vienna_weekdays
UNION ALL
SELECT id, 'Vienna', 'weekend', realSum, room_type, room_shared, room_private, person_capacity, host_is_superhost, multi, biz, cleanliness_rating, guest_satisfaction_overall, bedrooms, dist, metro_dist, attr_index, attr_index_norm, rest_index, rest_index_norm, lng, lat FROM AirBnb.BRONZE.vienna_weekends;


-- Removing the null values from london tabels
UPDATE SILVER.listings
SET lng = (
    SELECT AVG(lng)
    FROM SILVER.listings
    WHERE city = 'London' AND lng IS NOT NULL
)
WHERE city = 'London' AND lng IS NULL;

-- Standarized the categorical text (trim whitespaces and normalize casing)
UPDATE SILVER.listings
SET room_type = TRIM(room_type);

UPDATE SILVER.listings
SET room_type = CASE
    WHEN room_type COLLATE Latin1_General_CI_AS LIKE 'entire%' THEN 'Entire home/apt'
    WHEN room_type COLLATE Latin1_General_CI_AS LIKE 'private%' THEN 'Private room'
    WHEN room_type COLLATE Latin1_General_CI_AS LIKE 'shared%'  THEN 'Shared room'
    ELSE room_type
END;

-- Check on numeric ranges 
SELECT
    MIN(realSum) AS min_price,
    MAX(realSum) AS max_price,

    MIN(cleanliness_rating) AS min_clean,
    MAX(cleanliness_rating) AS max_clean,

    MIN(guest_satisfaction_overall) AS min_satisfaction,
    MAX(guest_satisfaction_overall) AS max_satisfaction,

    MIN(person_capacity) AS min_capacity,
    MAX(person_capacity) AS max_capacity,

    MIN(bedrooms) AS min_bedrooms,
    MAX(bedrooms) AS max_bedrooms,

    MIN(dist) AS min_dist,
    MAX(dist) AS max_dist,

    MIN(metro_dist) AS min_metro_dist,
    MAX(metro_dist) AS max_metro_dist
FROM SILVER.listings;

-- since there is some concerning numbers in the table I will check on some values
-- bedrooms = 0 
SELECT TOP 10
    source_id, city,room_type,bedrooms,person_capacity,realSum
FROM SILVER.listings
WHERE bedrooms = 0;

-- Check on maximum price
SELECT *
FROM silver.listings
WHERE realSum = (
    SELECT MAX(realSum)
    FROM SILVER.listings
);

-- Compare to other 10 high prices 
SELECT TOP 10 *
FROM SILVER.listings
ORDER BY realSum DESC;

-- Check on minimum distance
SELECT *
FROM SILVER.listings
WHERE metro_dist = (
    SELECT MIN(metro_dist)
    FROM SILVER.listings
);

-- Check other short disc
SELECT TOP 10 *
FROM SILVER.listings
ORDER BY dist ASC;

-- Check for duplication 
SELECT city, day_type, source_id, COUNT(*) AS cnt
FROM SILVER.listings
GROUP BY city, day_type, source_id
HAVING COUNT(*) > 1;

-- Dealing with scraped data 
CREATE TABLE SILVER.scraped_listings (
    listing_sk    INT IDENTITY(1,1) PRIMARY KEY,
    name          NVARCHAR(255),
    city          NVARCHAR(50),
    price         DECIMAL(10,2),
    is_superhost  BIT,
    is_fav        BIT,
    rating        DECIMAL(3,2),
    reviews       INT,
    url           NVARCHAR(500)
);

INSERT INTO SILVER.scraped_listings (name, city, price, is_superhost, is_fav, rating, reviews, url)
SELECT
    TRIM(name),
    TRIM(city),
    price, 
    is_superhost,
    is_fav,
    rating,
    reviews,
    url
FROM AirBnb.BRONZE.airbnb_Scraped_Data;