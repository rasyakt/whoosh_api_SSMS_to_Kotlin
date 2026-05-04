-- ============================================================
-- Whoossh Database Setup for SQL Server
-- Jalankan script ini di SQL Server Management Studio (SSMS)
-- ============================================================

-- Buat database
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'whoossh_db')
BEGIN
    CREATE DATABASE whoossh_db;
END
GO

USE whoossh_db;
GO

-- ============================================================
-- Tabel Users
-- ============================================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'users')
BEGIN
    CREATE TABLE users (
        id INT IDENTITY(1,1) PRIMARY KEY,
        name NVARCHAR(100) NOT NULL,
        email NVARCHAR(150) NOT NULL UNIQUE,
        phone NVARCHAR(20) NOT NULL,
        password NVARCHAR(255) NOT NULL,
        created_at DATETIME DEFAULT GETDATE(),
        updated_at DATETIME DEFAULT GETDATE()
    );
END
GO

-- ============================================================
-- Tabel Stations
-- ============================================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'stations')
BEGIN
    CREATE TABLE stations (
        id INT IDENTITY(1,1) PRIMARY KEY,
        name NVARCHAR(100) NOT NULL,
        code NVARCHAR(10) NOT NULL
    );
END
GO

-- ============================================================
-- Tabel Station Durations (Matrix jarak antar stasiun)
-- ============================================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'station_durations')
BEGIN
    CREATE TABLE station_durations (
        id INT IDENTITY(1,1) PRIMARY KEY,
        from_station_id INT NOT NULL,
        to_station_id INT NOT NULL,
        duration_minutes INT NOT NULL,
        FOREIGN KEY (from_station_id) REFERENCES stations(id),
        FOREIGN KEY (to_station_id) REFERENCES stations(id)
    );
END
GO

-- ============================================================
-- Tabel Bookings
-- ============================================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'bookings')
BEGIN
    CREATE TABLE bookings (
        id INT IDENTITY(1,1) PRIMARY KEY,
        user_id INT NOT NULL,
        booking_code NVARCHAR(20) NOT NULL UNIQUE,
        origin_station NVARCHAR(100) NOT NULL,
        destination_station NVARCHAR(100) NOT NULL,
        departure_date NVARCHAR(50) NOT NULL,
        departure_time NVARCHAR(10) NOT NULL,
        arrival_time NVARCHAR(10) NOT NULL,
        duration INT NOT NULL,
        coach_class NVARCHAR(20) NOT NULL,
        ticket_count INT NOT NULL DEFAULT 1,
        price_per_ticket INT NOT NULL,
        total_price INT NOT NULL,
        selected_carriage INT NOT NULL DEFAULT 1,
        selected_seats NVARCHAR(200) NOT NULL DEFAULT '',
        is_used BIT NOT NULL DEFAULT 0,
        is_paid BIT NOT NULL DEFAULT 0,
        booking_timestamp BIGINT NOT NULL,
        created_at DATETIME DEFAULT GETDATE(),
        FOREIGN KEY (user_id) REFERENCES users(id)
    );
END
GO

-- ============================================================
-- Tabel Promos
-- ============================================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'promos')
BEGIN
    CREATE TABLE promos (
        id INT IDENTITY(1,1) PRIMARY KEY,
        title NVARCHAR(200) NOT NULL,
        description NVARCHAR(500) NOT NULL,
        discount NVARCHAR(50) NOT NULL,
        valid_until NVARCHAR(50) NOT NULL,
        code NVARCHAR(30) NOT NULL,
        min_purchase NVARCHAR(50) DEFAULT '',
        is_active BIT DEFAULT 1
    );
END
GO

-- ============================================================
-- Seed Data: Stations
-- ============================================================
IF NOT EXISTS (SELECT * FROM stations)
BEGIN
    INSERT INTO stations (name, code) VALUES ('Tegalluar', 'TGL');
    INSERT INTO stations (name, code) VALUES ('Padalarang', 'PDL');
    INSERT INTO stations (name, code) VALUES ('Karawang', 'KRW');
    INSERT INTO stations (name, code) VALUES ('Halim', 'HLM');
END
GO

-- ============================================================
-- Seed Data: Station Durations
-- ============================================================
IF NOT EXISTS (SELECT * FROM station_durations)
BEGIN
    -- Tegalluar to others
    INSERT INTO station_durations (from_station_id, to_station_id, duration_minutes) VALUES (1, 1, 0);
    INSERT INTO station_durations (from_station_id, to_station_id, duration_minutes) VALUES (1, 2, 17);
    INSERT INTO station_durations (from_station_id, to_station_id, duration_minutes) VALUES (1, 3, 35);
    INSERT INTO station_durations (from_station_id, to_station_id, duration_minutes) VALUES (1, 4, 52);
    -- Padalarang to others
    INSERT INTO station_durations (from_station_id, to_station_id, duration_minutes) VALUES (2, 1, 17);
    INSERT INTO station_durations (from_station_id, to_station_id, duration_minutes) VALUES (2, 2, 0);
    INSERT INTO station_durations (from_station_id, to_station_id, duration_minutes) VALUES (2, 3, 18);
    INSERT INTO station_durations (from_station_id, to_station_id, duration_minutes) VALUES (2, 4, 35);
    -- Karawang to others
    INSERT INTO station_durations (from_station_id, to_station_id, duration_minutes) VALUES (3, 1, 35);
    INSERT INTO station_durations (from_station_id, to_station_id, duration_minutes) VALUES (3, 2, 18);
    INSERT INTO station_durations (from_station_id, to_station_id, duration_minutes) VALUES (3, 3, 0);
    INSERT INTO station_durations (from_station_id, to_station_id, duration_minutes) VALUES (3, 4, 11);
    -- Halim to others
    INSERT INTO station_durations (from_station_id, to_station_id, duration_minutes) VALUES (4, 1, 52);
    INSERT INTO station_durations (from_station_id, to_station_id, duration_minutes) VALUES (4, 2, 30);
    INSERT INTO station_durations (from_station_id, to_station_id, duration_minutes) VALUES (4, 3, 11);
    INSERT INTO station_durations (from_station_id, to_station_id, duration_minutes) VALUES (4, 4, 0);
END
GO

-- ============================================================
-- Seed Data: Promos
-- ============================================================
IF NOT EXISTS (SELECT * FROM promos)
BEGIN
    INSERT INTO promos (title, description, discount, valid_until, code, min_purchase)
    VALUES ('Diskon Awal Tahun', 'Nikmati diskon spesial untuk perjalanan awal tahun 2026', '15%', '28 Feb 2026', 'NEWYEAR15', 'Rp 500.000');

    INSERT INTO promos (title, description, discount, valid_until, code, min_purchase)
    VALUES ('Promo Weekend', 'Diskon khusus untuk perjalanan akhir pekan', '10%', '31 Des 2026', 'WEEKEND10', 'Rp 300.000');

    INSERT INTO promos (title, description, discount, valid_until, code, min_purchase)
    VALUES ('Flash Sale', 'Harga spesial untuk 100 pembeli pertama setiap hari', '25%', '30 Jun 2026', 'FLASH25', 'Rp 200.000');

    INSERT INTO promos (title, description, discount, valid_until, code, min_purchase)
    VALUES ('Member Baru', 'Diskon untuk pengguna baru Whoosh', '20%', '31 Des 2026', 'NEWUSER20', '');

    INSERT INTO promos (title, description, discount, valid_until, code, min_purchase)
    VALUES ('Promo Lebaran', 'Diskon mudik lebaran bersama Whoosh', '12%', '15 Apr 2026', 'LEBARAN12', 'Rp 400.000');
END
GO

-- ============================================================
-- Tabel Passengers (Daftar Penumpang yang Disimpan)
-- ============================================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'passengers')
BEGIN
    CREATE TABLE passengers (
        id INT IDENTITY(1,1) PRIMARY KEY,
        user_id INT NOT NULL,
        name NVARCHAR(100) NOT NULL,
        identity_no NVARCHAR(50) NOT NULL,
        gender NVARCHAR(10) NOT NULL,
        date_of_birth NVARCHAR(50) NOT NULL,
        passenger_type NVARCHAR(20) NOT NULL,
        discount_type NVARCHAR(20) DEFAULT 'none',
        country NVARCHAR(50) DEFAULT 'Indonesia',
        document_type NVARCHAR(30) DEFAULT 'ID Card',
        expiry_date NVARCHAR(50) DEFAULT '',
        whatsapp NVARCHAR(20) NOT NULL,
        email NVARCHAR(150) NOT NULL,
        is_saved BIT DEFAULT 1,
        created_at DATETIME DEFAULT GETDATE(),
        FOREIGN KEY (user_id) REFERENCES users(id)
    );
END
GO

-- ============================================================
-- Tabel Booking Passengers (Menghubungkan Penumpang ke Booking)
-- ============================================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'booking_passengers')
BEGIN
    CREATE TABLE booking_passengers (
        id INT IDENTITY(1,1) PRIMARY KEY,
        booking_id INT NOT NULL,
        passenger_id INT NULL, -- Bisa null jika input manual tanpa save
        name NVARCHAR(100) NOT NULL,
        identity_no NVARCHAR(50) NOT NULL,
        passenger_type NVARCHAR(20) NOT NULL,
        seat_number NVARCHAR(10) NOT NULL,
        FOREIGN KEY (booking_id) REFERENCES bookings(id),
        FOREIGN KEY (passenger_id) REFERENCES passengers(id)
    );
END
GO

PRINT 'Database whoossh_db berhasil dibuat dan data awal berhasil ditambahkan!';
GO
