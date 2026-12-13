-- =====================================================================
--  AKILLI OTOPARK SISTEMI - VERITABANI OLUSTURMA BETIGI
--  Dosya: 01_tablolar.sql
--  Aciklama: Veritabanini ve tum tablolari (PK, FK, kisitlarla) olusturur.
--  DIKKAT: Betik bastan calistirilirsa akilli_otopark veritabani silinip
--          yeniden olusturulur (icindeki veriler gider).
-- =====================================================================

DROP DATABASE IF EXISTS akilli_otopark;
CREATE DATABASE akilli_otopark
    CHARACTER SET utf8mb4            -- Turkce karakterleri destekler
    COLLATE utf8mb4_turkish_ci;      -- Turkce siralama / karsilastirma kurallari
USE akilli_otopark;

-- ---------------------------------------------------------------------
-- 1) KATLAR: Otoparkin katlari (Zemin Kat, 1. Kat ...)
-- ---------------------------------------------------------------------
CREATE TABLE katlar (
    kat_id   INT AUTO_INCREMENT PRIMARY KEY,
    kat_adi  VARCHAR(30) NOT NULL UNIQUE
);

-- ---------------------------------------------------------------------
-- 2) YER_TIPLERI: Park yeri cesitleri (Standart, Engelli, Elektrikli Sarj, Motosiklet)
-- ---------------------------------------------------------------------
CREATE TABLE yer_tipleri (
    yer_tipi_id  INT AUTO_INCREMENT PRIMARY KEY,
    tip_adi      VARCHAR(30) NOT NULL UNIQUE
);

-- ---------------------------------------------------------------------
-- 3) PARK_YERLERI: Her bir park yeri ve sensorden gelen anlik durumu
-- ---------------------------------------------------------------------
CREATE TABLE park_yerleri (
    yer_id       INT AUTO_INCREMENT PRIMARY KEY,
    yer_kodu     VARCHAR(10) NOT NULL UNIQUE,                 -- Orn: A-01
    kat_id       INT NOT NULL,
    yer_tipi_id  INT NOT NULL,
    durum        ENUM('Bos','Dolu','Arizali') NOT NULL DEFAULT 'Bos',  -- sensor durumu
    CONSTRAINT fk_yer_kat FOREIGN KEY (kat_id)      REFERENCES katlar(kat_id),
    CONSTRAINT fk_yer_tip FOREIGN KEY (yer_tipi_id) REFERENCES yer_tipleri(yer_tipi_id)
);

-- ---------------------------------------------------------------------
-- 4) ARAC_TIPLERI: Arac cesitleri ve saatlik ucret tarifesi
-- ---------------------------------------------------------------------
CREATE TABLE arac_tipleri (
    arac_tipi_id   INT AUTO_INCREMENT PRIMARY KEY,
    tip_adi        VARCHAR(30)  NOT NULL UNIQUE,
    saatlik_ucret  DECIMAL(8,2) NOT NULL,
    CONSTRAINT chk_ucret_pozitif CHECK (saatlik_ucret > 0)
);

-- ---------------------------------------------------------------------
-- 5) ABONELIK_TIPLERI: Uyelik paketleri ve indirim oranlari
-- ---------------------------------------------------------------------
CREATE TABLE abonelik_tipleri (
    abonelik_tipi_id  INT AUTO_INCREMENT PRIMARY KEY,
    tip_adi           VARCHAR(30)  NOT NULL UNIQUE,
    indirim_orani     DECIMAL(5,2) NOT NULL DEFAULT 0,        -- yuzde olarak (20 = %20)
    CONSTRAINT chk_indirim_aralik CHECK (indirim_orani BETWEEN 0 AND 100)
);

-- ---------------------------------------------------------------------
-- 6) UYELER: Otoparka kayitli musteriler
-- ---------------------------------------------------------------------
CREATE TABLE uyeler (
    uye_id            INT AUTO_INCREMENT PRIMARY KEY,
    ad                VARCHAR(50)  NOT NULL,
    soyad             VARCHAR(50)  NOT NULL,
    telefon           VARCHAR(15)  NOT NULL UNIQUE,
    eposta            VARCHAR(100) NULL UNIQUE,
    abonelik_tipi_id  INT NOT NULL,
    kayit_tarihi      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_uye_abonelik FOREIGN KEY (abonelik_tipi_id)
        REFERENCES abonelik_tipleri(abonelik_tipi_id)
);

-- ---------------------------------------------------------------------
-- 7) ARACLAR: Plakasi kayitli araclar (uyeye ait olabilir ya da misafir olabilir)
-- ---------------------------------------------------------------------
CREATE TABLE araclar (
    arac_id        INT AUTO_INCREMENT PRIMARY KEY,
    plaka          VARCHAR(12) NOT NULL UNIQUE,
    arac_tipi_id   INT NOT NULL,
    uye_id         INT NULL,                                   -- NULL = misafir arac
    marka          VARCHAR(30) NULL,
    renk           VARCHAR(20) NULL,
    elektrikli_mi  BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT fk_arac_tip FOREIGN KEY (arac_tipi_id) REFERENCES arac_tipleri(arac_tipi_id),
    CONSTRAINT fk_arac_uye FOREIGN KEY (uye_id) REFERENCES uyeler(uye_id)
        ON DELETE SET NULL                                     -- uye silinirse arac misafire doner
);

-- ---------------------------------------------------------------------
-- 8) KULLANICILAR: Sisteme giris yapan personel (Yonetici / Gorevli)
-- ---------------------------------------------------------------------
CREATE TABLE kullanicilar (
    kullanici_id    INT AUTO_INCREMENT PRIMARY KEY,
    ad_soyad        VARCHAR(100) NOT NULL,
    kullanici_adi   VARCHAR(30)  NOT NULL UNIQUE,
    sifre_hash      CHAR(64)     NOT NULL,                     -- SHA-256 ozeti, duz sifre tutulmaz
    rol             ENUM('Yonetici','Gorevli') NOT NULL,
    aktif_mi        BOOLEAN NOT NULL DEFAULT TRUE
);

-- ---------------------------------------------------------------------
-- 9) PARK_KAYITLARI: Her giris-cikis islemi (cikis_zamani NULL ise arac hala iceride)
-- ---------------------------------------------------------------------
CREATE TABLE park_kayitlari (
    kayit_id      INT AUTO_INCREMENT PRIMARY KEY,
    arac_id       INT NOT NULL,
    yer_id        INT NOT NULL,
    kullanici_id  INT NOT NULL,                                -- girisi yapan personel
    giris_zamani  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    cikis_zamani  DATETIME NULL,
    CONSTRAINT fk_kayit_arac      FOREIGN KEY (arac_id)      REFERENCES araclar(arac_id),
    CONSTRAINT fk_kayit_yer       FOREIGN KEY (yer_id)       REFERENCES park_yerleri(yer_id),
    CONSTRAINT fk_kayit_kullanici FOREIGN KEY (kullanici_id) REFERENCES kullanicilar(kullanici_id),
    CONSTRAINT chk_cikis_sonra    CHECK (cikis_zamani IS NULL OR cikis_zamani > giris_zamani)
);

-- ---------------------------------------------------------------------
-- 10) EK_HIZMETLER: Yikama, sarj, vale gibi ek hizmetler
-- ---------------------------------------------------------------------
CREATE TABLE ek_hizmetler (
    hizmet_id   INT AUTO_INCREMENT PRIMARY KEY,
    hizmet_adi  VARCHAR(50)  NOT NULL UNIQUE,
    ucret       DECIMAL(8,2) NOT NULL,
    CONSTRAINT chk_hizmet_ucret CHECK (ucret >= 0)
);

-- ---------------------------------------------------------------------
-- 11) KAYIT_HIZMETLERI: Hangi park kaydinda hangi hizmetler alindi (N-N ara tablo)
-- ---------------------------------------------------------------------
CREATE TABLE kayit_hizmetleri (
    kayit_id          INT NOT NULL,
    hizmet_id         INT NOT NULL,
    uygulanan_ucret   DECIMAL(8,2) NOT NULL,                   -- o gunku fiyat saklanir
    PRIMARY KEY (kayit_id, hizmet_id),                         -- bilesik birincil anahtar
    CONSTRAINT fk_kh_kayit  FOREIGN KEY (kayit_id)  REFERENCES park_kayitlari(kayit_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_kh_hizmet FOREIGN KEY (hizmet_id) REFERENCES ek_hizmetler(hizmet_id)
);

-- ---------------------------------------------------------------------
-- 12) ODEMELER: Cikista alinan odeme (her park kaydinin en fazla 1 odemesi olur)
-- ---------------------------------------------------------------------
CREATE TABLE odemeler (
    odeme_id          INT AUTO_INCREMENT PRIMARY KEY,
    kayit_id          INT NOT NULL UNIQUE,                     -- UNIQUE => 1-1 iliski
    kullanici_id      INT NOT NULL,                            -- odemeyi alan personel
    yogunluk_carpani  DECIMAL(3,2)  NOT NULL DEFAULT 1.00,     -- dinamik fiyat (orn: 1.25)
    park_ucreti       DECIMAL(10,2) NOT NULL,
    hizmet_ucreti     DECIMAL(10,2) NOT NULL DEFAULT 0,
    indirim_tutari    DECIMAL(10,2) NOT NULL DEFAULT 0,
    toplam_tutar      DECIMAL(10,2)
        AS (park_ucreti + hizmet_ucreti - indirim_tutari) STORED,  -- otomatik hesaplanan sutun
    odeme_yontemi     ENUM('Nakit','Kredi Karti') NOT NULL,
    odeme_zamani      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_odeme_kayit     FOREIGN KEY (kayit_id)     REFERENCES park_kayitlari(kayit_id),
    CONSTRAINT fk_odeme_kullanici FOREIGN KEY (kullanici_id) REFERENCES kullanicilar(kullanici_id)
);

-- ---------------------------------------------------------------------
-- 13) SENSOR_OLAYLARI: Park yeri sensorlerinden gelen olay kayitlari (IoT gunlugu)
-- ---------------------------------------------------------------------
CREATE TABLE sensor_olaylari (
    olay_id      INT AUTO_INCREMENT PRIMARY KEY,
    yer_id       INT NOT NULL,
    olay_tipi    ENUM('Arac Algilandi','Yer Bosaldi','Ariza Bildirimi') NOT NULL,
    olay_zamani  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_olay_yer FOREIGN KEY (yer_id) REFERENCES park_yerleri(yer_id)
);
