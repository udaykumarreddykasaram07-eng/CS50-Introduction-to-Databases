SELECT
    p.first_name,
    p.last_name,
    s.salary,
    perf.HR,
    s.year
FROM
    players AS p
JOIN
    salaries AS s ON p.id = s.player_id
JOIN
    performances AS perf ON p.id = perf.player_id AND s.year = perf.year
ORDER BY
    p.id ASC,
    s.year DESC,
    perf.HR DESC,
    s.salary DESC;
