-- EXPLAIN ANALYZE SELECT v.id, v.title
-- FROM vacancy v
-- JOIN response_to_vacancy r ON v.id = r.vacancy_id
-- WHERE r.created_at - v.created_at <= interval '7 days'
-- GROUP BY v.id, v.title
-- HAVING COUNT(*) > 5;


SELECT v.id, v.title
FROM vacancy v
JOIN response_to_vacancy r ON v.id = r.vacancy_id
WHERE r.created_at - v.created_at <= interval '7 days'
GROUP BY v.id, v.title
HAVING COUNT(*) > 5;
