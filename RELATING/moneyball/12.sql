WITH
hit_efficient AS (
    SELECT
        p.id,
        p.first_name,
        p.last_name
    FROM
        players AS p
    JOIN
        salaries AS s ON p.id = s.player_id AND s.year = 2001
    JOIN
        performances AS perf ON p.id = perf.player_id AND perf.year = 2001
    WHERE
        perf.H > 0
    ORDER BY
        s.salary * 1.0 / perf.H ASC,
        p.first_name ASC,
        p.last_name ASC
    LIMIT 10
),
rbi_efficient AS (
    SELECT
        p.id,
        p.first_name,
        p.last_name
    FROM
        players AS p
    JOIN
        salaries AS s ON p.id = s.player_id AND s.year = 2001
    JOIN
        performances AS perf ON p.id = perf.player_id AND perf.year = 2001
    WHERE
        perf.RBI > 0
    ORDER BY
        s.salary * 1.0 / perf.RBI ASC,
        p.first_name ASC,
        p.last_name ASC
    LIMIT 10
)
SELECT
    h.first_name,
    h.last_name
FROM
    hit_efficient AS h
JOIN
    rbi_efficient AS r ON h.id = r.id
ORDER BY
    h.id ASC;
