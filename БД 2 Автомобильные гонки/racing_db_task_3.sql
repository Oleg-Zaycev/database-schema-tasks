WITH CarStats AS (
    SELECT
        c.name,
        c.class,
        AVG(r.position) AS avg_pos,
        COUNT(*) AS races_count
    FROM Cars c
    JOIN Results r ON c.name = r.car
    GROUP BY c.name, c.class
),
ClassStats AS (
    SELECT
        class,
        MIN(avg_pos) AS min_class_avg_pos
    FROM CarStats
    GROUP BY class
),
MinClassAvg AS (
    SELECT MIN(min_class_avg_pos) AS global_min_avg
    FROM ClassStats
)
SELECT
    cs.name AS car_name,
    cs.class AS car_class,
    cs.avg_pos AS average_position,
    cs.races_count AS race_count,
    cl.country AS car_country,
    cs.races_count AS total_races
FROM CarStats cs
JOIN Classes cl ON cs.class = cl.class
JOIN ClassStats cls ON cs.class = cls.class AND cs.avg_pos = cls.min_class_avg_pos
JOIN MinClassAvg mca ON cls.min_class_avg_pos = mca.global_min_avg;