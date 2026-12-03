CREATE TABLE IF NOT EXISTS hotels (
    hotel_id INTEGER PRIMARY KEY,
    hotel_name TEXT NOT NULL,
    address TEXT NOT NULL,
    rating REAL,
    rating_count INTEGER,
    base_price_inr REAL,
    final_price_inr REAL,
    room_size_sqft REAL,
    category TEXT,
    amenities TEXT,
    amenity_count INTEGER,
    image_count INTEGER,
    image_urls TEXT
);

CREATE INDEX IF NOT EXISTS idx_hotels_rating
ON hotels(rating);

CREATE INDEX IF NOT EXISTS idx_hotels_final_price
ON hotels(final_price_inr);

CREATE INDEX IF NOT EXISTS idx_hotels_category
ON hotels(category);
PRAGMA table_info(hotels);

SELECT COUNT(*) AS total_hotels
FROM hotels;

SELECT
    hotel_name,
    rating,
    final_price_inr
FROM hotels
ORDER BY rating DESC;

SELECT DISTINCT category
FROM hotels
WHERE category IS NOT NULL;

SELECT
    hotel_name,
    address,
    rating,
    rating_count
FROM hotels
WHERE rating >= 4.0
ORDER BY rating DESC;

SELECT
    hotel_name,
    address,
    final_price_inr,
    rating
FROM hotels
WHERE final_price_inr < 1000
ORDER BY final_price_inr ASC;

SELECT
    hotel_name,
    address,
    final_price_inr
FROM hotels
ORDER BY final_price_inr DESC
LIMIT 10;

SELECT
    category,
    ROUND(AVG(final_price_inr), 2) AS average_price
FROM hotels
GROUP BY category
ORDER BY average_price DESC;

SELECT
    category,
    COUNT(*) AS total_hotels
FROM hotels
GROUP BY category
ORDER BY total_hotels DESC;

SELECT
    hotel_name,
    rating,
    rating_count
FROM hotels
WHERE rating_count >= 100
ORDER BY rating_count DESC;

SELECT
    category,
    COUNT(*) AS hotel_count,
    ROUND(AVG(rating), 2) AS average_rating,
    ROUND(AVG(final_price_inr), 2) AS average_price
FROM hotels
GROUP BY category
ORDER BY average_rating DESC;

SELECT
    hotel_name,
    amenities,
    final_price_inr
FROM hotels
WHERE amenities LIKE '%WiFi%'
   OR amenities LIKE '%Wifi%';
   
   SELECT
    hotel_name,
    amenities,
    final_price_inr
FROM hotels
WHERE amenities LIKE '%AC%'
AND amenities LIKE '%TV%';

SELECT
    hotel_name,
    amenity_count,
    amenities
FROM hotels
WHERE amenity_count > 5
ORDER BY amenity_count DESC;

SELECT
    hotel_name,
    room_size_sqft,
    final_price_inr
FROM hotels
WHERE room_size_sqft >= 150
ORDER BY room_size_sqft DESC;

SELECT
    SUM(CASE WHEN rating IS NULL THEN 1 ELSE 0 END) AS missing_rating,
    SUM(CASE WHEN rating_count IS NULL THEN 1 ELSE 0 END) AS missing_rating_count,
    SUM(CASE WHEN base_price_inr IS NULL THEN 1 ELSE 0 END) AS missing_base_price,
    SUM(CASE WHEN room_size_sqft IS NULL THEN 1 ELSE 0 END) AS missing_room_size,
    SUM(CASE WHEN category IS NULL THEN 1 ELSE 0 END) AS missing_category
FROM hotels;

SELECT
    hotel_name,
    COALESCE(CAST(rating AS TEXT), 'Not Available') AS rating,
    COALESCE(category, 'Not Available') AS category
FROM hotels
LIMIT 50;

SELECT
    hotel_name,
    rating,
    CASE
        WHEN rating >= 4.5 THEN 'Excellent Rating'
        WHEN rating >= 4.0 THEN 'Good Rating'
        WHEN rating >= 3.0 THEN 'Average Rating'
        WHEN rating IS NOT NULL THEN 'Low Rating'
        ELSE 'Rating Not Available'
    END AS rating_category
FROM hotels;

SELECT
    COUNT(*) AS total_hotels,
    ROUND(AVG(final_price_inr), 2) AS average_price,
    MIN(final_price_inr) AS minimum_price,
    MAX(final_price_inr) AS maximum_price
FROM hotels;

SELECT
    hotel_name,
    base_price_inr,
    final_price_inr,
    ROUND(final_price_inr - base_price_inr, 2) AS price_difference
FROM hotels
WHERE base_price_inr IS NOT NULL
ORDER BY price_difference DESC;

SELECT
    hotel_name,
    rating,
    final_price_inr,
    category
FROM hotels
WHERE rating >= 4.0
AND final_price_inr < 1500
ORDER BY rating DESC, final_price_inr ASC;


SELECT
    hotel_id,
    hotel_name,
    address,
    final_price_inr
FROM hotels
WHERE rating IS NULL;

SELECT
    hotel_id,
    hotel_name
FROM hotels
WHERE image_urls IS NULL
OR TRIM(image_urls) = '';

