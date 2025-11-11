--Veri Tabaný Oluþturma

CREATE DATABASE foy3 ON PRIMARY 
(
    NAME = foy3_data,
    FILENAME = 'C:\foy3\foy3data.mdf',
    SIZE = 8MB,
    MAXSIZE = UNLIMITED,
    FILEGROWTH = 10%
)
LOG ON 
(
    NAME = foy3_log,
    FILENAME = 'C:\foy3\foy3data.ldf',
    SIZE = 8MB,
    MAXSIZE = UNLIMITED,
    FILEGROWTH = 10%
);

--1.Soru Tablolarý Oluþturma
CREATE TABLE birimler (
    birim_id INT PRIMARY KEY,
    birim_ad CHAR(25) NOT NULL
);

CREATE TABLE calisanlar (
    calisan_id INT PRIMARY KEY,
    ad CHAR(25),
    soyad CHAR(25),
    maas INT,
    katilmaTarihi DATETIME,
    calisan_birim_id INT NOT NULL,
    FOREIGN KEY (calisan_birim_id) REFERENCES birimler(birim_id)
);

CREATE TABLE ikramiye (
    ikramiye_calisan_id INT NOT NULL,
	FOREIGN KEY (ikramiye_calisan_id) REFERENCES calisanlar(calisan_id),
    ikramiye_ucret INT,
    ikramiye_tarih DATETIME
);

CREATE TABLE unvan (
    unvan_calisan_id INT NOT NULL,
	FOREIGN KEY (unvan_calisan_id) REFERENCES calisanlar(calisan_id),
    unvan_calisan CHAR(25),
    unvan_tarih DATETIME 
);

--2. Soru Tabloya Veri Ekleme

INSERT INTO birimler (birim_id, birim_ad) VALUES
(1, 'Yazýlým'),
(2, 'Donaným'),
(3, 'Güvenlik');

INSERT INTO calisanlar (calisan_id, ad, soyad, maas, katilmaTarihi, calisan_birim_id) VALUES
(1, 'Ýsmail', 'Ýþeri', 100000, '2014-02-20 00:00:00.000', 1),
(2, 'Hami', 'Satýlmýþ', 80000, '2014-06-11 00:00:00.000', 1),
(3, 'Durmuþ', 'Þahin', 300000, '2014-02-20 00:00:00.000', 2),
(4, 'Kaðan', 'Yazar', 500000, '2014-02-20 00:00:00.000', 3),
(5, 'Meyrem', 'Soysaldý', 500000, '2014-06-11 00:00:00.000', 3),
(6, 'Duygu', 'Akþehir', 200000, '2014-06-11 00:00:00.000', 2),
(7, 'Kübra', 'Seyhan', 75000, '2014-01-20 00:00:00.000', 1),
(8, 'Gülcan', 'Yýldýz', 90000, '2014-04-11 00:00:00.000', 3);

INSERT INTO ikramiye (ikramiye_calisan_id, ikramiye_ucret, ikramiye_tarih) VALUES
(1, 5000, '2016-02-20 00:00:00.000'),
(2, 3000, '2016-06-11 00:00:00.000'),
(3, 4000, '2016-02-20 00:00:00.000'),
(1, 4500, '2016-02-20 00:00:00.000'),
(2, 3500, '2016-06-11 00:00:00.000');

INSERT INTO unvan (unvan_calisan_id, unvan_calisan, unvan_tarih) VALUES
(1, 'Yönetici', '2016-02-20 00:00:00.000'),
(2, 'Personel', '2016-06-11 00:00:00.000'),
(8, 'Personel', '2016-06-11 00:00:00.000'),
(5, 'Müdür', '2016-06-11 00:00:00.000'),
(4, 'Yönetici Yardýmcýsý', '2016-06-11 00:00:00.000'),
(7, 'Personel', '2016-06-11 00:00:00.000'),
(6, 'Takým Lideri', '2016-06-11 00:00:00.000'),
(3, 'Takým Lideri', '2016-06-11 00:00:00.000');

--2. Soru Tablo Kontrol

SELECT * FROM birimler;
SELECT * FROM calisanlar;
SELECT * FROM ikramiye;
SELECT * FROM unvan;

--3.Soru Yazýlým veya Donaným birimlerinde çalýþanlarýn ad, soyad ve maaþ bilgilerini listeleyen SQL sorgusu

SELECT c.ad, c.soyad, c.maas
FROM calisanlar c
JOIN birimler b ON c.calisan_birim_id = b.birim_id
WHERE b.birim_ad IN ('Yazýlým', 'Donaným');

--4.Soru  Maaþý en yüksek olan çalýþanlarýn ad, soyad ve maaþ bilgilerini listeleyen SQL sorgusu

SELECT ad, soyad, maas
FROM calisanlar
WHERE maas = (SELECT MAX(maas) FROM calisanlar);

--5.Soru Birimlerin her birinde kaç adet çalýþan olduðunu ve birimlerin isimlerini listeleyen sorgu

SELECT b.birim_ad, COUNT(c.calisan_id) AS calisan_sayisi
FROM birimler b
LEFT JOIN calisanlar c ON b.birim_id = c.calisan_birim_id
GROUP BY b.birim_ad;

--6.Soru Birden fazla çalýþana ait olan unvanlarýn isimlerini ve o unvan altýnda çalýþanlarýn sayýsýný listeleyen sorgu

SELECT unvan_calisan, COUNT(unvan_calisan_id) AS calisan_sayisi
FROM Unvan
GROUP BY unvan_calisan
HAVING COUNT(unvan_calisan_id) > 1;

--7.Soru Maaþlarý “50000” ve “100000” arasýnda deðiþen çalýþanlarýn ad, soyad ve maaþ bilgilerini listeleyen sorgu

SELECT ad, soyad, maas
FROM calisanlar
WHERE maas BETWEEN 50000 AND 100000;

--8.Soru Ýkramiye hakkýna sahip çalýþanlara ait ad, soyad, birim, unvan ve ikramiye ücreti bilgilerini listeleyen sorgu

SELECT c.ad, c.soyad, b.birim_ad, u.unvan_calisan, i.ikramiye_ucret
FROM calisanlar c
JOIN birimler b ON c.calisan_birim_id = b.birim_id
JOIN unvan u ON c.calisan_id = u.unvan_calisan_id
JOIN ikramiye i ON c.calisan_id = i.ikramiye_calisan_id;

--9.Soru Ünvaný Yönetici ve Müdür olan çalýþanlarýn ad, soyad ve ünvanlarýný listeleyen sorgu

SELECT c.ad, c.soyad, u.unvan_calisan
FROM calisanlar c
JOIN unvan u ON c.calisan_id = u.unvan_calisan_id
WHERE u.unvan_calisan IN ('Yönetici', 'Müdür');

--10.Soru Her bir birimde en yüksek maaþ alan çalýþanlarýn ad, soyad ve maaþ bilgilerini listeleyen sorgu

SELECT c.ad, c.soyad, c.maas, c.calisan_birim_id
FROM calisanlar c
WHERE c.maas = (
    SELECT MAX(c2.maas)
    FROM calisanlar c2
    WHERE c2.calisan_birim_id = c.calisan_birim_id
);
