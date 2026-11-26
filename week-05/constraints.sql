-- COME 381 - Opera Management System
-- Assignment 2 - Section A: Constraints

-- NOT NULL constraints
ALTER TABLE opera
    ALTER COLUMN title SET NOT NULL,
    ALTER COLUMN composer SET NOT NULL,
    ALTER COLUMN duration_minutes SET NOT NULL;

ALTER TABLE artist
    ALTER COLUMN full_name SET NOT NULL,
    ALTER COLUMN role SET NOT NULL;

ALTER TABLE performance
    ALTER COLUMN opera_id SET NOT NULL,
    ALTER COLUMN performance_date SET NOT NULL,
    ALTER COLUMN performance_time SET NOT NULL,
    ALTER COLUMN venue SET NOT NULL;

ALTER TABLE customer
    ALTER COLUMN full_name SET NOT NULL,
    ALTER COLUMN email SET NOT NULL;

ALTER TABLE ticket
    ALTER COLUMN performance_id SET NOT NULL,
    ALTER COLUMN customer_id SET NOT NULL,
    ALTER COLUMN seat_number SET NOT NULL,
    ALTER COLUMN ticket_price SET NOT NULL,
    ALTER COLUMN purchase_date SET NOT NULL;

-- Turkish explanations for NOT NULL rules
COMMENT ON COLUMN opera.title IS 'Opera basligi bos birakilamaz.';
COMMENT ON COLUMN opera.composer IS 'Besteci bilgisi zorunludur.';
COMMENT ON COLUMN opera.duration_minutes IS 'Opera suresi zorunludur.';
COMMENT ON COLUMN artist.full_name IS 'Sanatci adi zorunludur.';
COMMENT ON COLUMN artist.role IS 'Sanatci rolu zorunludur.';
COMMENT ON COLUMN performance.opera_id IS 'Temsil bir operaya bagli olmalidir.';
COMMENT ON COLUMN performance.performance_date IS 'Temsil tarihi zorunludur.';
COMMENT ON COLUMN performance.performance_time IS 'Temsil saati zorunludur.';
COMMENT ON COLUMN performance.venue IS 'Temsil mekani zorunludur.';
COMMENT ON COLUMN customer.full_name IS 'Musteri adi zorunludur.';
COMMENT ON COLUMN customer.email IS 'Musteri e-posta adresi zorunludur.';
COMMENT ON COLUMN ticket.performance_id IS 'Bilet bir temsile bagli olmalidir.';
COMMENT ON COLUMN ticket.customer_id IS 'Bilet bir musteriye bagli olmalidir.';
COMMENT ON COLUMN ticket.seat_number IS 'Koltuk numarasi zorunludur.';
COMMENT ON COLUMN ticket.ticket_price IS 'Bilet fiyati zorunludur.';
COMMENT ON COLUMN ticket.purchase_date IS 'Satin alma tarihi zorunludur.';

-- UNIQUE constraints
ALTER TABLE customer
    ADD CONSTRAINT uq_customer_email UNIQUE (email);

COMMENT ON CONSTRAINT uq_customer_email ON customer
    IS 'Her musterinin e-posta adresi benzersiz olmalidir.';

ALTER TABLE ticket
    ADD CONSTRAINT uq_ticket_performance_seat
    UNIQUE (performance_id, seat_number);

COMMENT ON CONSTRAINT uq_ticket_performance_seat ON ticket
    IS 'Ayni temsilde ayni koltuk iki kez satilamaz.';

-- CHECK constraints: range
ALTER TABLE opera
    ADD CONSTRAINT chk_opera_duration_range
    CHECK (duration_minutes BETWEEN 1 AND 600);

COMMENT ON CONSTRAINT chk_opera_duration_range ON opera
    IS 'Opera suresi 1 ile 600 dakika arasinda olmalidir.';

-- CHECK constraints: allowed values
ALTER TABLE artist
    ADD CONSTRAINT chk_artist_role_allowed
    CHECK (role IN (
        'Soprano', 'Mezzo-soprano', 'Contralto',
        'Tenor', 'Baritone', 'Bass',
        'Conductor', 'Director'
    ));

COMMENT ON CONSTRAINT chk_artist_role_allowed ON artist
    IS 'Sanatci rolu izin verilen rollerden biri olmalidir.';

ALTER TABLE ticket
    ADD CONSTRAINT chk_ticket_price_range
    CHECK (ticket_price BETWEEN 0 AND 1000000);

COMMENT ON CONSTRAINT chk_ticket_price_range ON ticket
    IS 'Bilet fiyati 0 ile 1000000 arasinda olmalidir.';

-- Two-column comparison CHECK
ALTER TABLE ticket
    ADD COLUMN valid_until DATE;

ALTER TABLE ticket
    ADD CONSTRAINT chk_ticket_validity_dates
    CHECK (valid_until IS NULL OR valid_until >= purchase_date);

COMMENT ON COLUMN ticket.valid_until
    IS 'Biletin istege bagli gecerlilik bitis tarihi.';

COMMENT ON CONSTRAINT chk_ticket_validity_dates ON ticket
    IS 'Gecerlilik bitis tarihi satin alma tarihinden once olamaz.';

-- Remove automatically named foreign keys
ALTER TABLE opera_cast DROP CONSTRAINT opera_cast_opera_id_fkey;
ALTER TABLE opera_cast DROP CONSTRAINT opera_cast_artist_id_fkey;
ALTER TABLE performance DROP CONSTRAINT performance_opera_id_fkey;
ALTER TABLE ticket DROP CONSTRAINT ticket_performance_id_fkey;
ALTER TABLE ticket DROP CONSTRAINT ticket_customer_id_fkey;

-- Add named foreign keys with delete policies
ALTER TABLE opera_cast
    ADD CONSTRAINT fk_opera_cast_opera
    FOREIGN KEY (opera_id) REFERENCES opera(opera_id)
    ON DELETE CASCADE;

COMMENT ON CONSTRAINT fk_opera_cast_opera ON opera_cast
    IS 'Opera silinirse oyuncu kadrosu baglantilari da silinir.';

ALTER TABLE opera_cast
    ADD CONSTRAINT fk_opera_cast_artist
    FOREIGN KEY (artist_id) REFERENCES artist(artist_id)
    ON DELETE CASCADE;

COMMENT ON CONSTRAINT fk_opera_cast_artist ON opera_cast
    IS 'Sanatci silinirse kadro baglantilari da silinir.';

ALTER TABLE performance
    ADD CONSTRAINT fk_performance_opera
    FOREIGN KEY (opera_id) REFERENCES opera(opera_id)
    ON DELETE RESTRICT;

COMMENT ON CONSTRAINT fk_performance_opera ON performance
    IS 'Temsili bulunan opera silinemez.';

ALTER TABLE ticket
    ADD CONSTRAINT fk_ticket_performance
    FOREIGN KEY (performance_id) REFERENCES performance(performance_id)
    ON DELETE RESTRICT;

COMMENT ON CONSTRAINT fk_ticket_performance ON ticket
    IS 'Bileti bulunan temsil silinemez.';

ALTER TABLE ticket
    ADD CONSTRAINT fk_ticket_customer
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
    ON DELETE CASCADE;

COMMENT ON CONSTRAINT fk_ticket_customer ON ticket
    IS 'Musteri silinirse ona ait biletler de silinir.';
