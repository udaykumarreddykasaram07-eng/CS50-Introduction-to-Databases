SELECT
    t.name,
    SUM(perf.H) AS "total hits"
FROM
    performances AS perf
JOIN
    teams AS t ON perf.team_id = t.id
WHERE
    perf.year = 2001
GROUP BY
    t.id, t.name
ORDER BY
    "total hits" DESC
LIMIT 5;
