-- =====================================================================
--  AKILLI OTOPARK SISTEMI - ORNEK VERILER
--  Dosya: 02_ornek_veriler.sql
--  Aciklama: Test ve sunum icin ornek kayitlar ekler.
--  Once 01_tablolar.sql calistirilmis olmalidir.
-- =====================================================================
USE akilli_otopark;

-- Katlar
INSERT INTO katlar (kat_adi) VALUES
('Zemin Kat'),            -- 1
('1. Kat');               -- 2

-- Park yeri tipleri
INSERT INTO yer_tipleri (tip_adi) VALUES
('Standart'),             -- 1
('Engelli'),              -- 2
('Elektrikli Sarj'),      -- 3
('Motosiklet');           -- 4

-- Park yerleri (A = Zemin Kat, B = 1. Kat)
INSERT INTO park_yerleri (yer_kodu, kat_id, yer_tipi_id, durum) VALUES
('A-01', 1, 2, 'Bos'),     -- 1  engelli
('A-02', 1, 2, 'Bos'),     -- 2  engelli
('A-03', 1, 1, 'Dolu'),    -- 3
('A-04', 1, 1, 'Bos'),     -- 4
('A-05', 1, 1, 'Bos'),     -- 5
('A-06', 1, 1, 'Bos'),     -- 6
('A-07', 1, 1, 'Bos'),     -- 7
('A-08', 1, 1, 'Bos'),     -- 8
('A-09', 1, 3, 'Dolu'),    -- 9  sarj istasyonu
('A-10', 1, 3, 'Bos'),     -- 10 sarj istasyonu
('B-01', 2, 1, 'Bos'),     -- 11
('B-02', 2, 1, 'Bos'),     -- 12
('B-03', 2, 1, 'Bos'),     -- 13
('B-04', 2, 1, 'Dolu'),    -- 14
('B-05', 2, 1, 'Bos'),     -- 15
('B-06', 2, 1, 'Bos'),     -- 16
('B-07', 2, 1, 'Arizali'), -- 17 sensor arizali
('B-08', 2, 1, 'Bos'),     -- 18
('B-09', 2, 4, 'Bos'),     -- 19 motosiklet
('B-10', 2, 4, 'Bos');     -- 20 motosiklet

-- Arac tipleri ve saatlik ucretler (TL)
INSERT INTO arac_tipleri (tip_adi, saatlik_ucret) VALUES
('Otomobil',   40.00),     -- 1
('SUV',        50.00),     -- 2
('Minibus',    70.00),     -- 3
('Motosiklet', 20.00);     -- 4

-- Abonelik tipleri
INSERT INTO abonelik_tipleri (tip_adi, indirim_orani) VALUES
('Abonelik Yok', 0),       -- 1
('Aylik',       20),       -- 2
('Yillik',      35);       -- 3

-- Uyeler (kurgusal kisiler)
INSERT INTO uyeler (ad, soyad, telefon, eposta, abonelik_tipi_id, kayit_tarihi) VALUES
('Ahmet',  'Yılmaz', '05321112233', 'ahmet.yilmaz@ornek.com',  2, '2026-11-02 10:00:00'),  -- 1
('Elif',   'Kaya',   '05334445566', 'elif.kaya@ornek.com',     1, '2026-11-15 14:30:00'),  -- 2
('Mehmet', 'Demir',  '05427778899', 'mehmet.demir@ornek.com',  3, '2026-10-20 09:15:00'),  -- 3
('Zeynep', 'Şahin',  '05551234567', 'zeynep.sahin@ornek.com',  2, '2026-12-01 16:45:00'),  -- 4
('Can',    'Arslan', '05069876543', NULL,                      1, '2026-12-05 11:20:00');  -- 5

-- Araclar (uye_id NULL olanlar misafir)
INSERT INTO araclar (plaka, arac_tipi_id, uye_id, marka, renk, elektrikli_mi) VALUES
('34 ABC 123', 1, 1,    'Renault',  'Beyaz',  FALSE),  -- 1
('06 KLM 456', 2, 2,    'Hyundai',  'Siyah',  FALSE),  -- 2
('35 TRK 789', 1, 3,    'Togg',     'Mavi',   TRUE),   -- 3
('34 MTR 22',  4, NULL, 'Yamaha',   'Kirmizi',FALSE),  -- 4
('16 BRS 321', 3, NULL, 'Ford',     'Gri',    FALSE),  -- 5
('34 EV 2026', 1, 4,    'Tesla',    'Beyaz',  TRUE),   -- 6
('41 KCL 555', 1, 5,    'Fiat',     'Gri',    FALSE),  -- 7
('34 SUV 88',  2, NULL, 'Toyota',   'Yesil',  FALSE);  -- 8

-- Personel (ornek sifre her ikisi icin: 1234 -> SHA-256 ozeti saklanir)
INSERT INTO kullanicilar (ad_soyad, kullanici_adi, sifre_hash, rol) VALUES
('Sistem Yöneticisi', 'admin',   SHA2('1234', 256), 'Yonetici'),  -- 1
('Otopark Görevlisi', 'gorevli', SHA2('1234', 256), 'Gorevli');   -- 2

-- Ek hizmetler
INSERT INTO ek_hizmetler (hizmet_adi, ucret) VALUES
('İç-Dış Yıkama',   150.00),  -- 1
('Elektrikli Şarj', 120.00),  -- 2
('Vale',            100.00);  -- 3

-- Park kayitlari (1-9 tamamlanmis, 10-12 arac hala iceride)
INSERT INTO park_kayitlari (arac_id, yer_id, kullanici_id, giris_zamani, cikis_zamani) VALUES
(1, 4,  2, '2026-12-07 08:15:00', '2026-12-07 10:40:00'),  -- 1
(2, 5,  2, '2026-12-07 09:00:00', '2026-12-07 12:00:00'),  -- 2
(3, 9,  1, '2026-12-08 13:10:00', '2026-12-08 15:00:00'),  -- 3
(4, 19, 2, '2026-12-08 10:00:00', '2026-12-08 11:30:00'),  -- 4
(1, 6,  2, '2026-12-09 17:30:00', '2026-12-09 19:30:00'),  -- 5
(5, 11, 1, '2026-12-10 08:00:00', '2026-12-10 14:00:00'),  -- 6
(2, 12, 2, '2026-12-11 18:00:00', '2026-12-11 20:30:00'),  -- 7
(6, 10, 2, '2026-12-12 09:00:00', '2026-12-12 11:00:00'),  -- 8
(3, 5,  1, '2026-12-12 14:00:00', '2026-12-12 15:00:00'),  -- 9
(7, 3,  2, '2026-12-13 20:30:00', NULL),                   -- 10 iceride
(6, 9,  2, '2026-12-13 21:00:00', NULL),                   -- 11 iceride (sarjda)
(8, 14, 1, '2026-12-13 19:45:00', NULL);                   -- 12 iceride

-- Alinan ek hizmetler
INSERT INTO kayit_hizmetleri (kayit_id, hizmet_id, uygulanan_ucret) VALUES
(1, 1, 150.00),
(3, 2, 120.00),
(6, 3, 100.00),
(7, 1, 150.00),
(8, 2, 120.00),
(11, 2, 120.00);

-- Odemeler (toplam_tutar otomatik hesaplanir, elle girilmez)
-- Ucret kurali: baslayan her saat tam saat sayilir, indirim sadece park ucretine uygulanir.
INSERT INTO odemeler (kayit_id, kullanici_id, yogunluk_carpani, park_ucreti, hizmet_ucreti, indirim_tutari, odeme_yontemi, odeme_zamani) VALUES
(1, 2, 1.00, 120.00, 150.00, 24.00, 'Kredi Karti', '2026-12-07 10:40:00'),
(2, 2, 1.00, 150.00,   0.00,  0.00, 'Nakit',       '2026-12-07 12:00:00'),
(3, 1, 1.00,  80.00, 120.00, 28.00, 'Kredi Karti', '2026-12-08 15:00:00'),
(4, 2, 1.00,  40.00,   0.00,  0.00, 'Nakit',       '2026-12-08 11:30:00'),
(5, 2, 1.25, 100.00,   0.00, 20.00, 'Kredi Karti', '2026-12-09 19:30:00'),
(6, 1, 1.00, 420.00, 100.00,  0.00, 'Kredi Karti', '2026-12-10 14:00:00'),
(7, 2, 1.25, 187.50, 150.00,  0.00, 'Nakit',       '2026-12-11 20:30:00'),
(8, 2, 1.00,  80.00, 120.00, 16.00, 'Kredi Karti', '2026-12-12 11:00:00'),
(9, 1, 1.00,  40.00,   0.00, 14.00, 'Nakit',       '2026-12-12 15:00:00');

-- Sensor olaylari (IoT gunlugu ornekleri)
INSERT INTO sensor_olaylari (yer_id, olay_tipi, olay_zamani) VALUES
(4,  'Arac Algilandi',  '2026-12-07 08:15:00'),
(4,  'Yer Bosaldi',     '2026-12-07 10:40:00'),
(17, 'Ariza Bildirimi', '2026-12-11 07:30:00'),
(14, 'Arac Algilandi',  '2026-12-13 19:45:00'),
(3,  'Arac Algilandi',  '2026-12-13 20:30:00'),
(9,  'Arac Algilandi',  '2026-12-13 21:00:00');
