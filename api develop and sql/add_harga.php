<?php
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');
header('Content-Type: application/json');

$servername = "localhost";
$username = "root";
$password = "";
$dbname = "sppd";
$port = 3307; // Laragon MySQL port

// Membuat koneksi
$conn = new mysqli($servername, $username, $password, $dbname, $port);

// Memeriksa koneksi
if ($conn->connect_error) {
    echo json_encode(array('success' => false, 'message' => 'Connection failed: ' . $conn->connect_error));
    exit;
}

// Mengambil data POST
$sppdMstSeq = $_POST['SPPD_MST_SEQ'];
$namaBarang = $_POST['SPPD_ITEM_NM'];
$jumlahBarang = $_POST['ITEM_QTY'];
$hargaTotal = $_POST['SPPD_FEE_AMT'];
$feeType = isset($_POST['FEE_TP_CD']) ? $_POST['FEE_TP_CD'] : 'FEE01';

// Generate SPPD_SEQ by getting MAX + 1
$seqResult = $conn->query("SELECT COALESCE(MAX(SPPD_SEQ), 0) + 1 as next_seq FROM us_hr_tbhr_sppd_fee");
$seqRow = $seqResult->fetch_assoc();
$sppdSeq = $seqRow['next_seq'];

// Generate SPPD_FEE_SEQ by getting MAX + 1 for this SPPD_MST_SEQ
$feeSeqResult = $conn->query("SELECT COALESCE(MAX(SPPD_FEE_SEQ), 0) + 1 as next_fee_seq FROM us_hr_tbhr_sppd_fee WHERE SPPD_MST_SEQ = $sppdMstSeq");
$feeSeqRow = $feeSeqResult->fetch_assoc();
$sppdFeeSeq = $feeSeqRow['next_fee_seq'];

// Use prepared statement to prevent SQL injection
$stmt = $conn->prepare("INSERT INTO us_hr_tbhr_sppd_fee (SPPD_SEQ, SPPD_MST_SEQ, SPPD_FEE_SEQ, SPPD_ITEM_NM, ITEM_QTY, SPPD_FEE_AMT, FEE_TP_CD, ACCM_YN, SPPD_ITEM_USE_YN) VALUES (?, ?, ?, ?, ?, ?, ?, 'N', 'Y')");
$stmt->bind_param("iiisids", $sppdSeq, $sppdMstSeq, $sppdFeeSeq, $namaBarang, $jumlahBarang, $hargaTotal, $feeType);

if ($stmt->execute()) {
    echo json_encode(array('success' => true, 'message' => 'Data harga berhasil ditambahkan'));
} else {
    echo json_encode(array('success' => false, 'message' => 'Error: ' . $stmt->error));
}

$stmt->close();
$conn->close();
?>
