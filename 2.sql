WITH test_data AS (
    SELECT 
	generate_series(1, 80),
        md5(random()::text) as name
)
INSERT INTO area (
    name
)
SELECT 
    name
FROM test_data;


WITH test_data AS (
    SELECT 
	    generate_series(1, 20000),
        md5(random()::text) as title,
        round((random() * 100000)::int, -3) as salary,
        md5(random()::text) as description,
        floor(random() * 12 + 1)::int as experience_in_months,
        (SELECT unnest(enum_range(NULL::work_schedule)) ORDER BY random() LIMIT 1) as schedule,
        (SELECT unnest(enum_range(NULL::work_format)) ORDER BY random() LIMIT 1) as format,
        (SELECT unnest(enum_range(NULL::employment_type)) ORDER BY random() LIMIT 1) as type,
        timestamp '2022-01-01' + random() * (timestamp '2025-01-01' - timestamp '2022-01-01') as created_at,
        floor(random() * 80 + 1)::int as area_id
)
INSERT INTO vacancy (
    title, 
    created_at, 
    compensation_from, 
    compensation_to, 
    description, 
    experience_in_months, 
    schedule, 
    format, 
    type,
    area_id
)
SELECT
    title, 
    created_at, 
    salary, 
    salary + (random() * 15000)::int,
    description, 
    experience_in_months, 
    schedule, 
    format, 
    type,
    area_id
FROM test_data;


WITH test_data AS (
    SELECT 
	generate_series(1, 200),
        md5(random()::text) as name
)
INSERT INTO specialization (
    name
)
SELECT 
    name
FROM test_data;


WITH test_data AS (
    SELECT 
	generate_series(1, 200000),
        md5(random()::text) as title,
        timestamp '2022-01-01' + random() * (timestamp '2025-01-01' - timestamp '2022-01-01') as created_at,
        round((random() * 100000)::int, -3) as salary,
        floor(random() * 200 + 1)::int as specialization_id,
        (SELECT unnest(enum_range(NULL::employment_type)) ORDER BY random() LIMIT 1) as type,
        (SELECT unnest(enum_range(NULL::work_format)) ORDER BY random() LIMIT 1) as format,
        md5(random()::text) as phone_number,
        md5(random()::text) as email,
        md5(random()::text) as about_myself,
        floor(random() * 80 + 1)::int as area_id
)
INSERT INTO resume (
    title, 
    created_at, 
    compensation_from, 
    compensation_to, 
    specialization_id, 
    type, 
    format, 
    phone_number, 
    email,
    about_myself,
    area_id
)
SELECT 
    title, 
    created_at, 
    salary, 
    salary + (random() * 25000)::int, 
    specialization_id, 
    type, 
    format, 
    phone_number, 
    email,
    about_myself,
    area_id
FROM test_data;


WITH test_data AS (
    SELECT 
	generate_series(1, 200000),
        md5(random()::text) as message,
        random() < 0.5 as viewed_response
)
INSERT INTO response_to_vacancy (message, viewed_response)
SELECT 
    message,
    viewed_response
FROM test_data;


WITH random_pairs AS (
    SELECT 
        rtv.id,
        v.id AS vacancy_id,
        r.id AS resume_id,
        GREATEST(v.created_at, r.created_at) AS max_date
    FROM response_to_vacancy rtv
    CROSS JOIN (
        SELECT id, created_at 
        FROM vacancy 
        ORDER BY random() 
        LIMIT 1
    ) v
    CROSS JOIN (
        SELECT id, created_at 
        FROM resume 
        ORDER BY random() 
        LIMIT 1
    ) r
    WHERE rtv.vacancy_id IS NULL
    LIMIT 200000
)
UPDATE response_to_vacancy rtv
SET 
    vacancy_id = rp.vacancy_id,
    resume_id = rp.resume_id,
    created_at = rp.max_date + random() * ('2025-01-01'::timestamp - rp.max_date)
FROM random_pairs rp
WHERE rtv.id = rp.id;
