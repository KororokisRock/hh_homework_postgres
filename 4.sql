(SELECT DATE_TRUNC('month', vacancy.created_at) AS month_year_date, COUNT(*) AS count
FROM vacancy GROUP BY DATE_TRUNC('month', created_at) ORDER BY count DESC LIMIT 1)
UNION ALL
(SELECT DATE_TRUNC('month', resume.created_at) AS month_year_date, COUNT(*) AS count
FROM resume GROUP BY DATE_TRUNC('month', created_at) ORDER BY count DESC LIMIT 1);
