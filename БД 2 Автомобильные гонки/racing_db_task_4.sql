WITH CarStats AS (
    SELECT
        c.name AS car_name,
        c.class AS car_class,
        AVG(r.position) AS average_position,
        COUNT(r.race) AS race_count,
        cls.country AS car_country
    FROM Cars c
    JOIN Results r ON r.car = c.name
    JOIN Classes cls ON cls.class = c.class
    GROUP BY c.name, c.class, cls.country
),
ClassAvg AS (
    SELECT
        car_class,
        AVG(average_position) AS class_avg_position,
        COUNT(*) AS cars_in_class
    FROM CarStats
    GROUP BY car_class
    HAVING COUNT(*) >= 2
)
SELECT
    cs.car_name,
    cs.car_class,
    cs.average_position,
    cs.race_count,
    cs.car_country
FROM CarStats cs
JOIN ClassAvg ca ON ca.car_class = cs.car_class
WHERE cs.average_position < ca.class_avg_position
ORDER BY cs.car_class, cs.average_position;