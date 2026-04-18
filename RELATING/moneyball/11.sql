SELECT
    p.first_name,
    p.last_name,
    CAST(s.salary * 1.0 / perf.H AS INTEGER) AS "dollars per hit"
FROM
    players AS p
JOIN
    salaries AS s ON p.id = s.player_id AND s.year = 2001
JOIN
    performances AS perf ON p.id = perf.player_id AND perf.year = 2001
WHERE
    perf.H > 0
ORDER BY
    "dollars per hit",
    p.first_name,
    p.last_name
LIMIT 10;
