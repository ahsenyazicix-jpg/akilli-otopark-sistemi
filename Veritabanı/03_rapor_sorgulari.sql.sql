USE akilli_otopark;

-- RAPOR 1: Şu an otoparkta bulunan araçlar ve park yerleri
SELECT araclar.plaka,
       park_yerleri.yer_kodu,
       katlar.kat_adi,
       park_kayitlari.giris_zamani
FROM park_kayitlari
JOIN araclar      ON park_kayitlari.arac_id = araclar.arac_id
JOIN park_yerleri ON park_kayitlari.yer_id  = park_yerleri.yer_id
JOIN katlar       ON park_yerleri.kat_id    = katlar.kat_id
WHERE park_kayitlari.cikis_zamani IS NULL;



-- RAPOR 2: En çok gelen araçlar
SELECT araclar.plaka,
       COUNT(*) AS giris_sayisi
FROM park_kayitlari
JOIN araclar ON park_kayitlari.arac_id = araclar.arac_id
GROUP BY araclar.plaka
ORDER BY giris_sayisi DESC;

-- RAPOR 3: Günlük gelir
SELECT DATE(odeme_zamani) AS tarih,
       COUNT(*) AS islem_sayisi,
       SUM(toplam_tutar) AS gunluk_gelir
FROM odemeler
GROUP BY DATE(odeme_zamani)
ORDER BY tarih;