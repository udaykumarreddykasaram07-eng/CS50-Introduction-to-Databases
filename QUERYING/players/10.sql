SELECT
    first_name,
    last_name,
    ROUND(height / 12.0, 2) AS "Height in Feet"
FROM players
WHERE height >= 75 AND bats = 'L'
ORDER BY height DESC;
