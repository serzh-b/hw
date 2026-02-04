TRUNCATE TABLE attribute_values, attributes, attribute_types, titles
RESTART IDENTITY CASCADE;

INSERT INTO titles (title)
VALUES ('Матрица'),
       ('Зелёная книга'),
       ('Бегущий по лезвию 2049'),
       ('Оппенгеймер');

INSERT INTO attribute_types (name)
VALUES ('Рецензии'),
       ('Премия'),
       ('Важные даты'),
       ('Служебные даты'),
       ('Рейтинг');

INSERT INTO attributes (type_id, name)
VALUES (1, 'Рецензия кинокритика'),
       (1, 'Отзыв зрителей'),
       (2, 'Оскар'),
       (2, 'Золотой глобус'),
       (3, 'Мировая премьера'),
       (3, 'Премьера в РФ'),
       (3, 'Дата цифрового релиза'),
       (4, 'Рейтинг IMDb'),
       (4, 'Кассовые сборы'),
       (5, 'Количество наград');

INSERT INTO attribute_values (title_id, attribute_id, value_text)
VALUES (1, 1, 'Культовый научно-фантастический фильм, опередивший своё время'),
       (2, 2, 'Трогательная и искренняя история о дружбе');

INSERT INTO attribute_values (title_id, attribute_id, value_boolean)
VALUES (1, 3, TRUE),   -- Матрица получила Оскар
       (2, 3, TRUE),   -- Зелёная книга получила Оскар
       (3, 3, FALSE);  -- Бегущий по лезвию 2049 — нет

INSERT INTO attribute_values (title_id, attribute_id, value_date)
VALUES (1, 5, '1999-03-31'),
       (1, 6, '1999-09-09'),
       (2, 5, '2018-09-11'),
       (2, 6, '2019-01-24'),
       (3, 7, '2024-12-01'),
       (4, 6, '2023-07-20');

INSERT INTO attribute_values (title_id, attribute_id, value_float)
VALUES (1, 8, 8.7),
       (2, 8, 8.2),
       (3, 8, 8.0),
       (1, 9, 463.52),
       (2, 9, 321.75),
       (3, 9, 267.30);

INSERT INTO attribute_values (title_id, attribute_id, value_int)
VALUES (1, 10, 4),
       (2, 10, 5),
       (3, 10, 6);