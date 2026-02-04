SELECT
    m.id,
    m.name,
    SUM(t.price) / 100 AS total_sum
FROM movie m
         JOIN session s
              ON m.id = s.movieId
         JOIN ticket t
              ON s.id = t.sessionId
WHERE t.status = 'finished'
GROUP BY
    m.id,
    m.name
ORDER BY total_sum DESC
    LIMIT 1;