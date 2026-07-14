CREATE SCHEMA GOLD;
GO

------ Dimension tables ------ 
-- dim_city
CREATE TABLE GOLD.dim_city (
    city_key   INT IDENTITY(1,1) PRIMARY KEY,
    city_name  NVARCHAR(50) UNIQUE
);

INSERT INTO GOLD.dim_city (city_name)
SELECT DISTINCT city FROM SILVER.listings;

-- dim_day_type
CREATE TABLE GOLD.dim_day_type (
    day_type_key INT IDENTITY(1,1) PRIMARY KEY,
    day_type     NVARCHAR(10) UNIQUE
);

INSERT INTO GOLD.dim_day_type (day_type)
VALUES ('weekday'), ('weekend');

-- dim_room_type
CREATE TABLE GOLD.dim_room_type (
    room_type_key INT IDENTITY(1,1) PRIMARY KEY,
    room_type     NVARCHAR(50),
    room_shared   BIT,
    room_private  BIT
);

INSERT INTO GOLD.dim_room_type (room_type, room_shared, room_private)
SELECT DISTINCT room_type, room_shared, room_private
FROM SILVER.listings;

------ Fact table ------

CREATE TABLE GOLD.fact_listings (
    listing_sk                  INT PRIMARY KEY,
    city_key                    INT FOREIGN KEY REFERENCES gold.dim_city(city_key),
    room_type_key                INT FOREIGN KEY REFERENCES gold.dim_room_type(room_type_key),
    day_type_key                 INT FOREIGN KEY REFERENCES gold.dim_day_type(day_type_key),
    realSum                      DECIMAL(10,2),
    person_capacity              INT,
    host_is_superhost            BIT,
    multi                        BIT,
    biz                          BIT,
    cleanliness_rating           INT,
    guest_satisfaction_overall   INT,
    bedrooms                     INT,
    dist                         DECIMAL(10,4),
    metro_dist                   DECIMAL(10,4),
    attr_index                   DECIMAL(10,4),
    attr_index_norm              DECIMAL(10,4),
    rest_index                   DECIMAL(10,4),
    rest_index_norm              DECIMAL(10,4),
    lng                          DECIMAL(10,6),
    lat                          DECIMAL(10,6)
);

INSERT INTO GOLD.fact_listings
SELECT
    s.listing_sk,
    c.city_key,
    r.room_type_key,
    d.day_type_key,
    s.realSum,
    s.person_capacity,
    s.host_is_superhost,
    s.multi,
    s.biz,
    s.cleanliness_rating,
    s.guest_satisfaction_overall,
    s.bedrooms,
    s.dist,
    s.metro_dist,
    s.attr_index,
    s.attr_index_norm,
    s.rest_index,
    s.rest_index_norm,
    s.lng,
    s.lat
FROM SILVER.listings s
JOIN GOLD.dim_city c       ON s.city = c.city_name
JOIN GOLD.dim_day_type d   ON s.day_type = d.day_type
JOIN GOLD.dim_room_type r  ON s.room_type = r.room_type
                           AND s.room_shared = r.room_shared
                           AND s.room_private = r.room_private;

-- The row numbers in the two tables should match
SELECT COUNT(*) FROM SILVER.listings;      
SELECT COUNT(*) FROM GOLD.fact_listings;   



-- Dealing with scraped tabel

CREATE TABLE GOLD.fact_scraped_listings (
    listing_sk    INT PRIMARY KEY,
    city_key      INT FOREIGN KEY REFERENCES GOLD.dim_city(city_key),
    name          NVARCHAR(255),
    price         DECIMAL(10,2),
    is_superhost  BIT,
    is_fav        BIT,
    rating        DECIMAL(3,2),
    reviews       INT,
    url           NVARCHAR(500)
);

INSERT INTO GOLD.fact_scraped_listings
SELECT s.listing_sk, c.city_key, s.name, s.price, s.is_superhost, s.is_fav, s.rating, s.reviews, s.url
FROM SILVER.scraped_listings s
JOIN GOLD.dim_city c ON s.city = c.city_name;

-- The row numbers in the two tables should match
SELECT COUNT(*) FROM SILVER.scraped_listings;       
SELECT COUNT(*) FROM GOLD.fact_scraped_listings;     
