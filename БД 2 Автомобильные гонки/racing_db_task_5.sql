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
ClassLowPosCount AS (
    SELECT
        car_class,
        COUNT(*) AS low_position_count
    FROM CarStats
    WHERE average_position > 3.0
    GROUP BY car_class
),
ClassTotalRaces AS (
    SELECT
        car_class,
        SUM(race_count) AS total_races
    FROM CarStats
    GROUP BY car_class
),
MaxLowPosCount AS (
    SELECT MAX(low_position_count) AS max_low_position_count
    FROM ClassLowPosCount
)
SELECT
    cs.car_name,
    cs.car_class,
    cs.average_position,
    cs.race_count,
    cs.car_country,
    ctr.total_races,
    clpc.low_position_count
FROM CarStats cs
JOIN ClassLowPosCount clpc ON clpc.car_class = cs.car_class
JOIN ClassTotalRaces ctr ON ctr.car_class = cs.car_class
JOIN MaxLowPosCount mlpc ON clpc.low_position_count = mlpc.max_low_position_count
WHERE cs.average_position > 3.0
ORDER BY clpc.low_position_count DESC, cs.car_class;