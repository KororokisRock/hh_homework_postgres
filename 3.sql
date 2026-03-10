SELECT
avg(compensation_from) AS compensation_from_avg,
avg(compensation_to) AS compensation_to_avg,
avg((COALESCE(compensation_from, compensation_to, 0) + COALESCE(compensation_to, compensation_from, 0))::real / 2) AS compensation_avg
FROM vacancy GROUP BY area_id;
