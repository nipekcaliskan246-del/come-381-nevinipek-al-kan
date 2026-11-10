-- Opera Management System - Assignment 1

CREATE TABLE IF NOT EXISTS opera (
    opera_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title VARCHAR(150),
    composer VARCHAR(150),
    duration_minutes INTEGER,
    premiere_date DATE
);

CREATE TABLE IF NOT EXISTS artist (
    artist_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name VARCHAR(150),
    role VARCHAR(100),
    birth_date DATE
);

CREATE TABLE IF NOT EXISTS opera_cast (
    opera_id INTEGER REFERENCES opera(opera_id),
    artist_id INTEGER REFERENCES artist(artist_id),
    PRIMARY KEY (opera_id, artist_id)
);

CREATE TABLE IF NOT EXISTS performance (
    performance_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    opera_id INTEGER REFERENCES opera(opera_id),
    performance_date DATE,
    performance_time TIME,
    venue VARCHAR(150)
);

CREATE TABLE IF NOT EXISTS customer (
    customer_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name VARCHAR(150),
    email VARCHAR(150),
    phone VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS ticket (
    ticket_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    performance_id INTEGER REFERENCES performance(performance_id),
    customer_id INTEGER REFERENCES customer(customer_id),
    seat_number VARCHAR(20),
    ticket_price NUMERIC(10,2),
    purchase_date DATE
);