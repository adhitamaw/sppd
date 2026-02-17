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

// Order by SPPD_MST_SEQ DESC to show newest entries first
// Also get count of participants and sum of fees
$sql = "SELECT 
    m.*,
    COALESCE(p.jumlah_pengikut, 0) as jumlah_pengikut,
    COALESCE(f.total_biaya, 0) as total_biaya
FROM us_hr_tbhr_sppd_mst m
LEFT JOIN (
    SELECT SPPD_MST_SEQ, COUNT(*) as jumlah_pengikut 
    FROM us_hr_tbhr_sppd_ptcpnt_info 
    GROUP BY SPPD_MST_SEQ
) p ON m.SPPD_MST_SEQ = p.SPPD_MST_SEQ
LEFT JOIN (
    SELECT SPPD_MST_SEQ, SUM(SPPD_FEE_AMT) as total_biaya 
    FROM us_hr_tbhr_sppd_fee 
    GROUP BY SPPD_MST_SEQ
) f ON m.SPPD_MST_SEQ = f.SPPD_MST_SEQ
ORDER BY m.SPPD_MST_SEQ DESC";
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