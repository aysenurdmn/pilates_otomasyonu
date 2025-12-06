<?php
try {
    $conn = new PDO("mysql:host=localhost;dbname=perapila_pera_pilates;charset=utf8", "perapila_perapilates", "G8PwrhLs90DV");
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    die("Veritabanı bağlantı hatası: " . $e->getMessage());
}
?>
