-- COME 381 - Assignment 2 - Section B
-- Deliberate constraint violation tests

\set VERBOSITY verbose
\set ON_ERROR_STOP off

-- Prepare a clean and repeatable test dataset
\echo '=== PREPARATION ==='

TRUNCATE TABLE ticket, opera_cast, performance, customer, artist, opera
RESTART IDENTITY CASCADE;

INSERT INTO opera (title, composer, duration_minutes, premiere_date)
VALUES
('The Magic Flute', 'Mozart', 150, '1791-09-30'),
('Carmen', 'Bizet', 160, '1875-03-03');

INSERT INTO artist (full_name, role, birth_date)
VALUES
('Anna Example', 'Soprano', '1990-01-01'),
('John Example', 'Tenor', '1985-05-10');

INSERT INTO customer (full_name, email, phone)
VALUES ('Test Customer', 'test@example.com', '5550000000');

INSERT INTO performance
(opera_id, performance_date, performance_time, venue)
VALUES (1, '2026-12-01', '19:00', 'Main Hall');

INSERT INTO opera_cast (opera_id, artist_id)
VALUES (1, 1);

INSERT INTO ticket
(performance_id, customer_id, seat_number, ticket_price, purchase_date)
VALUES (1, 1, 'A1', 100, '2026-11-01');

-- TEST 1: NOT NULL - opera.title
-- Expected SQLSTATE: 23502
\echo '=== TEST 1: NOT NULL opera.title - Expected 23502 ==='
INSERT INTO opera (composer, duration_minutes)
VALUES ('Verdi', 120);

-- TEST 2: NOT NULL - opera.composer
-- Expected SQLSTATE: 23502
\echo '=== TEST 2: NOT NULL opera.composer - Expected 23502 ==='
INSERT INTO opera (title, duration_minutes)
VALUES ('Aida', 120);

-- TEST 3: NOT NULL - opera.duration_minutes
-- Expected SQLSTATE: 23502
\echo '=== TEST 3: NOT NULL opera.duration_minutes - Expected 23502 ==='
INSERT INTO opera (title, composer)
VALUES ('Otello', 'Verdi');

-- TEST 4: NOT NULL - artist.full_name
-- Expected SQLSTATE: 23502
\echo '=== TEST 4: NOT NULL artist.full_name - Expected 23502 ==='
INSERT INTO artist (role) VALUES ('Soprano');

-- TEST 5: NOT NULL - artist.role
-- Expected SQLSTATE: 23502
\echo '=== TEST 5: NOT NULL artist.role - Expected 23502 ==='
INSERT INTO artist (full_name) VALUES ('Missing Role');

-- TEST 6: NOT NULL - performance.opera_id
-- Expected SQLSTATE: 23502
\echo '=== TEST 6: NOT NULL performance.opera_id - Expected 23502 ==='
INSERT INTO performance (performance_date, performance_time, venue)
VALUES ('2026-12-02', '19:00', 'Small Hall');

-- TEST 7: NOT NULL - performance.performance_date
-- Expected SQLSTATE: 23502
\echo '=== TEST 7: NOT NULL performance.performance_date - Expected 23502 ==='
INSERT INTO performance (opera_id, performance_time, venue)
VALUES (1, '19:00', 'Small Hall');

-- TEST 8: NOT NULL - performance.performance_time
-- Expected SQLSTATE: 23502
\echo '=== TEST 8: NOT NULL performance.performance_time - Expected 23502 ==='
INSERT INTO performance (opera_id, performance_date, venue)
VALUES (1, '2026-12-02', 'Small Hall');

-- TEST 9: NOT NULL - performance.venue
-- Expected SQLSTATE: 23502
\echo '=== TEST 9: NOT NULL performance.venue - Expected 23502 ==='
INSERT INTO performance (opera_id, performance_date, performance_time)
VALUES (1, '2026-12-02', '19:00');

-- TEST 10: NOT NULL - customer.full_name
-- Expected SQLSTATE: 23502
\echo '=== TEST 10: NOT NULL customer.full_name - Expected 23502 ==='
INSERT INTO customer (email) VALUES ('missingname@example.com');

-- TEST 11: NOT NULL - customer.email
-- Expected SQLSTATE: 23502
\echo '=== TEST 11: NOT NULL customer.email - Expected 23502 ==='
INSERT INTO customer (full_name) VALUES ('Missing Email');

-- TEST 12: NOT NULL - ticket.performance_id
-- Expected SQLSTATE: 23502
\echo '=== TEST 12: NOT NULL ticket.performance_id - Expected 23502 ==='
INSERT INTO ticket (customer_id, seat_number, ticket_price, purchase_date)
VALUES (1, 'B1', 100, '2026-11-01');

-- TEST 13: NOT NULL - ticket.customer_id
-- Expected SQLSTATE: 23502
\echo '=== TEST 13: NOT NULL ticket.customer_id - Expected 23502 ==='
INSERT INTO ticket (performance_id, seat_number, ticket_price, purchase_date)
VALUES (1, 'B2', 100, '2026-11-01');

-- TEST 14: NOT NULL - ticket.seat_number
-- Expected SQLSTATE: 23502
\echo '=== TEST 14: NOT NULL ticket.seat_number - Expected 23502 ==='
INSERT INTO ticket (performance_id, customer_id, ticket_price, purchase_date)
VALUES (1, 1, 100, '2026-11-01');

-- TEST 15: NOT NULL - ticket.ticket_price
-- Expected SQLSTATE: 23502
\echo '=== TEST 15: NOT NULL ticket.ticket_price - Expected 23502 ==='
INSERT INTO ticket (performance_id, customer_id, seat_number, purchase_date)
VALUES (1, 1, 'B3', '2026-11-01');

-- TEST 16: NOT NULL - ticket.purchase_date
-- Expected SQLSTATE: 23502
\echo '=== TEST 16: NOT NULL ticket.purchase_date - Expected 23502 ==='
INSERT INTO ticket (performance_id, customer_id, seat_number, ticket_price)
VALUES (1, 1, 'B4', 100);

-- TEST 17: UNIQUE - customer email
-- Expected SQLSTATE: 23505
\echo '=== TEST 17: UNIQUE customer.email - Expected 23505 ==='
INSERT INTO customer (full_name, email)
VALUES ('Duplicate Email', 'test@example.com');

-- TEST 18: COMPOSITE UNIQUE - performance and seat
-- Expected SQLSTATE: 23505
\echo '=== TEST 18: UNIQUE ticket(performance_id, seat_number) - Expected 23505 ==='
INSERT INTO ticket
(performance_id, customer_id, seat_number, ticket_price, purchase_date)
VALUES (1, 1, 'A1', 150, '2026-11-02');

-- TEST 19: CHECK - opera duration range
-- Expected SQLSTATE: 23514
\echo '=== TEST 19: CHECK opera.duration_minutes - Expected 23514 ==='
INSERT INTO opera (title, composer, duration_minutes)
VALUES ('Invalid Duration', 'Composer', 0);

-- TEST 20: CHECK - artist allowed role
-- Expected SQLSTATE: 23514
\echo '=== TEST 20: CHECK artist.role - Expected 23514 ==='
INSERT INTO artist (full_name, role)
VALUES ('Invalid Artist', 'Painter');

-- TEST 21: CHECK - ticket price range
-- Expected SQLSTATE: 23514
\echo '=== TEST 21: CHECK ticket.ticket_price - Expected 23514 ==='
INSERT INTO ticket
(performance_id, customer_id, seat_number, ticket_price, purchase_date)
VALUES (1, 1, 'C1', -10, '2026-11-02');

-- TEST 22: CHECK - validity end date before purchase date
-- Expected SQLSTATE: 23514
\echo '=== TEST 22: CHECK ticket.valid_until - Expected 23514 ==='
INSERT INTO ticket
(performance_id, customer_id, seat_number, ticket_price, purchase_date, valid_until)
VALUES (1, 1, 'C2', 100, '2026-11-10', '2026-11-09');

-- TEST 23: FOREIGN KEY - nonexistent opera
-- Expected SQLSTATE: 23503
\echo '=== TEST 23: FOREIGN KEY performance.opera_id - Expected 23503 ==='
INSERT INTO performance
(opera_id, performance_date, performance_time, venue)
VALUES (9999, '2026-12-03', '20:00', 'Main Hall');

-- TEST 24: FOREIGN KEY - delete a parent with dependent performance
-- Expected SQLSTATE: 23503
\echo '=== TEST 24: FOREIGN KEY opera referenced by performance - Expected 23503 ==='
DELETE FROM opera WHERE opera_id = 1;

-- TEST 25: CHECK boundary - minimum duration is accepted
-- Expected: OK
\echo '=== TEST 25: CHECK boundary duration = 1 - Expected OK ==='
INSERT INTO opera (title, composer, duration_minutes)
VALUES ('One Minute Opera', 'Composer', 1);

-- TEST 26: CHECK boundary - same purchase and validity date is accepted
-- Expected: OK
\echo '=== TEST 26: CHECK boundary same dates - Expected OK ==='
INSERT INTO ticket
(performance_id, customer_id, seat_number, ticket_price, purchase_date, valid_until)
VALUES (1, 1, 'D1', 100, '2026-11-10', '2026-11-10');

-- TEST 27: NULL in nullable CHECK column
-- Expected: OK (CHECK accepts UNKNOWN when valid_until is NULL)
\echo '=== TEST 27: NULL valid_until - Expected OK ==='
INSERT INTO ticket
(performance_id, customer_id, seat_number, ticket_price, purchase_date, valid_until)
VALUES (1, 1, 'D2', 100, '2026-11-10', NULL);

\echo '=== ALL VIOLATION TESTS FINISHED ==='

-- TEST 28: FOREIGN KEY - nonexistent opera in opera_cast
-- Expected SQLSTATE: 23503
\echo '=== TEST 28: FOREIGN KEY opera_cast.opera_id - Expected 23503 ==='
INSERT INTO opera_cast (opera_id, artist_id)
VALUES (9999, 1);

-- TEST 29: FOREIGN KEY - nonexistent artist in opera_cast
-- Expected SQLSTATE: 23503
\echo '=== TEST 29: FOREIGN KEY opera_cast.artist_id - Expected 23503 ==='
INSERT INTO opera_cast (opera_id, artist_id)
VALUES (1, 9999);

-- TEST 30: FOREIGN KEY - nonexistent performance in ticket
-- Expected SQLSTATE: 23503
\echo '=== TEST 30: FOREIGN KEY ticket.performance_id - Expected 23503 ==='
INSERT INTO ticket
(performance_id, customer_id, seat_number, ticket_price, purchase_date)
VALUES (9999, 1, 'E1', 100, '2026-11-10');

-- TEST 31: FOREIGN KEY - nonexistent customer in ticket
-- Expected SQLSTATE: 23503
\echo '=== TEST 31: FOREIGN KEY ticket.customer_id - Expected 23503 ==='
INSERT INTO ticket
(performance_id, customer_id, seat_number, ticket_price, purchase_date)
VALUES (1, 9999, 'E2', 100, '2026-11-10');

\echo '=== ALL VIOLATION TESTS FINISHED ==='
