CREATE TABLE IF NOT EXISTS cinemas (
    id         BIGINT UNSIGNED  NOT NULL PRIMARY KEY,
    name       VARCHAR(255)     NOT NULL,
    info       TEXT             NOT NULL,
    is_active   BOOLEAN         NOT NULL,
    created_at DATETIME         NOT NULL,
    updated_at DATETIME         NOT NULL
);

CREATE TABLE IF NOT EXISTS halls (
    id         BIGINT UNSIGNED  NOT NULL PRIMARY KEY,
    name       VARCHAR(255)     NOT NULL,
    cinema_id   BIGINT UNSIGNED NOT NULL,
    created_at DATETIME         NOT NULL,
    updated_at DATETIME         NOT NULL,
    CONSTRAINT fk_hall_cinema
    FOREIGN KEY (cinema_id) REFERENCES cinemas(id)
);

CREATE TABLE IF NOT EXISTS movies (
    id         BIGINT UNSIGNED NOT NULL PRIMARY KEY,
    name       VARCHAR(255)    NOT NULL,
    duration   BIGINT UNSIGNED NOT NULL,
    age        INT             NOT NULL,
    created_at DATETIME        NOT NULL,
    updated_at DATETIME        NOT NULL
);

-- defaultPrice хранится в формате * 100 (например, 104050 = 1040.50)
CREATE TABLE IF NOT EXISTS sessions (
    id            BIGINT UNSIGNED  NOT NULL PRIMARY KEY,
    hall_id       BIGINT UNSIGNED  NOT NULL,
    movie_id      BIGINT UNSIGNED  NOT NULL,
    default_price BIGINT UNSIGNED  NOT NULL,
    starts_at     DATETIME         NOT NULL,
    created_at    DATETIME         NOT NULL,
    updated_at    DATETIME         NOT NULL,
    CONSTRAINT fk_session_hall
    FOREIGN KEY (hall_id) REFERENCES halls(id),
    CONSTRAINT fk_session_movie
    FOREIGN KEY (movie_id) REFERENCES movies(id)
);

-- priceModifier хранится в процентах (120 = 120% = x1.2)
CREATE TABLE IF NOT EXISTS seat_types (
    id            BIGINT UNSIGNED NOT NULL PRIMARY KEY,
    name          VARCHAR(255)    NOT NULL,
    price_modifier INT            NOT NULL,
    created_at     DATETIME       NOT NULL,
    updated_at     DATETIME       NOT NULL
);

CREATE TABLE IF NOT EXISTS seats (
    id         BIGINT UNSIGNED   NOT NULL PRIMARY KEY,
    seat_type_id BIGINT UNSIGNED NOT NULL,
    hall_id     BIGINT UNSIGNED  NOT NULL,
    coordinates JSON             NOT NULL,
    number     VARCHAR(20)       NOT NULL,
    created_at DATETIME          NOT NULL,
    updated_at DATETIME          NOT NULL,
    CONSTRAINT fk_seat_type
    FOREIGN KEY (seat_type_id) REFERENCES seat_types(id),
    CONSTRAINT fk_seat_hall
    FOREIGN KEY (hall_id) REFERENCES halls(id)
);

CREATE TABLE IF NOT EXISTS customers (
    id         BIGINT UNSIGNED NOT NULL PRIMARY KEY,
    email      VARCHAR(255)    NOT NULL,
    birth_date  DATE           DEFAULT NULL,
    name       VARCHAR(255)    NOT NULL,
    password   VARCHAR(255)    NOT NULL,
    created_at DATETIME        NOT NULL,
    updated_at DATETIME        NOT NULL
);

CREATE TABLE IF NOT EXISTS payment_methods (
    id         BIGINT UNSIGNED NOT NULL PRIMARY KEY,
    name       VARCHAR(255)    NOT NULL,
    is_active   BOOLEAN        NOT NULL,
    created_at DATETIME        NOT NULL,
    updated_at DATETIME        NOT NULL
);

-- totalPrice хранится в формате * 100 (например, 104050 = 1040.50)
CREATE TABLE IF NOT EXISTS payments (
    id              BIGINT UNSIGNED   NOT NULL PRIMARY KEY,
    customer_id      BIGINT UNSIGNED  NOT NULL,
    total_price      BIGINT UNSIGNED  NOT NULL,
    status          VARCHAR(20)       NOT NULL,
    external_id     VARCHAR(255)      NOT NULL,
    payment_method_id BIGINT UNSIGNED NOT NULL,
    created_at      DATETIME          NOT NULL,
    updated_at      DATETIME          NOT NULL,
    CONSTRAINT fk_payment_customer
    FOREIGN KEY (customer_id) REFERENCES customers(id),
    CONSTRAINT fk_payment_method
    FOREIGN KEY (payment_method_id) REFERENCES payment_methods(id)
);

CREATE TABLE IF NOT EXISTS tickets (
    id         BIGINT UNSIGNED  NOT NULL PRIMARY KEY,
    price      BIGINT UNSIGNED  NOT NULL,
    payment_id  BIGINT UNSIGNED NOT NULL,
    session_id  BIGINT UNSIGNED NOT NULL,
    seat_id     BIGINT UNSIGNED NOT NULL,
    status     VARCHAR(20)      NOT NULL,
    created_at DATETIME          NOT NULL,
    updated_at DATETIME          NOT NULL,
    CONSTRAINT fk_ticket_payment
    FOREIGN KEY (payment_id) REFERENCES payments(id),
    CONSTRAINT fk_ticket_session
    FOREIGN KEY (session_id) REFERENCES sessions(id),
    CONSTRAINT fk_ticket_seat
    FOREIGN KEY (seat_id) REFERENCES seats(id)
);
