USE akilli_otopark;

-- 1
SELECT * FROM araclar;

-- 2
SELECT plaka, marka, renk FROM araclar;

-- 3
SELECT * FROM park_yerleri
WHERE durum = 'Dolu';

-- 4
SELECT * FROM arac_tipleri
WHERE saatlik_ucret > 40;

-- 5
SELECT * FROM odemeler
WHERE toplam_tutar < 100;

-- 6
SELECT * FROM araclar
WHERE arac_tipi_id = 1 AND elektrikli_mi = TRUE;

-- 7
SELECT * FROM park_yerleri
WHERE yer_tipi_id = 2 OR yer_tipi_id = 3;

-- 8
SELECT plaka, uye_id FROM araclar
WHERE uye_id <> 1 OR uye_id IS NULL;

-- 9
SELECT tip_adi, saatlik_ucret FROM arac_tipleri
ORDER BY saatlik_ucret ASC;

-- 10
SELECT odeme_id, kayit_id, toplam_tutar FROM odemeler
ORDER BY toplam_tutar DESC;

-- 11
SELECT COUNT(*) AS arac_sayisi FROM araclar;

-- 12
SELECT SUM(toplam_tutar) AS toplam_gelir FROM odemeler;

-- 13
SELECT AVG(toplam_tutar) AS ortalama_odeme FROM odemeler;

-- 14
SELECT MIN(toplam_tutar) AS en_dusuk_odeme,
       MAX(toplam_tutar) AS en_yuksek_odeme
FROM odemeler;

-- 15
SELECT durum, COUNT(*) AS yer_sayisi
FROM park_yerleri
GROUP BY durum;

-- 16
SELECT kullanici_id, SUM(toplam_tutar) AS toplam_tahsilat
FROM odemeler
GROUP BY kullanici_id;

-- 17
SELECT kullanici_id, SUM(toplam_tutar) AS kartla_tahsilat
FROM odemeler
WHERE odeme_yontemi = 'Kredi Karti'
GROUP BY kullanici_id
HAVING SUM(toplam_tutar) > 600;

-- 18
SELECT plaka AS 'Araç Plakası',
       marka AS 'Marka',
       renk  AS 'Renk'
FROM araclar;

-- 19
SELECT odeme_id, park_ucreti, hizmet_ucreti,
       ROUND(park_ucreti / NULLIF(hizmet_ucreti, 0), 2) AS park_hizmet_orani
FROM odemeler;

-- 20
SELECT * FROM odemeler
WHERE toplam_tutar BETWEEN 100 AND 250;

-- 21
SELECT * FROM araclar
WHERE marka IN ('Renault', 'Togg', 'Tesla');

-- 22
SELECT odeme_id, toplam_tutar FROM odemeler
ORDER BY toplam_tutar DESC
LIMIT 5;

-- 23
SELECT DISTINCT renk FROM araclar;

-- 24
SELECT * FROM araclar
WHERE plaka LIKE '34%';

-- 25
SELECT * FROM park_yerleri
WHERE yer_kodu LIKE '%01';

-- 26
SELECT * FROM araclar
WHERE marka LIKE '%o%';

-- 27
SELECT * FROM araclar
WHERE renk NOT LIKE '%z';

-- 28
SELECT araclar.plaka, uyeler.ad, uyeler.soyad
FROM araclar
INNER JOIN uyeler ON araclar.uye_id = uyeler.uye_id;

-- 29
SELECT araclar.plaka, uyeler.ad, uyeler.soyad
FROM araclar
LEFT JOIN uyeler ON araclar.uye_id = uyeler.uye_id;

-- 30
SELECT park_yerleri.yer_kodu, park_kayitlari.kayit_id, park_kayitlari.giris_zamani
FROM park_kayitlari
RIGHT JOIN park_yerleri ON park_kayitlari.yer_id = park_yerleri.yer_id;
