<?php
$site_url = "https://perapilatesstudio.com/";

define("SITE_URL", $site_url);
define("TITLE", "Pera Pilates Stüdyosu");
define("RESIMLER", $site_url . "assets/images/");
define("CSSLER", $site_url . "assets/css/");
define("JSLER", $site_url . "assets/js/");
define("TEMA", $site_url . "assets/tema/");

require_once 'includes/db.php';
require_once 'includes/fonksiyonlar.php';


$FONK = new FONK();

try {
    $conn = new PDO("mysql:host=localhost;dbname=perapila_pera_pilates;charset=utf8", "perapila_perapilates", "G8PwrhLs90DV");
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    die("Veritabanı bağlantı hatası: " . $e->getMessage());
}
?>
