-- Section D: Ornek veri seti
-- Tum tablolarda 5-15 arasinda kayit bulunmasi hedeflenmistir.

TRUNCATE TABLE ticket, performance, opera_cast, customer, artist, opera
RESTART IDENTITY CASCADE;

-- 5 opera
INSERT INTO opera (title, composer, duration_minutes, premiere_date) VALUES
('Carmen', 'Bizet', 150, '1875-03-03'),
('La Traviata', 'Verdi', 120, '1853-03-06'),
('Aida', 'Verdi', 165, '1871-12-24'),
('Rigoletto', 'Verdi', 150, '1851-03-11'),
('Tosca', 'Puccini', 125, '1900-01-14');

-- 6 sanatci
INSERT INTO artist (full_name, role, birth_date) VALUES
('Anna Yilmaz', 'Soprano', '1990-04-12'),
('Marco Demir', 'Tenor', '1985-08-20'),
('Elena Kaya', 'Mezzo-soprano', '1992-02-15'),
('Luca Arslan', 'Baritone', '1988-11-03'),
('Sara Aydin', 'Soprano', '1995-06-25'),
('Paolo Can', 'Bass', '1982-09-17');

-- 5 musteri
INSERT INTO customer (full_name, email, phone) VALUES
('Ayse Demir', 'ayse@example.com', '5551111111'),
('Mehmet Kaya', 'mehmet@example.com', '5552222222'),
('Zeynep Arslan', 'zeynep@example.com', '5553333333'),
('Can Yilmaz', 'can@example.com', '5554444444'),
('Ece Aydin', 'ece@example.com', '5555555555');

-- 5 performans
INSERT INTO performance (opera_id, performance_date, performance_time, venue) VALUES
(1, '2027-01-10', '19:00', 'Main Hall'),
(2, '2027-01-11', '19:30', 'City Theatre'),
(3, '2027-01-12', '20:00', 'Main Hall'),
(4, '2027-01-13', '19:00', 'Opera House'),
(5, '2027-01-14', '20:00', 'City Theatre');

-- Opera ve sanatci iliskileri
INSERT INTO opera_cast (opera_id, artist_id) VALUES
(1, 1),
(1, 2),
(2, 1),
(2, 2),
(2, 3),
(3, 1),
(3, 2),
(3, 4),
(4, 1),
(4, 3),
(5, 5),
(5, 6);

-- 5 bilet
INSERT INTO ticket (performance_id, customer_id, seat_number, ticket_price, purchase_date) VALUES
(1, 1, 'A1', 150, '2026-11-01'),
(2, 2, 'A2', 180, '2026-11-02'),
(3, 3, 'B1', 200, '2026-11-03'),
(4, 4, 'B2', 175, '2026-11-04'),
(5, 5, 'C1', 160, '2026-11-05');
