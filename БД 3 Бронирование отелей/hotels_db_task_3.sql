WITH hotel_avg_price AS (
    SELECT
        h.ID_hotel,
        h.name AS hotel_name,
        AVG(r.price) AS avg_room_price,
        CASE
            WHEN AVG(r.price) < 175 THEN 'Дешевый'
            WHEN AVG(r.price) BETWEEN 175 AND 300 THEN 'Средний'
            ELSE 'Дорогой'
        END AS hotel_category
    FROM Hotel h
    JOIN Room r ON h.ID_hotel = r.ID_hotel
    GROUP BY h.ID_hotel, h.name
),
customer_hotel_categories AS (
    SELECT
        c.ID_customer,
        c.name,
        hap.hotel_category,
        hap.hotel_name
    FROM Customer c
    JOIN Booking b ON c.ID_customer = b.ID_customer
    JOIN Room r ON b.ID_room = r.ID_room
    JOIN hotel_avg_price hap ON r.ID_hotel = hap.ID_hotel
),
customer_preferred_type AS (
    SELECT
        ID_customer,
        name,
        MAX(CASE
                WHEN hotel_category = 'Дорогой' THEN 3
                WHEN hotel_category = 'Средний' THEN 2
                WHEN hotel_category = 'Дешевый' THEN 1
            END) AS pref_priority_code,
        STRING_AGG(DISTINCT hotel_name, ', ') AS visited_hotels
    FROM customer_hotel_categories
    GROUP BY ID_customer, name
)
SELECT
    ID_customer,
    name,
    CASE pref_priority_code
        WHEN 3 THEN 'Дорогой'
        WHEN 2 THEN 'Средний'
        WHEN 1 THEN 'Дешевый'
    END AS preferred_hotel_type,
    visited_hotels
FROM customer_preferred_type
ORDER BY pref_priority_code ASC;