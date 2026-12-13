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

-- RAPOR 4: En çok işlem yapan personel
SELECT kullanicilar.ad_soyad,
       kullanicilar.rol,
       COUNT(odemeler.odeme_id) AS islem_sayisi,
       SUM(odemeler.toplam_tutar) AS toplam_tahsilat
FROM kullanicilar
LEFT JOIN odemeler ON kullanicilar.kullanici_id = odemeler.kullanici_id
GROUP BY kullanicilar.kullanici_id, kullanicilar.ad_soyad, kullanicilar.rol
ORDER BY islem_sayisi DESC;


-- RAPOR 5: Günün en yoğun saatleri (giriş sayısına göre)
SELECT HOUR(giris_zamani) AS saat,
       COUNT(*) AS giris_sayisi
FROM park_kayitlari
GROUP BY HOUR(giris_zamani)
ORDER BY giris_sayisi DESC, saat ASC;
