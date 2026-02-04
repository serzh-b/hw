INSERT INTO cinemas (id, name, info, is_active, created_at, updated_at)
VALUES (1, 'КиноПарк Центр', 'Современный кинотеатр в центре города', 1, now(), now()),
       (2, 'Galaxy Cinema', 'Большие залы и IMAX', 1, now(), now()),
       (3, 'РетроКино', 'Классические фильмы и артхаус', 0, now(), now());

INSERT INTO customers (id, email, birth_date, name, password, created_at, updated_at)
VALUES (1, 'ivan.petrov@example.com', '1995-04-12', 'Иван Петров', 'hash_pass_1', now(), now()),
       (2, 'anna.smirnova@example.com', '1998-09-23', 'Анна Смирнова', 'hash_pass_2', now(), now()),
       (3, 'dmitry.ivanov@example.com', '2002-01-17', 'Дмитрий Иванов', 'hash_pass_3', now(), now());

INSERT INTO halls (id, name, cinema_id, created_at, updated_at)
VALUES (1, 'Зал №1 (IMAX)', 1, now(), now()),
       (2, 'Зал №2', 1, now(), now()),
       (3, 'Малый зал', 2, now(), now());

INSERT INTO movies (id, name, duration, age, created_at, updated_at)
VALUES (1, 'Интерстеллар', 10140, 12, now(), now()),
       (2, 'Начало', 8880, 16, now(), now()),
       (3, 'Дюна', 9300, 12, now(), now());

INSERT INTO payment_methods (id, name, is_active, created_at, updated_at)
VALUES (1, 'Банковская карта', 1, now(), now());

INSERT INTO payments (id, total_price, customer_id, status, external_id, payment_method_id, created_at, updated_at)
VALUES (1, 120000, 1, 'paid',   'pay_1001', 1, now(), now()),
       (2, 144000, 2, 'paid',   'pay_1002', 1, now(), now()),
       (3, 208000, 3, 'paid',   'pay_1003', 1, now(), now()),
       (4, 120000, 2, 'failed', 'pay_1004', 1, now(), now()),
       (5, 144000, 2, 'paid',   'pay_1005', 1, now(), now()),
       (6, 168000, 3, 'paid',   'pay_1006', 1, now(), now());

INSERT INTO seat_types (id, name, price_modifier, created_at, updated_at)
VALUES (1, 'Стандарт', 100, now(), now()),
       (2, 'Комфорт', 120, now(), now());

INSERT INTO seats (id, seat_type_id, hall_id, coordinates, number, created_at, updated_at)
VALUES (1, 1, 1, '{"x":1,"y":1}', 'A1', now(), now()),
       (2, 1, 1, '{"x":2,"y":1}', 'A2', now(), now()),
       (3, 2, 1, '{"x":3,"y":1}', 'A3', now(), now()),
       (4, 1, 2, '{"x":1,"y":1}', 'B1', now(), now()),
       (5, 1, 2, '{"x":2,"y":1}', 'B2', now(), now()),
       (6, 2, 2, '{"x":3,"y":1}', 'B3', now(), now());

INSERT INTO sessions (id, hall_id, movie_id, default_price, starts_at, created_at, updated_at)
VALUES (1, 1, 1, 120000, '2025-03-10 18:30:00', now(), now()),
       (2, 1, 2, 144000, '2025-03-10 21:30:00', now(), now()),
       (3, 2, 3, 168000, '2025-03-11 19:00:00', now(), now());

INSERT INTO tickets (id, price, payment_id, session_id, seat_id, status, created_at, updated_at)
VALUES (1, 120000, 1, 1, 1, 'finished', now(), now()),
       (2, 144000, 2, 2, 1, 'finished', now(), now()),
       (3, 168000, 3, 3, 4, 'finished', now(), now()),
       (4, 168000, 3, 3, 5, 'finished', now(), now()),
       (5, 144000, 5, 2, 2, 'finished', now(), now()),
       (6, 201600, 6, 3, 6, 'finished', now(), now());