SELECT DISTINCT
    t.name
FROM
    players AS p
JOIN
    performances AS perf ON p.id = perf.player_id
JOIN
    teams AS t ON perf.team_id = t.id
WHERE
    p.first_name = 'Satchel'
    AND p.last_name = 'Paige';
