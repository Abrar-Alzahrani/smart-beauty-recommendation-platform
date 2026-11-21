-- FINAL SEED FILE - Smart Beauty Artist Recommendation Platform
-- Inserts 40 artists, their locations, and image paths.
-- Requires existing EMPTY artists, artist_locations, and artist_images tables.
USE smart_beauty_db;
START TRANSACTION;

-- Artist 01
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Raghad', '966558851248', 'makeup', 150.00, 250.00, 1200.00, NULL, 'https://www.tiktok.com/@rg87.2?_r=1&_t=ZS-9AWdOkhRRjT', 1, '2026-10-13 19:32:42');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'client_home', 'south'),
(@artist_id, 'studio', 'south');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Raghad/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Raghad/makeup/makeup_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Raghad/makeup/makeup_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Raghad/makeup/makeup_03.PNG', 0, 3);

-- Artist 02
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Ameerh Salih', '966546948074', 'both', 400.00, 700.00, 1800.00, NULL, 'https://instagram.com/meerh_artist?exln=MTEwanhucmxjbjgyeA%3D%3D', 1, '2026-10-13 22:13:39');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'artist_home', 'central'),
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'client_home', 'south');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Ameerh Salih/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Ameerh Salih/makeup/makeup_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Ameerh Salih/makeup/makeup_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Ameerh Salih/makeup/makeup_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Ameerh Salih/makeup/makeup_04.PNG', 0, 4);

-- Artist 03
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Ohoud Al-Shammari', '966580354220', 'makeup', 250.00, 350.00, 1000.00, NULL, 'https://www.tiktok.com/@ohoud.artist0?_r=1&_t=ZS-9AXRKA4SUjK', 1, '2026-10-14 06:59:16');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'artist_home', 'central'),
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'client_home', 'south');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohoud Al-Shammari/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohoud Al-Shammari/makeup/makeup_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohoud Al-Shammari/makeup/makeup_02.PNG', 0, 2);

-- Artist 04
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Jori Glamour', '966536799675', 'makeup', 100.00, 350.00, 350.00, NULL, 'https://www.tiktok.com/@byjoryglamour?is_from_webapp=1&sender_device=pc', 1, '2026-10-15 15:37:57');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'artist_home', 'south'),
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'client_home', 'south');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Jori Glamour/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Jori Glamour/makeup/makeup_01.JPG', 0, 1);

-- Artist 05
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Lulu', '966503207339', 'both', 430.00, 500.00, 1000.00, NULL, 'https://www.tiktok.com/@aaaa0i12?_r=1&_t=ZS-9AZx9rT2ptM', 1, '2026-10-15 18:23:25');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'client_home', 'south');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lulu/profile.png', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lulu/hair/hair_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lulu/hair/hair_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lulu/hair/hair_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lulu/hair/hair_04.PNG', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lulu/hair/hair_05.PNG', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lulu/hair/hair_06.PNG', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lulu/hair/hair_07.PNG', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lulu/hair/hair_08.PNG', 0, 8),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lulu/hair/hair_09.PNG', 0, 9),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lulu/hair/hair_10.PNG', 0, 10),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lulu/makeup/makeup_01.png', 0, 11),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lulu/makeup/makeup_02.PNG', 0, 12),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lulu/makeup/makeup_03.PNG', 0, 13),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lulu/makeup/makeup_04.PNG', 0, 14),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lulu/makeup/makeup_05.PNG', 0, 15),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lulu/makeup/makeup_06.PNG', 0, 16),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lulu/makeup/makeup_07.PNG', 0, 17),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lulu/makeup/makeup_08.PNG', 0, 18);

-- Artist 06
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Wadha Alharbi', '966533262926', 'makeup', 350.00, 350.00, 2500.00, NULL, 'https://www.instagram.com/wadhaartist?psln=MW9nejc2ZHIzd3J5OA%3D%3D&utm_source=qr', 1, '2026-10-15 19:14:59');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'client_home', 'south');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Wadha Alharbi/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Wadha Alharbi/makeup/makeup_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Wadha Alharbi/makeup/makeup_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Wadha Alharbi/makeup/makeup_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Wadha Alharbi/makeup/makeup_04.PNG', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Wadha Alharbi/makeup/makeup_05.PNG', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Wadha Alharbi/makeup/makeup_06.PNG', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Wadha Alharbi/makeup/makeup_07.PNG', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Wadha Alharbi/makeup/makeup_08.PNG', 0, 8),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Wadha Alharbi/makeup/makeup_09.PNG', 0, 9),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Wadha Alharbi/makeup/makeup_10.PNG', 0, 10),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Wadha Alharbi/makeup/makeup_11.PNG', 0, 11),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Wadha Alharbi/makeup/makeup_12.PNG', 0, 12),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Wadha Alharbi/makeup/makeup_13.PNG', 0, 13),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Wadha Alharbi/makeup/makeup_14.PNG', 0, 14),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Wadha Alharbi/makeup/makeup_15.PNG', 0, 15),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Wadha Alharbi/makeup/makeup_16.PNG', 0, 16),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Wadha Alharbi/makeup/makeup_17.PNG', 0, 17),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Wadha Alharbi/makeup/makeup_18.PNG', 0, 18),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Wadha Alharbi/makeup/makeup_19.PNG', 0, 19);

-- Artist 07
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Elham Saqr', '966540960923', 'hair', 150.00, 250.00, 600.00, NULL, 'https://www.tiktok.com/@alham77p?_r=1&_t=ZS-9AcHdujIxdt', 1, '2026-10-17 03:22:27');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'client_home', 'south');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Elham Saqr/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Elham Saqr/hair/hair_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Elham Saqr/hair/hair_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Elham Saqr/hair/hair_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Elham Saqr/hair/hair_04.PNG', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Elham Saqr/hair/hair_05.PNG', 0, 5);

-- Artist 08
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Ahood Abdulrahman', '966543641093', 'makeup', 170.00, 250.00, 1000.00, 'Namg beauty salon', 'https://www.tiktok.com/@ahoodmua?_r=1&_t=ZS-9AeABbXDRJp', 1, '2026-10-18 05:50:42');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'client_home', 'south'),
(@artist_id, 'salon', 'south');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ahood Abdulrahman/profile.jpg', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ahood Abdulrahman/makeup/makeup_01.JPG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ahood Abdulrahman/makeup/makeup_02.JPG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ahood Abdulrahman/makeup/makeup_03.JPG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ahood Abdulrahman/makeup/makeup_04.JPG', 0, 4);

-- Artist 09
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Reen', '966561210612', 'hair', 170.00, 250.00, 500.00, NULL, 'https://www.instagram.com/rain_hair_style?exln=ODRpaXRjNWllZGNm', 1, '2026-10-18 16:20:27');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'client_home', 'south');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Reen/profile.jpg', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Reen/hair/hair_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Reen/hair/hair_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Reen/hair/hair_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Reen/hair/hair_04.PNG', 0, 4);

-- Artist 10
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Ghadah Aljohani', '966544145500', 'makeup', 350.00, 695.00, 1500.00, 'Lucine salon', 'https://www.instagram.com/ghadah7007?xtok=MXE3NmFkeDg0cmcw&utm_source=qr', 1, '2026-10-19 21:18:05');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'client_home', 'south'),
(@artist_id, 'salon', 'central');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ghadah Aljohani/profile.png', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ghadah Aljohani/makeup/makeup_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ghadah Aljohani/makeup/makeup_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ghadah Aljohani/makeup/makeup_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ghadah Aljohani/makeup/makeup_04.PNG', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ghadah Aljohani/makeup/makeup_05.PNG', 0, 5);

-- Artist 11
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Areej AlMawlid', '966507533557', 'hair', 350.00, 500.00, 800.00, 'The parlor salon', 'https://www.instagram.com/rooojahairstylist?igsh=N2t0MmIwdTlxczFr&utm_source=qr', 1, '2026-10-22 00:42:31');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'salon', 'central');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Areej Al-Mawlid/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Areej Al-Mawlid/hair/hair_01.jpeg', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Areej Al-Mawlid/hair/hair_02.jpeg', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Areej Al-Mawlid/hair/hair_03.png', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Areej Al-Mawlid/hair/hair_04.jpeg', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Areej Al-Mawlid/hair/hair_05.jpeg', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Areej Al-Mawlid/hair/hair_06.jpeg', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Areej Al-Mawlid/hair/hair_07.jpeg', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Areej Al-Mawlid/hair/hair_08.jpeg', 0, 8);

-- Artist 12
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Wjdan Hakami', '966505886353', 'both', 650.00, 800.00, 2500.00, NULL, 'https://www.instagram.com/wjdanmakeupartist?psln=aGx6ZGZ4MWIydnQw&utm_source=qr', 1, '2026-10-22 01:42:08');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'client_home', 'south'),
(@artist_id, 'studio', 'south');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Wjdan/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Wjdan/makeup/makeup_01.jpeg', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Wjdan/makeup/makeup_02.jpeg', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Wjdan/makeup/makeup_03.jpeg', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Wjdan/makeup/makeup_04.jpeg', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Wjdan/makeup/makeup_05.jpeg', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Wjdan/makeup/makeup_06.jpeg', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Wjdan/makeup/makeup_07.jpeg', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Wjdan/makeup/makeup_08.jpeg', 0, 8),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Wjdan/makeup/makeup_09.jpeg', 0, 9),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Wjdan/makeup/makeup_10.jpeg', 0, 10),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Wjdan/makeup/makeup_11.jpeg', 0, 11),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Wjdan/makeup/makeup_12.jpeg', 0, 12),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Wjdan/makeup/makeup_13.jpeg', 0, 13),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Wjdan/makeup/makeup_14.jpeg', 0, 14),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Wjdan/makeup/makeup_15.jpeg', 0, 15),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Wjdan/makeup/makeup_16.jpeg', 0, 16),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Wjdan/makeup/makeup_17.jpeg', 0, 17),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Wjdan/makeup/makeup_18.jpeg', 0, 18),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Wjdan/makeup/makeup_19.jpeg', 0, 19),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Wjdan/makeup/makeup_20.jpeg', 0, 20);

-- Artist 13
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Sumaya AlGhamdi', '966553131449', 'both', 300.00, 1000.00, 800.00, 'Donatello salon', 'https://linktr.ee/Donatellosalon?utm_source=linktree_admin_share', 1, '2026-10-22 16:30:45');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'client_home', 'north'),
(@artist_id, 'salon', 'north');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Sumaya AlGhamdi/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Sumaya AlGhamdi/hair/hair_01.jpeg', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Sumaya AlGhamdi/hair/hair_02.jpeg', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Sumaya AlGhamdi/hair/hair_03.jpeg', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Sumaya AlGhamdi/hair/hair_04.jpeg', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Sumaya AlGhamdi/hair/hair_05.jpeg', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Sumaya AlGhamdi/hair/hair_06.jpeg', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Sumaya AlGhamdi/makeup/makeup_01.jpeg', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Sumaya AlGhamdi/makeup/makeup_02.jpeg', 0, 8),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Sumaya AlGhamdi/makeup/makeup_03.jpeg', 0, 9),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Sumaya AlGhamdi/makeup/makeup_04.jpeg', 0, 10),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Sumaya AlGhamdi/makeup/makeup_05.jpeg', 0, 11),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Sumaya AlGhamdi/makeup/makeup_06.jpeg', 0, 12);

-- Artist 14
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Beautifly Salon', '966548548791', 'both', 370.00, 560.00, 1299.00, 'Beautifly salon', 'https://www.instagram.com/beautiflyjed?vrfl=OHJ0c2dsMTRzbmw=', 1, '2026-10-23 15:31:02');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'salon', 'central');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Beautifly Salon/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Beautifly Salon/hair/hair_01.jpeg', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Beautifly Salon/hair/hair_02.jpeg', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Beautifly Salon/hair/hair_03.jpeg', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Beautifly Salon/hair/hair_04.jpeg', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Beautifly Salon/hair/hair_05.jpeg', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Beautifly Salon/makeup/makeup_01.jpeg', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Beautifly Salon/makeup/makeup_02.jpeg', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Beautifly Salon/makeup/makeup_03.jpeg', 0, 8),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Beautifly Salon/makeup/makeup_04.jpeg', 0, 9);

-- Artist 15
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Amal Ahmed', '966565633561', 'both', 400.00, 400.00, 1500.00, 'Diwan aljmal salon', 'https://www.tiktok.com/@diwan_aljmal2?_r=1&_t=ZS-9BFIuzI2yNY', 1, '2026-10-24 00:37:15');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'client_home', 'south'),
(@artist_id, 'salon', 'north');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Amal Ahmed/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Amal Ahmed/hair/hair_01.jpeg', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Amal Ahmed/hair/hair_02.jpeg', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Amal Ahmed/hair/hair_03.jpeg', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Amal Ahmed/hair/hair_04.jpeg', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Amal Ahmed/hair/hair_05.jpeg', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Amal Ahmed/hair/hair_06.jpeg', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Amal Ahmed/makeup/makeup_01.jpeg', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Amal Ahmed/makeup/makeup_02.jpeg', 0, 8),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Amal Ahmed/makeup/makeup_03.jpeg', 0, 9),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Amal Ahmed/makeup/makeup_04.jpeg', 0, 10),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Amal Ahmed/makeup/makeup_05.jpeg', 0, 11);

-- Artist 16
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Dolah Alzhrani', '966556586815', 'makeup', 575.00, 1200.00, 3000.00, 'Malda AlKhayyat salon', 'https://www.instagram.com/dolah6046?mdxt=MXZidHB0Y3FsdTl1dA==', 1, '2026-10-24 20:51:30');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'salon', 'central');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Dolah Alzhrani/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Dolah Alzhrani/makeup/makeup_01.png', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Dolah Alzhrani/makeup/makeup_02.png', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Dolah Alzhrani/makeup/makeup_03.png', 0, 3);

-- Artist 17
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Raghad Ayman', '966536472799', 'makeup', 380.00, 380.00, 1200.00, NULL, 'https://linktr.ee/raghad.makeup71_', 1, '2026-10-24 22:32:57');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'client_home', 'south'),
(@artist_id, 'studio', 'south');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Raghad Ayman/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Raghad Ayman/makeup/makeup_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Raghad Ayman/makeup/makeup_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Raghad Ayman/makeup/makeup_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Raghad Ayman/makeup/makeup_04.PNG', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Raghad Ayman/makeup/makeup_05.PNG', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Raghad Ayman/makeup/makeup_06.PNG', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Raghad Ayman/makeup/makeup_07.PNG', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Raghad Ayman/makeup/makeup_08.PNG', 0, 8),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Raghad Ayman/makeup/makeup_09.PNG', 0, 9),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Raghad Ayman/makeup/makeup_10.PNG', 0, 10);

-- Artist 18
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Soso', '966565619028', 'hair', 200.00, 200.00, 500.00, NULL, 'https://www.tiktok.com/@lhyrstaylsosojaduh', 1, '2026-10-24 23:22:51');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'artist_home', 'central'),
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'client_home', 'south');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Soso/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Soso/hair/hair_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Soso/hair/hair_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Soso/hair/hair_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Soso/hair/hair_04.PNG', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Soso/hair/hair_05.PNG', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Soso/hair/hair_06.PNG', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Soso/hair/hair_07.PNG', 0, 7);

-- Artist 19
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Ikraam Alhasani', '966540677590', 'makeup', 500.00, 1700.00, 2000.00, 'Etoile Beauty Salon', 'https://www.tiktok.com/@ik_tooshi', 1, '2026-11-08 12:44:58');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'client_home', 'south'),
(@artist_id, 'salon', 'central');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ikraam Alhasani/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ikraam Alhasani/makeup/makeup_01.png', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ikraam Alhasani/makeup/makeup_02.png', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ikraam Alhasani/makeup/makeup_03.png', 0, 3);

-- Artist 20
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Nazo Leady', '966557529105', 'makeup', 300.00, 600.00, 2000.00, 'The parlor salon', 'https://www.instagram.com/nazoleady?xtok=bW1lZDFuYWU4amVq', 1, '2026-11-09 15:29:24');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'client_home', 'south'),
(@artist_id, 'salon', 'central');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Nazo Leady/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Nazo Leady/makeup/makeup_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Nazo Leady/makeup/makeup_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Nazo Leady/makeup/makeup_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Nazo Leady/makeup/makeup_04.PNG', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Nazo Leady/makeup/makeup_05.PNG', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Nazo Leady/makeup/makeup_06.PNG', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Nazo Leady/makeup/makeup_07.PNG', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Nazo Leady/makeup/makeup_08.PNG', 0, 8),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Nazo Leady/makeup/makeup_09.PNG', 0, 9);

-- Artist 21
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Samerah Alsayed', '966551806692', 'both', 450.00, 500.00, 1500.00, NULL, 'https://www.instagram.com/artist.samerh?vrfl=MWdzN2pvMXVzdGdicQ==', 1, '2026-11-10 15:21:25');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'studio', 'north');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Samerah Alsayed/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Samerah Alsayed/makeup/makeup_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Samerah Alsayed/makeup/makeup_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Samerah Alsayed/makeup/makeup_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Samerah Alsayed/makeup/makeup_04.PNG', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Samerah Alsayed/makeup/makeup_05.PNG', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Samerah Alsayed/makeup/makeup_06.PNG', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Samerah Alsayed/makeup/makeup_07.PNG', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Samerah Alsayed/makeup/makeup_08.PNG', 0, 8),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Samerah Alsayed/makeup/makeup_09.PNG', 0, 9),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Samerah Alsayed/makeup/makeup_10.PNG', 0, 10),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Samerah Alsayed/makeup/makeup_11.PNG', 0, 11),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Samerah Alsayed/makeup/makeup_12.PNG', 0, 12),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Samerah Alsayed/makeup/makeup_13.PNG', 0, 13),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Samerah Alsayed/makeup/makeup_14.PNG', 0, 14),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Samerah Alsayed/makeup/makeup_15.PNG', 0, 15),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Samerah Alsayed/makeup/makeup_16.PNG', 0, 16),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Samerah Alsayed/makeup/makeup_17.PNG', 0, 17),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Samerah Alsayed/makeup/makeup_18.PNG', 0, 18),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Samerah Alsayed/makeup/makeup_19.PNG', 0, 19),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Samerah Alsayed/makeup/makeup_20.PNG', 0, 20);

-- Artist 22
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Fatima Al-Qarni', '966534682845', 'makeup', 300.00, 400.00, 1000.00, NULL, 'https://www.instagram.com/fatimahmakeup372?srtk=OTJ3cmI2cmpmeW5k', 1, '2026-11-10 22:21:44');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'client_home', 'south');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_04.PNG', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_05.PNG', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_06.PNG', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_07.PNG', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_08.PNG', 0, 8),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_09.PNG', 0, 9),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_10.PNG', 0, 10),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_11.PNG', 0, 11),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_12.PNG', 0, 12),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_13.PNG', 0, 13),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_14.PNG', 0, 14),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_15.PNG', 0, 15),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_16.PNG', 0, 16),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_17.PNG', 0, 17),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_18.PNG', 0, 18),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_19.PNG', 0, 19),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_20.PNG', 0, 20),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_21.PNG', 0, 21),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_22.PNG', 0, 22),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_23.PNG', 0, 23),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_24.PNG', 0, 24),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_25.PNG', 0, 25),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_26.PNG', 0, 26),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_27.PNG', 0, 27),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_28.PNG', 0, 28),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_29.PNG', 0, 29),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_30.PNG', 0, 30),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_31.PNG', 0, 31),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima Al-Qarni/makeup/makeup_32.PNG', 0, 32);

-- Artist 23
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Shroq Abdullah', '966542963871', 'makeup', 350.00, 800.00, 2500.00, NULL, 'https://www.instagram.com/shroqart?rpxt=bTFiMzFncmk5NGox', 1, '2026-11-10 23:22:31');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'client_home', 'south');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Shroq Abdullah/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Shroq Abdullah/makeup/makeup_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Shroq Abdullah/makeup/makeup_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Shroq Abdullah/makeup/makeup_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Shroq Abdullah/makeup/makeup_04.PNG', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Shroq Abdullah/makeup/makeup_05.PNG', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Shroq Abdullah/makeup/makeup_06.PNG', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Shroq Abdullah/makeup/makeup_07.PNG', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Shroq Abdullah/makeup/makeup_08.PNG', 0, 8),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Shroq Abdullah/makeup/makeup_09.PNG', 0, 9),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Shroq Abdullah/makeup/makeup_10.PNG', 0, 10),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Shroq Abdullah/makeup/makeup_11.PNG', 0, 11);

-- Artist 24
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Shahad Alhebshi', '966561932041', 'hair', 250.00, 500.00, 1000.00, NULL, 'https://www.instagram.com/shahad_hairstylest', 1, '2026-11-11 02:49:57');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Shahad Alhebshi/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Shahad Alhebshi/hair/hair_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Shahad Alhebshi/hair/hair_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Shahad Alhebshi/hair/hair_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Shahad Alhebshi/hair/hair_04.PNG', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Shahad Alhebshi/hair/hair_05.PNG', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Shahad Alhebshi/hair/hair_06.PNG', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Shahad Alhebshi/hair/hair_07.PNG', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Shahad Alhebshi/hair/hair_08.PNG', 0, 8),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Shahad Alhebshi/hair/hair_09.PNG', 0, 9),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Shahad Alhebshi/hair/hair_10.PNG', 0, 10),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Shahad Alhebshi/hair/hair_11.PNG', 0, 11),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Shahad Alhebshi/hair/hair_12.PNG', 0, 12),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Shahad Alhebshi/hair/hair_13.PNG', 0, 13),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Shahad Alhebshi/hair/hair_14.PNG', 0, 14),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Shahad Alhebshi/hair/hair_15.PNG', 0, 15),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Shahad Alhebshi/hair/hair_16.PNG', 0, 16),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Shahad Alhebshi/hair/hair_17.PNG', 0, 17),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Shahad Alhebshi/hair/hair_18.PNG', 0, 18),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Shahad Alhebshi/hair/hair_19.PNG', 0, 19),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Shahad Alhebshi/hair/hair_20.PNG', 0, 20),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Shahad Alhebshi/hair/hair_21.PNG', 0, 21),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Shahad Alhebshi/hair/hair_22.PNG', 0, 22);

-- Artist 25
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Layan Alattas', '966544522637', 'hair', 350.00, 450.00, 1000.00, NULL, 'https://www.instagram.com/layan.hairstyle1/', 1, '2026-11-11 12:30:26');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'studio', 'north');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Layan Alattas/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Layan Alattas/hair/hair_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Layan Alattas/hair/hair_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Layan Alattas/hair/hair_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Layan Alattas/hair/hair_04.PNG', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Layan Alattas/hair/hair_05.PNG', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Layan Alattas/hair/hair_06.PNG', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Layan Alattas/hair/hair_07.PNG', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Layan Alattas/hair/hair_08.PNG', 0, 8),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Layan Alattas/hair/hair_09.PNG', 0, 9),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Layan Alattas/hair/hair_10.PNG', 0, 10),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Layan Alattas/hair/hair_11.PNG', 0, 11),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Layan Alattas/hair/hair_12.PNG', 0, 12),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Layan Alattas/hair/hair_13.PNG', 0, 13),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Layan Alattas/hair/hair_14.PNG', 0, 14),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Layan Alattas/hair/hair_15.PNG', 0, 15),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Layan Alattas/hair/hair_16.PNG', 0, 16),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Layan Alattas/hair/hair_17.PNG', 0, 17),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Layan Alattas/hair/hair_18.PNG', 0, 18),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Layan Alattas/hair/hair_19.PNG', 0, 19),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Layan Alattas/hair/hair_20.PNG', 0, 20),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Layan Alattas/hair/hair_21.PNG', 0, 21),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Layan Alattas/hair/hair_22.PNG', 0, 22),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Layan Alattas/hair/hair_23.PNG', 0, 23);

-- Artist 26
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Ebtisam Alahdl', '966557334278', 'makeup', NULL, NULL, 2500.00, 'EMA Salon', 'https://linktr.ee/ebtisamalahdal?utm_source=linktree_profile_share&ltsid=4ca4a4a0-d4a6-4411-8574-f279a1e2fca1', 1, '2026-11-11 13:11:30');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'client_home', 'central'),
(@artist_id, 'salon', 'central');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ebtisam Alahdl/profile.png', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ebtisam Alahdl/makeup/makeup_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ebtisam Alahdl/makeup/makeup_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ebtisam Alahdl/makeup/makeup_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ebtisam Alahdl/makeup/makeup_04.PNG', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ebtisam Alahdl/makeup/makeup_05.PNG', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ebtisam Alahdl/makeup/makeup_06.PNG', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ebtisam Alahdl/makeup/makeup_07.PNG', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ebtisam Alahdl/makeup/makeup_08.PNG', 0, 8),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ebtisam Alahdl/makeup/makeup_09.PNG', 0, 9),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ebtisam Alahdl/makeup/makeup_10.PNG', 0, 10),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ebtisam Alahdl/makeup/makeup_11.PNG', 0, 11),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ebtisam Alahdl/makeup/makeup_12.PNG', 0, 12),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ebtisam Alahdl/makeup/makeup_13.PNG', 0, 13);

-- Artist 27
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Azezh snoosy', '966549694337', 'hair', 200.00, 400.00, 500.00, NULL, 'https://www.instagram.com/zizy_hairstylist?xtok=ZDZxMWx1cXN1c3Bk', 1, '2026-11-11 13:29:19');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'client_home', 'south'),
(@artist_id, 'studio', 'north');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Azezh snoosy/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Azezh snoosy/hair/hair_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Azezh snoosy/hair/hair_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Azezh snoosy/hair/hair_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Azezh snoosy/hair/hair_04.PNG', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Azezh snoosy/hair/hair_05.PNG', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Azezh snoosy/hair/hair_06.PNG', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Azezh snoosy/hair/hair_07.PNG', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Azezh snoosy/hair/hair_08.PNG', 0, 8),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Azezh snoosy/hair/hair_09.PNG', 0, 9),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Azezh snoosy/hair/hair_10.PNG', 0, 10),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Azezh snoosy/hair/hair_11.PNG', 0, 11),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Azezh snoosy/hair/hair_12.PNG', 0, 12);

-- Artist 28
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('EMAN ALAHDL', '966508732340', 'makeup', NULL, NULL, 2500.00, 'EMA Salon', 'https://www.instagram.com/eman_alahdl_artist?exln=MW9jMjUwYmV3bW15cg==', 1, '2026-11-11 13:40:56');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'salon', 'central');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/EMAN ALAHDL/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/EMAN ALAHDL/makeup/makeup_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/EMAN ALAHDL/makeup/makeup_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/EMAN ALAHDL/makeup/makeup_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/EMAN ALAHDL/makeup/makeup_04.PNG', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/EMAN ALAHDL/makeup/makeup_05.PNG', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/EMAN ALAHDL/makeup/makeup_06.PNG', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/EMAN ALAHDL/makeup/makeup_07.PNG', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/EMAN ALAHDL/makeup/makeup_08.PNG', 0, 8),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/EMAN ALAHDL/makeup/makeup_09.PNG', 0, 9);

-- Artist 29
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Rahaf Alamodi', '966565667379', 'makeup', 300.00, 1500.00, 1500.00, NULL, 'https://www.instagram.com/rahaf.makeup11', 1, '2026-11-12 06:16:04');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'client_home', 'south');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Rahaf Alamodi/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Rahaf Alamodi/makeup/makeup_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Rahaf Alamodi/makeup/makeup_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Rahaf Alamodi/makeup/makeup_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Rahaf Alamodi/makeup/makeup_04.PNG', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Rahaf Alamodi/makeup/makeup_05.PNG', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Rahaf Alamodi/makeup/makeup_06.PNG', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Rahaf Alamodi/makeup/makeup_07.PNG', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Rahaf Alamodi/makeup/makeup_08.PNG', 0, 8),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Rahaf Alamodi/makeup/makeup_09.PNG', 0, 9),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Rahaf Alamodi/makeup/makeup_10.PNG', 0, 10),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Rahaf Alamodi/makeup/makeup_11.PNG', 0, 11),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Rahaf Alamodi/makeup/makeup_12.PNG', 0, 12),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Rahaf Alamodi/makeup/makeup_13.PNG', 0, 13);

-- Artist 30
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Makeup.177x', '966542622601', 'both', 400.00, 500.00, 1500.00, NULL, 'https://www.instagram.com/makeup.177x', 1, '2026-11-13 17:09:06');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'client_home', 'south');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Makeup.177x/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Makeup.177x/hair/hair_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Makeup.177x/hair/hair_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Makeup.177x/hair/hair_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Makeup.177x/makeup/makeup_01.PNG', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Makeup.177x/makeup/makeup_02.PNG', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Makeup.177x/makeup/makeup_03.PNG', 0, 6);

-- Artist 31
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Ohood Taher', '966555400296', 'makeup', 400.00, 400.00, 1500.00, NULL, 'https://www.instagram.com/ohood_taher', 1, '2026-11-13 20:58:43');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'artist_home', 'central'),
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'client_home', 'south');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_04.PNG', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_05.PNG', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_06.PNG', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_07.PNG', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_08.PNG', 0, 8),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_09.PNG', 0, 9),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_10.PNG', 0, 10),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_11.PNG', 0, 11),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_12.PNG', 0, 12),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_13.PNG', 0, 13),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_14.PNG', 0, 14),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_15.PNG', 0, 15),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_16.PNG', 0, 16),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_17.PNG', 0, 17),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_18.PNG', 0, 18),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_19.PNG', 0, 19),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_20.PNG', 0, 20),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_21.PNG', 0, 21),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_22.PNG', 0, 22),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_23.PNG', 0, 23),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_24.PNG', 0, 24),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_25.PNG', 0, 25),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_26.PNG', 0, 26),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_27.PNG', 0, 27),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_28.PNG', 0, 28),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_29.PNG', 0, 29),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_30.PNG', 0, 30),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_31.PNG', 0, 31),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_32.PNG', 0, 32),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_33.PNG', 0, 33),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_34.PNG', 0, 34),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_35.PNG', 0, 35),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_36.PNG', 0, 36),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_37.PNG', 0, 37),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Ohood Taher/makeup/makeup_38.PNG', 0, 38);

-- Artist 32
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Zain abalali', '966557935861', 'both', 700.00, 800.00, 1800.00, NULL, 'https://www.instagram.com/zainab_makeupartist_111', 1, '2026-11-13 23:31:46');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'client_home', 'south');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Zain abalali/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Zain abalali/makeup/makeup_01.jpeg', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Zain abalali/makeup/makeup_02.jpeg', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Zain abalali/makeup/makeup_03.jpeg', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Zain abalali/makeup/makeup_04.jpeg', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Zain abalali/makeup/makeup_05.jpeg', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Zain abalali/makeup/makeup_06.jpeg', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Zain abalali/makeup/makeup_07.jpeg', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Zain abalali/makeup/makeup_08.jpeg', 0, 8),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Zain abalali/makeup/makeup_09.jpeg', 0, 9),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Zain abalali/makeup/makeup_10.jpeg', 0, 10),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Zain abalali/makeup/makeup_11.jpeg', 0, 11),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Zain abalali/makeup/makeup_12.jpeg', 0, 12),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Zain abalali/makeup/makeup_13.jpeg', 0, 13),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Zain abalali/makeup/makeup_14.jpeg', 0, 14),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Zain abalali/makeup/makeup_15.jpeg', 0, 15),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Zain abalali/makeup/makeup_16.jpeg', 0, 16),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Zain abalali/makeup/makeup_17.jpeg', 0, 17),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Zain abalali/makeup/makeup_18.jpeg', 0, 18),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Zain abalali/makeup/makeup_19.jpeg', 0, 19),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Zain abalali/makeup/makeup_20.jpeg', 0, 20),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Zain abalali/makeup/makeup_21.jpeg', 0, 21),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Zain abalali/makeup/makeup_22.jpeg', 0, 22),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Zain abalali/makeup/makeup_23.jpeg', 0, 23);

-- Artist 33
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Fatima AlDossari', '966545533423', 'makeup', 345.00, 500.00, 2399.00, 'The Parlor Salon', 'https://www.tiktok.com/@artistfatmaaldosari', 1, '2026-11-14 01:18:12');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'salon', 'central');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima AlDossari/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima AlDossari/makeup/makeup_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima AlDossari/makeup/makeup_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima AlDossari/makeup/makeup_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima AlDossari/makeup/makeup_04.PNG', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima AlDossari/makeup/makeup_05.PNG', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima AlDossari/makeup/makeup_06.PNG', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima AlDossari/makeup/makeup_07.PNG', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima AlDossari/makeup/makeup_08.PNG', 0, 8),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima AlDossari/makeup/makeup_09.PNG', 0, 9),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima AlDossari/makeup/makeup_10.PNG', 0, 10),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima AlDossari/makeup/makeup_11.PNG', 0, 11),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima AlDossari/makeup/makeup_12.PNG', 0, 12),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima AlDossari/makeup/makeup_13.PNG', 0, 13),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima AlDossari/makeup/makeup_14.PNG', 0, 14),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima AlDossari/makeup/makeup_15.PNG', 0, 15),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima AlDossari/makeup/makeup_16.PNG', 0, 16),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima AlDossari/makeup/makeup_17.PNG', 0, 17),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima AlDossari/makeup/makeup_18.PNG', 0, 18),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima AlDossari/makeup/makeup_19.PNG', 0, 19),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Fatima AlDossari/makeup/makeup_20.PNG', 0, 20);

-- Artist 34
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Shrouq almohammdi', '966590302686', 'makeup', 300.00, 300.00, 1000.00, NULL, 'https://www.instagram.com/artist_shrouq15?igsh=MTdsMmtjYzZzb3U2OQ%3D%3D&utm_source=qr', 1, '2026-11-15 19:37:18');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'client_home', 'south'),
(@artist_id, 'studio', 'central');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Shrouq almohammdi/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Shrouq almohammdi/makeup/makeup_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Shrouq almohammdi/makeup/makeup_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Shrouq almohammdi/makeup/makeup_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Shrouq almohammdi/makeup/makeup_04.PNG', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Shrouq almohammdi/makeup/makeup_05.PNG', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Shrouq almohammdi/makeup/makeup_06.PNG', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Shrouq almohammdi/makeup/makeup_07.PNG', 0, 7);

-- Artist 35
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Huda Omar alamoudi', '966545565606', 'makeup', 300.00, 400.00, 1000.00, NULL, 'https://www.tiktok.com/@hudaamoudiartist?_r=1&_t=ZS-9BQswZYCdu6', 1, '2026-11-15 21:55:54');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'client_home', 'south');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Huda Omar alamoudi/profile.png', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Huda Omar alamoudi/makeup/makeup_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Huda Omar alamoudi/makeup/makeup_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Huda Omar alamoudi/makeup/makeup_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Huda Omar alamoudi/makeup/makeup_04.PNG', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Huda Omar alamoudi/makeup/makeup_05.PNG', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Huda Omar alamoudi/makeup/makeup_06.PNG', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Huda Omar alamoudi/makeup/makeup_07.PNG', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Huda Omar alamoudi/makeup/makeup_08.PNG', 0, 8);

-- Artist 36
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Lujain Khlifah', '966544561487', 'both', 650.00, 800.00, 2200.00, NULL, 'https://instagram.com/lujain_khlifah?', 1, '2026-11-17 13:35:14');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'artist_home', 'central'),
(@artist_id, 'client_home', 'central'),
(@artist_id, 'client_home', 'north'),
(@artist_id, 'client_home', 'south');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lujain Khlifah/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lujain Khlifah/makeup/makeup_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lujain Khlifah/makeup/makeup_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lujain Khlifah/makeup/makeup_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lujain Khlifah/makeup/makeup_04.PNG', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lujain Khlifah/makeup/makeup_05.PNG', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lujain Khlifah/makeup/makeup_06.PNG', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lujain Khlifah/makeup/makeup_07.PNG', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lujain Khlifah/makeup/makeup_08.PNG', 0, 8),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lujain Khlifah/makeup/makeup_09.PNG', 0, 9),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lujain Khlifah/makeup/makeup_10.PNG', 0, 10),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lujain Khlifah/makeup/makeup_11.PNG', 0, 11),
(@artist_id, 'Smart Beauty -Artist Profoilo/Both Makeup & Hair/Lujain Khlifah/makeup/makeup_12.PNG', 0, 12);

-- Artist 37
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Weam Alzahrani', '966542882049', 'makeup', NULL, NULL, 2000.00, NULL, 'https://www.instagram.com/weamaalzahrani', 1, '2026-11-17 23:06:28');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'studio', 'north');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_04.PNG', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_05.PNG', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_06.PNG', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_07.PNG', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_08.PNG', 0, 8),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_09.PNG', 0, 9),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_10.PNG', 0, 10),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_11.PNG', 0, 11),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_12.PNG', 0, 12),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_13.PNG', 0, 13),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_14.PNG', 0, 14),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_15.PNG', 0, 15),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_16.PNG', 0, 16),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_17.PNG', 0, 17),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_18.PNG', 0, 18),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_19.PNG', 0, 19),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_20.PNG', 0, 20),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_21.PNG', 0, 21),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_22.PNG', 0, 22),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_23.PNG', 0, 23),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_24.PNG', 0, 24),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_25.PNG', 0, 25),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_26.PNG', 0, 26),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_27.PNG', 0, 27),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_28.PNG', 0, 28),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_29.PNG', 0, 29),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_30.PNG', 0, 30),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_31.PNG', 0, 31),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_32.PNG', 0, 32),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_33.PNG', 0, 33),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_34.PNG', 0, 34),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_35.PNG', 0, 35),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_36.PNG', 0, 36),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_37.PNG', 0, 37),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_38.PNG', 0, 38),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_39.PNG', 0, 39),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_40.PNG', 0, 40),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_41.PNG', 0, 41),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Weam Alzahrani/makeup/makeup_42.PNG', 0, 42);

-- Artist 38
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Manal Hamza', '966541131643', 'makeup', NULL, NULL, 1900.00, NULL, 'https://www.instagram.com/mh_makeupartist_?dmpr=dXhqNjh3bjI2dXBy', 1, '2026-11-18 17:08:31');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'studio', 'south');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_04.PNG', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_05.PNG', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_06.PNG', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_07.PNG', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_08.PNG', 0, 8),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_09.PNG', 0, 9),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_10.PNG', 0, 10),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_11.PNG', 0, 11),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_12.PNG', 0, 12),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_13.PNG', 0, 13),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_14.PNG', 0, 14),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_15.PNG', 0, 15),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_16.PNG', 0, 16),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_17.PNG', 0, 17),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_18.PNG', 0, 18),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_19.PNG', 0, 19),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_20.PNG', 0, 20),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_21.PNG', 0, 21),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_22.PNG', 0, 22),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_23.PNG', 0, 23),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_24.PNG', 0, 24),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_25.PNG', 0, 25),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_26.PNG', 0, 26),
(@artist_id, 'Smart Beauty -Artist Profoilo/Makeup only/Manal Hamza/makeup/makeup_27.PNG', 0, 27);

-- Artist 39
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Nabila Alhashimi', '966538822684', 'hair', 173.00, 345.00, 345.00, 'Elite Salon', 'https://www.instagram.com/elitesalon.ksa?bqrl=MW9pYXF3YTE5cWtpNw==', 1, '2026-11-19 01:43:43');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'salon', 'central');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Nabila Alhashimi/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Nabila Alhashimi/hair/hair_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Nabila Alhashimi/hair/hair_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Nabila Alhashimi/hair/hair_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Nabila Alhashimi/hair/hair_04.PNG', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Nabila Alhashimi/hair/hair_05.PNG', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Nabila Alhashimi/hair/hair_06.PNG', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Nabila Alhashimi/hair/hair_07.PNG', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Nabila Alhashimi/hair/hair_08.PNG', 0, 8),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Nabila Alhashimi/hair/hair_09.PNG', 0, 9),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Nabila Alhashimi/hair/hair_10.PNG', 0, 10),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Nabila Alhashimi/hair/hair_11.PNG', 0, 11),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Nabila Alhashimi/hair/hair_12.PNG', 0, 12),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Nabila Alhashimi/hair/hair_13.PNG', 0, 13),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Nabila Alhashimi/hair/hair_14.PNG', 0, 14),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Nabila Alhashimi/hair/hair_15.PNG', 0, 15),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Nabila Alhashimi/hair/hair_16.PNG', 0, 16),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Nabila Alhashimi/hair/hair_17.PNG', 0, 17),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Nabila Alhashimi/hair/hair_18.PNG', 0, 18);

-- Artist 40
INSERT INTO artists (full_name, whatsapp_number, service_category, min_regular_price, max_regular_price, bridal_price_start, salon_name, portfolio_url, consent_agreed, submitted_at) VALUES ('Arzaq alolaqi', '966538822684', 'hair', 173.00, 345.00, 345.00, 'Elite Salon', 'https://www.instagram.com/elitesalon.ksa?bqrl=MW9pYXF3YTE5cWtpNw==', 1, '2026-11-19 01:52:54');
SET @artist_id = LAST_INSERT_ID();
INSERT INTO artist_locations (artist_id, location_type, area_code) VALUES
(@artist_id, 'salon', 'central');
INSERT INTO artist_images (artist_id, image_url, is_profile_avatar, sort_order) VALUES
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/profile.PNG', 1, 0),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_01.PNG', 0, 1),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_02.PNG', 0, 2),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_03.PNG', 0, 3),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_04.PNG', 0, 4),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_05.PNG', 0, 5),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_06.PNG', 0, 6),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_07.PNG', 0, 7),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_08.PNG', 0, 8),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_09.PNG', 0, 9),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_10.PNG', 0, 10),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_11.PNG', 0, 11),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_12.PNG', 0, 12),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_13.PNG', 0, 13),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_14.PNG', 0, 14),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_15.PNG', 0, 15),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_16.PNG', 0, 16),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_17.PNG', 0, 17),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_18.PNG', 0, 18),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_19.PNG', 0, 19),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_20.PNG', 0, 20),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_21.PNG', 0, 21),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_22.PNG', 0, 22),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_23.PNG', 0, 23),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_24.PNG', 0, 24),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_25.PNG', 0, 25),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_26.PNG', 0, 26),
(@artist_id, 'Smart Beauty -Artist Profoilo/Hair only/Arzaq Alolaqi/hair/hair_27.PNG', 0, 27);

-- Final seed: commit all INSERTs after successful execution.
COMMIT;

USE smart_beauty_db;

SET @col_exists = (
    SELECT COUNT(*)
    FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_SCHEMA = 'smart_beauty_db'
      AND TABLE_NAME = 'artists'
      AND COLUMN_NAME = 'service_tags'
);

SET @sql_add_col = IF(
    @col_exists = 0,
    'ALTER TABLE artists ADD COLUMN service_tags VARCHAR(255) NULL AFTER service_category;',
    'SELECT "Column service_tags already exists";'
);

PREPARE stmt FROM @sql_add_col;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

SET SQL_SAFE_UPDATES = 0;
START TRANSACTION;

UPDATE artists
SET service_tags = CASE
    WHEN full_name = 'Raghad' THEN 'Soft Makeup,Evening Makeup,Bridal Makeup'
    WHEN full_name = 'Ameerh Salih' THEN 'Soft Makeup,Evening Makeup,Bridal Makeup,Hairstyling,Bridal Hair'
    WHEN full_name = 'Ohoud Al-Shammari' THEN 'Soft Makeup,Evening Makeup,Bridal Makeup'
    WHEN full_name = 'Jori Glamour' THEN 'Soft Makeup,Evening Makeup,Bridal Makeup'
    WHEN full_name = 'Lulu' THEN 'Soft Makeup,Evening Makeup,Bridal Makeup,Hairstyling,Bridal Hair'
    WHEN full_name = 'Wadha Alharbi' THEN 'Soft Makeup,Evening Makeup,Bridal Makeup'
    WHEN full_name = 'Elham Saqr' THEN 'Hairstyling,Bridal Hair'
    WHEN full_name = 'Ahood Abdulrahman' THEN 'Soft Makeup,Evening Makeup,Bridal Makeup'
    WHEN full_name = 'Reen' THEN 'Hairstyling,Bridal Hair'
    WHEN full_name = 'Ghadah Aljohani' THEN 'Soft Makeup,Evening Makeup,Bridal Makeup'
    WHEN full_name = 'Areej AlMawlid' THEN 'Hairstyling,Bridal Hair'
    WHEN full_name = 'Wjdan Hakami' THEN 'Soft Makeup,Evening Makeup,Bridal Makeup,Hairstyling,Bridal Hair'
    WHEN full_name = 'Sumaya AlGhamdi' THEN 'Soft Makeup,Evening Makeup,Bridal Makeup,Hairstyling,Bridal Hair'
    WHEN full_name = 'Beautifly Salon' THEN 'Soft Makeup,Evening Makeup,Bridal Makeup,Hairstyling,Bridal Hair'
    WHEN full_name = 'Amal Ahmed' THEN 'Soft Makeup,Evening Makeup,Bridal Makeup,Hairstyling,Bridal Hair'
    WHEN full_name = 'Dolah Alzhrani' THEN 'Soft Makeup,Evening Makeup,Bridal Makeup'
    WHEN full_name = 'Raghad Ayman' THEN 'Soft Makeup,Evening Makeup,Bridal Makeup'
    WHEN full_name = 'Soso' THEN 'Hairstyling,Bridal Hair'
    WHEN full_name = 'Ikraam Alhasani' THEN 'Soft Makeup,Evening Makeup,Bridal Makeup'
    WHEN full_name = 'Nazo Leady' THEN 'Soft Makeup,Evening Makeup,Bridal Makeup'
    WHEN full_name = 'Samerah Alsayed' THEN 'Soft Makeup,Evening Makeup,Bridal Makeup,Bridal Hair'
    WHEN full_name = 'Fatima Al-Qarni' THEN 'Soft Makeup,Evening Makeup,Bridal Makeup'
    WHEN full_name = 'Shroq Abdullah' THEN 'Soft Makeup,Evening Makeup,Bridal Makeup'
    WHEN full_name = 'Shahad Alhebshi' THEN 'Hairstyling,Bridal Hair'
    WHEN full_name = 'Layan Alattas' THEN 'Hairstyling,Bridal Hair'
    WHEN full_name = 'Ebtisam Alahdl' THEN 'Bridal Makeup'
    WHEN full_name = 'Azezh snoosy' THEN 'Hairstyling,Bridal Hair'
    WHEN full_name = 'EMAN ALAHDL' THEN 'Bridal Makeup'
    WHEN full_name = 'Rahaf Alamodi' THEN 'Soft Makeup,Evening Makeup,Bridal Makeup'
    WHEN full_name = 'Makeup.177x' THEN 'Soft Makeup,Evening Makeup,Bridal Makeup,Hairstyling,Bridal Hair'
    WHEN full_name = 'Ohood Taher' THEN 'Soft Makeup,Evening Makeup,Bridal Makeup'
    WHEN full_name = 'Zain abalali' THEN 'Soft Makeup,Evening Makeup,Bridal Makeup,Hairstyling,Bridal Hair'
    WHEN full_name = 'Fatima AlDossari' THEN 'Evening Makeup,Bridal Makeup'
    WHEN full_name = 'Shrouq almohammdi' THEN 'Soft Makeup,Evening Makeup,Bridal Makeup'
    WHEN full_name = 'Huda Omar alamoudi' THEN 'Soft Makeup,Evening Makeup,Bridal Makeup'
    WHEN full_name = 'Lujain Khlifah' THEN 'Soft Makeup,Evening Makeup,Bridal Makeup,Hairstyling,Bridal Hair'
    WHEN full_name = 'Weam Alzahrani' THEN 'Bridal Makeup'
    WHEN full_name = 'Manal Hamza' THEN 'Bridal Makeup'
    WHEN full_name = 'Nabila Alhashimi' THEN 'Hairstyling,Bridal Hair'
    WHEN full_name = 'Arzaq alolaqi' THEN 'Hairstyling,Bridal Hair'
    ELSE service_tags
END;

COMMIT;