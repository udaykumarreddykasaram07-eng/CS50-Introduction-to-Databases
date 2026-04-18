SELECT
    perf.year,
    perf.HR
FROM
    performances AS perf
JOIN
    players AS p ON perf.player_id = p.id
WHERE
    p.first_name = 'Ken'
    AND p.last_name = 'Griffey'
    AND p.birth_year = 1969
ORDER BY
    perf.year DESC;
