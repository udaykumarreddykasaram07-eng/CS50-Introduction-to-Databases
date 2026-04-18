SELECT
    p.first_name,
    p.last_name
FROM
    salaries AS s
JOIN
    players AS p ON s.player_id = p.id
ORDER BY
    s.salary DESC
LIMIT 1;
