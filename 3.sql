-- EXPLAIN ANALYZE select avg(compensation_from) from vacancy group by area_id;
-- EXPLAIN ANALYZE select avg(compensation_to) from vacancy group by area_id;
-- EXPLAIN ANALYZE select avg((compensation_from + compensation_to) / 2) from vacancy group by area_id;

select avg(compensation_from) from vacancy group by area_id;
select avg(compensation_to) from vacancy group by area_id;
select avg((compensation_from + compensation_to) / 2) from vacancy group by area_id;