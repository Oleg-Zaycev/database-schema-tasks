WITH CarStats AS (
    SELECT
        c.name AS car_name,
        c.class AS car_class,
        AVG(r.position) AS average_position,
        COUNT(r.race) AS race_count,
        RANK() OVER (PARTITION BY c.class ORDER BY AVG(r.position)) AS class_rank
    FROM Cars c
    JOIN Results r ON r.car = c.name
    GROUP BY c.name, c.class
)
SELECT
    car_name,
    car_class,
    average_position,
    race_count
FROM CarStats
WHERE class_rank = 1
ORDER BY average_position;