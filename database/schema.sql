
-- Smart Beauty Artist Recommendation Platform
-- Database Schema - MySQL 5.7.24

CREATE DATABASE IF NOT EXISTS smart_beauty_db
CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE smart_beauty_db;

-- 1. Artists Table

CREATE TABLE artists (
    artist_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    whatsapp_number VARCHAR(20) NOT NULL,
    service_category ENUM('makeup', 'hair', 'both') NOT NULL,
    min_regular_price DECIMAL(10, 2) NULL,
    max_regular_price DECIMAL(10, 2) NULL,
    bridal_price_start DECIMAL(10, 2) NULL,
    salon_name VARCHAR(150) NULL,
    portfolio_url TEXT NOT NULL,
    consent_agreed TINYINT(1) NOT NULL,
    submitted_at DATETIME NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2. Artist Locations Table

CREATE TABLE artist_locations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    artist_id INT NOT NULL,
    location_type ENUM('client_home', 'salon', 'studio', 'artist_home') NOT NULL,
    area_code ENUM('north', 'central', 'south') NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UNIQUE KEY uq_artist_location_area (artist_id, location_type, area_code),

    CONSTRAINT fk_locations_artist
        FOREIGN KEY (artist_id) REFERENCES artists(artist_id)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3. Artist Images Table

CREATE TABLE artist_images (
    image_id INT AUTO_INCREMENT PRIMARY KEY,
    artist_id INT NOT NULL,
    image_url TEXT NOT NULL,
    is_profile_avatar TINYINT(1) NOT NULL DEFAULT 0,
    sort_order INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_images_artist
        FOREIGN KEY (artist_id) REFERENCES artists(artist_id)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 4. Users Table

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 5. Reviews Table

CREATE TABLE reviews (
    review_id INT AUTO_INCREMENT PRIMARY KEY,
    artist_id INT NOT NULL,
    user_id INT NOT NULL,
    rating TINYINT NOT NULL,
    comment TEXT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UNIQUE KEY uq_artist_user_review (artist_id, user_id),

    CONSTRAINT fk_reviews_artist
        FOREIGN KEY (artist_id) REFERENCES artists(artist_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_reviews_user
        FOREIGN KEY (user_id) REFERENCES users(user_id)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;