<?php
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');

$servername = "localhost";
$username = "root";
$password = "";
$dbname = "sppd";
$port = 3307; // Laragon MySQL port

// Membuat koneksi
$conn = new mysqli($servername, $username, $password, $dbname, $port);

// Memeriksa koneksi
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

// Query untuk mengambil data pesawat dari tabel pesawat
// Jika tabel pesawat belum ada, jalankan create_table_pesawat.sql terlebih dahulu
$sql = "SELECT Asal, Tujuan, harga FROM pesawat ORDER BY Asal, Tujuan";

$result = $conn->query($sql);

$sppd_data = array();

if ($result->num_rows > 0) {
    while($row = $result->fetch_assoc()) {
        $sppd_data[] = $row;
    }
} else {
    echo "0 results";
}

$conn->close();

header('Content-Type: application/json');
echo json_encode($sppd_data);
?>
