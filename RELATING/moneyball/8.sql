SELECT
    s.salary
FROM
    performances AS perf
JOIN
    salaries AS s ON perf.player_id = s.player_id AND perf.year = s.year
WHERE
    perf.year = 2001
ORDER BY
    perf.HR DESC
LIMIT 1;
