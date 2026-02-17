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

// Handle HTTP DELETE request
if ($_SERVER['REQUEST_METHOD'] === 'DELETE') {
    // Ambil data SPPD_MST_SEQ yang akan dihapus dari body request
    $data = json_decode(file_get_contents("php://input"), true);
    $sppd_mst_seq = $data['SPPD_MST_SEQ'];

    // Use prepared statement to prevent SQL injection
    $stmt = $conn->prepare("DELETE FROM us_hr_tbhr_sppd_mst WHERE SPPD_MST_SEQ = ?");
    $stmt->bind_param("i", $sppd_mst_seq);

    if ($stmt->execute()) {
        echo json_encode(array('success' => true, 'message' => 'Berhasil menghapus SPPD dengan SPPD_MST_SEQ ' . $sppd_mst_seq));
    } else {
        echo json_encode(array('success' => false, 'message' => 'Gagal menghapus SPPD: ' . $stmt->error));
    }
    
    $stmt->close();
}

$conn->close();
?>
