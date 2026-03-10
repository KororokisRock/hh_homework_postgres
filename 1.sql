CREATE TYPE work_schedule AS ENUM ('5/2', '2/2', '6/1');
CREATE TYPE work_format AS ENUM ('remote', 'place', 'hybrid');
CREATE TYPE employment_type AS ENUM ('permanent job', 'part-time job', 'internship');


CREATE TABLE area (
	id integer GENERATED ALWAYS AS IDENTITY primary key,
	name text NOT NULL
);


CREATE TABLE specialization (
	id integer GENERATED ALWAYS AS IDENTITY primary key,
	name text NOT NULL
);

CREATE TABLE vacancy (
	id integer GENERATED ALWAYS AS IDENTITY primary key,
	title text NOT NULL,
	created_at timestamp NOT NULL default now(),
	compensation_from integer,
	compensation_to integer,
	specialization_id integer references specialization(id),
	description text,
	experience_in_months integer,
	schedule work_schedule,
	format work_format,
	type employment_type,
	area_id integer references area(id)
);


CREATE TABLE resume (
	id integer GENERATED ALWAYS AS IDENTITY primary key,
	title text NOT NULL,
	created_at timestamp NOT NULL default now(),
	compensation_from integer,
	compensation_to integer,
	specialization_id integer references specialization(id),
	type employment_type,
	format work_format,
	phone_number text,
	email text,
	about_myself text,
	area_id integer references area(id)
);


CREATE TABLE response_to_vacancy (
	id integer GENERATED ALWAYS AS IDENTITY primary key,
	created_at timestamp NOT NULL default now(),
	message text,
	vacancy_id integer references vacancy(id),
	resume_id integer references resume(id),
	viewed_response boolean default false
);