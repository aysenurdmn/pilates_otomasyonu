-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1
-- Üretim Zamanı: 29 Nis 2025, 21:47:23
-- Sunucu sürümü: 10.4.32-MariaDB
-- PHP Sürümü: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `pera_pilates`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `anketler`
--

CREATE TABLE `anketler` (
  `id` int(11) NOT NULL,
  `egitmen_id` int(11) NOT NULL,
  `baslik` varchar(100) NOT NULL,
  `aciklama` text DEFAULT NULL,
  `tarih` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `anket_cevaplari`
--

CREATE TABLE `anket_cevaplari` (
  `id` int(11) NOT NULL,
  `uye_id` int(11) NOT NULL,
  `soru_id` int(11) NOT NULL,
  `cevap` text NOT NULL,
  `cevap_tarihi` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `anket_sorulari`
--

CREATE TABLE `anket_sorulari` (
  `id` int(11) NOT NULL,
  `anket_id` int(11) NOT NULL,
  `soru_metni` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `duyurular`
--

CREATE TABLE `duyurular` (
  `id` int(11) NOT NULL,
  `egitmen_id` int(11) NOT NULL,
  `baslik` varchar(100) NOT NULL,
  `icerik` text NOT NULL,
  `yayin_tarihi` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `egitmenler`
--

CREATE TABLE `egitmenler` (
  `id` int(11) NOT NULL,
  `kullanici_id` int(11) DEFAULT NULL,
  `ad` varchar(50) DEFAULT NULL,
  `soyad` varchar(50) DEFAULT NULL,
  `telefon` varchar(20) DEFAULT NULL,
  `eposta` varchar(100) DEFAULT NULL,
  `aktif` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `egitmen_ders_saatleri`
--

CREATE TABLE `egitmen_ders_saatleri` (
  `id` int(11) NOT NULL,
  `egitmen_id` int(11) NOT NULL,
  `gun` enum('Pazartesi','Sali','Carsamba','Persembe','Cuma','Cumartesi','Pazar') NOT NULL,
  `saat` time NOT NULL,
  `ders_tipi` enum('PT','GT') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `kayitlar`
--

CREATE TABLE `kayitlar` (
  `id` int(11) NOT NULL,
  `uye_id` int(11) NOT NULL,
  `egitmen_ders_saati_id` int(11) NOT NULL,
  `kayit_tarihi` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `kullanicilar`
--

CREATE TABLE `kullanicilar` (
  `id` int(11) NOT NULL,
  `kullanici_adi` varchar(50) NOT NULL,
  `sifre` varchar(255) NOT NULL,
  `rol` enum('admin','egitmen','uye') NOT NULL,
  `olusturma_tarihi` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `mesajlar`
--

CREATE TABLE `mesajlar` (
  `id` int(11) NOT NULL,
  `gonderen_id` int(11) NOT NULL,
  `alici_id` int(11) NOT NULL,
  `mesaj` text NOT NULL,
  `tarih` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `uyeler`
--

CREATE TABLE `uyeler` (
  `id` int(11) NOT NULL,
  `kullanici_id` int(11) DEFAULT NULL,
  `ad` varchar(50) DEFAULT NULL,
  `soyad` varchar(50) DEFAULT NULL,
  `telefon` varchar(20) DEFAULT NULL,
  `eposta` varchar(100) DEFAULT NULL,
  `kan_grubu` varchar(5) DEFAULT NULL,
  `saglik_durumu` text DEFAULT NULL,
  `kayit_tarihi` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dökümü yapılmış tablolar için indeksler
--

--
-- Tablo için indeksler `anketler`
--
ALTER TABLE `anketler`
  ADD PRIMARY KEY (`id`),
  ADD KEY `egitmen_id` (`egitmen_id`);

--
-- Tablo için indeksler `anket_cevaplari`
--
ALTER TABLE `anket_cevaplari`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uye_id` (`uye_id`,`soru_id`),
  ADD KEY `soru_id` (`soru_id`);

--
-- Tablo için indeksler `anket_sorulari`
--
ALTER TABLE `anket_sorulari`
  ADD PRIMARY KEY (`id`),
  ADD KEY `anket_id` (`anket_id`);

--
-- Tablo için indeksler `duyurular`
--
ALTER TABLE `duyurular`
  ADD PRIMARY KEY (`id`),
  ADD KEY `egitmen_id` (`egitmen_id`);

--
-- Tablo için indeksler `egitmenler`
--
ALTER TABLE `egitmenler`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kullanici_id` (`kullanici_id`);

--
-- Tablo için indeksler `egitmen_ders_saatleri`
--
ALTER TABLE `egitmen_ders_saatleri`
  ADD PRIMARY KEY (`id`),
  ADD KEY `egitmen_id` (`egitmen_id`);

--
-- Tablo için indeksler `kayitlar`
--
ALTER TABLE `kayitlar`
  ADD PRIMARY KEY (`id`),
  ADD KEY `uye_id` (`uye_id`),
  ADD KEY `egitmen_ders_saati_id` (`egitmen_ders_saati_id`);

--
-- Tablo için indeksler `kullanicilar`
--
ALTER TABLE `kullanicilar`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kullanici_adi` (`kullanici_adi`);

--
-- Tablo için indeksler `mesajlar`
--
ALTER TABLE `mesajlar`
  ADD PRIMARY KEY (`id`),
  ADD KEY `gonderen_id` (`gonderen_id`),
  ADD KEY `alici_id` (`alici_id`);

--
-- Tablo için indeksler `uyeler`
--
ALTER TABLE `uyeler`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kullanici_id` (`kullanici_id`);

--
-- Dökümü yapılmış tablolar için AUTO_INCREMENT değeri
--

--
-- Tablo için AUTO_INCREMENT değeri `anketler`
--
ALTER TABLE `anketler`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `anket_cevaplari`
--
ALTER TABLE `anket_cevaplari`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `anket_sorulari`
--
ALTER TABLE `anket_sorulari`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `duyurular`
--
ALTER TABLE `duyurular`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `egitmenler`
--
ALTER TABLE `egitmenler`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `egitmen_ders_saatleri`
--
ALTER TABLE `egitmen_ders_saatleri`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `kayitlar`
--
ALTER TABLE `kayitlar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `kullanicilar`
--
ALTER TABLE `kullanicilar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `mesajlar`
--
ALTER TABLE `mesajlar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `uyeler`
--
ALTER TABLE `uyeler`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Dökümü yapılmış tablolar için kısıtlamalar
--

--
-- Tablo kısıtlamaları `anketler`
--
ALTER TABLE `anketler`
  ADD CONSTRAINT `anketler_ibfk_1` FOREIGN KEY (`egitmen_id`) REFERENCES `egitmenler` (`id`) ON DELETE CASCADE;

--
-- Tablo kısıtlamaları `anket_cevaplari`
--
ALTER TABLE `anket_cevaplari`
  ADD CONSTRAINT `anket_cevaplari_ibfk_1` FOREIGN KEY (`uye_id`) REFERENCES `uyeler` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `anket_cevaplari_ibfk_2` FOREIGN KEY (`soru_id`) REFERENCES `anket_sorulari` (`id`) ON DELETE CASCADE;

--
-- Tablo kısıtlamaları `anket_sorulari`
--
ALTER TABLE `anket_sorulari`
  ADD CONSTRAINT `anket_sorulari_ibfk_1` FOREIGN KEY (`anket_id`) REFERENCES `anketler` (`id`) ON DELETE CASCADE;

--
-- Tablo kısıtlamaları `duyurular`
--
ALTER TABLE `duyurular`
  ADD CONSTRAINT `duyurular_ibfk_1` FOREIGN KEY (`egitmen_id`) REFERENCES `egitmenler` (`id`) ON DELETE CASCADE;

--
-- Tablo kısıtlamaları `egitmenler`
--
ALTER TABLE `egitmenler`
  ADD CONSTRAINT `egitmenler_ibfk_1` FOREIGN KEY (`kullanici_id`) REFERENCES `kullanicilar` (`id`) ON DELETE CASCADE;

--
-- Tablo kısıtlamaları `egitmen_ders_saatleri`
--
ALTER TABLE `egitmen_ders_saatleri`
  ADD CONSTRAINT `egitmen_ders_saatleri_ibfk_1` FOREIGN KEY (`egitmen_id`) REFERENCES `egitmenler` (`id`) ON DELETE CASCADE;

--
-- Tablo kısıtlamaları `kayitlar`
--
ALTER TABLE `kayitlar`
  ADD CONSTRAINT `kayitlar_ibfk_1` FOREIGN KEY (`uye_id`) REFERENCES `uyeler` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `kayitlar_ibfk_2` FOREIGN KEY (`egitmen_ders_saati_id`) REFERENCES `egitmen_ders_saatleri` (`id`) ON DELETE CASCADE;

--
-- Tablo kısıtlamaları `mesajlar`
--
ALTER TABLE `mesajlar`
  ADD CONSTRAINT `mesajlar_ibfk_1` FOREIGN KEY (`gonderen_id`) REFERENCES `kullanicilar` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `mesajlar_ibfk_2` FOREIGN KEY (`alici_id`) REFERENCES `kullanicilar` (`id`) ON DELETE CASCADE;

--
-- Tablo kısıtlamaları `uyeler`
--
ALTER TABLE `uyeler`
  ADD CONSTRAINT `uyeler_ibfk_1` FOREIGN KEY (`kullanici_id`) REFERENCES `kullanicilar` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
