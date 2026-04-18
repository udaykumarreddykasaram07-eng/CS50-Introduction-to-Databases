SELECT
    t.name,
    ROUND(AVG(s.salary), 2) AS "average salary"
FROM
    salaries AS s
JOIN
    teams AS t ON s.team_id = t.id
WHERE
    s.year = 2001
GROUP BY
    t.id, t.name
ORDER BY
    "average salary" ASC
LIMIT 5;
