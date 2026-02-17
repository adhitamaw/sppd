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

// Mengambil nilai inputan untuk SPPD_MST_SEQ
$inputan = isset($_GET['sppd_mst_seq']) ? $_GET['sppd_mst_seq'] : '';

// Use prepared statement to prevent SQL injection
$stmt = $conn->prepare("SELECT * FROM us_hr_tbhr_sppd_ptcpnt_info WHERE SPPD_MST_SEQ = ?");
$stmt->bind_param("s", $inputan);
$stmt->execute();
$result = $stmt->get_result();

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
