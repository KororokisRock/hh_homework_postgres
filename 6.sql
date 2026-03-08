-- Создаем индексы наи внешние ключи между response_to_vacancy и resume/vacancy
-- т.к. кол-во записей в response_to_vacancy 200000, и для ускорения запросов
-- связывающих отклики с вакансиями и резюме создаем индексы.
CREATE INDEX idx_response_vacancy ON response_to_vacancy(vacancy_id);
CREATE INDEX idx_response_resume ON response_to_vacancy(resume_id);

-- Индексы на created_at для оптимизации запросов и их фильтрации по датам
CREATE INDEX idx_vacancy_created ON vacancy(created_at);
CREATE INDEX idx_response_created ON response_to_vacancy(created_at);
CREATE INDEX idx_resume_created ON resume(created_at);

-- Индексы на compensation_from и compensation_to для оптимизации поиска по зарплатам
-- и для ускорения сортировки при ранжировании вакансий или резюме по уровню дохода
CREATE INDEX idx_vacancy_compensation_from ON vacancy(compensation_from);
CREATE INDEX idx_vacancy_compensation_to ON vacancy(compensation_to);

CREATE INDEX idx_resume_compensation_from ON resume(compensation_from);
CREATE INDEX idx_resume_compensation_to ON resume(compensation_to);