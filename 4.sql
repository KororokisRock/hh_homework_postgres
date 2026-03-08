-- EXPLAIN ANALYZE SELECT DATE_TRUNC('month', vacancy.created_at) AS month_year_date, COUNT(*) AS vacancy_count
-- FROM vacancy GROUP BY DATE_TRUNC('month', created_at) ORDER BY vacancy_count DESC LIMIT 1;

-- EXPLAIN ANALYZE SELECT DATE_TRUNC('month', resume.created_at) AS month_year_date, COUNT(*) AS resume_count
-- FROM resume GROUP BY DATE_TRUNC('month', created_at) ORDER BY resume_count DESC LIMIT 1;


SELECT DATE_TRUNC('month', vacancy.created_at) AS month_year_date, COUNT(*) AS vacancy_count
FROM vacancy GROUP BY DATE_TRUNC('month', created_at) ORDER BY vacancy_count DESC LIMIT 1;

SELECT DATE_TRUNC('month', resume.created_at) AS month_year_date, COUNT(*) AS resume_count
FROM resume GROUP BY DATE_TRUNC('month', created_at) ORDER BY resume_count DESC LIMIT 1;
