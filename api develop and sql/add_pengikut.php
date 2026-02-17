<?php
    header('Access-Control-Allow-Origin: *');
    header('Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS');
    header('Access-Control-Allow-Headers: Content-Type');

    $servername = "localhost";
    $username = "root";
    $password = "";
    $dbname = "sppd";
    $port = 3307; // Laragon MySQL port

    $conn = new mysqli($servername, $username, $password, $dbname, $port);

    if ($conn->connect_error) {
        die("Connection failed: " . $conn->connect_error);
    }

    $id = $_POST['PTCPNT_ID'];
    $mst =  $_POST['SPPD_MST_SEQ'];
    $jenis = $_POST['PTCPNT_TP_CD'];
    $nama = $_POST['PTCPNT_NM'];
    $organisasi = $_POST['GVRMT_ORG_NM'];
    $tipe = $_POST['SPPD_TP_CD'];
    $kodeBerangkat = $_POST['ORG_MGMT_NO'];
    $berangkat = $_POST['SPPD_ORG_MEMO'];
    $kodeTujuan = $_POST['DEST_MGMT_NO'];
    $tujuan = $_POST['SPPD_DEST_MEMO'];
    $periodeAwal = $_POST['SPPD_STR_DT'];
    $periodeAkhir = $_POST['SPPD_END_DT'];
    $tujuanBisnis =  $_POST['SPPD_OBJ_MEMO'];
    $wilayah = $_POST['REGN_TP_CD'];
    $status = $_POST['SPPD_STAT_CD'];
    $golongan = $_POST['GRD_CD'];
    $jabatan = $_POST['SPPD_CLS_CD'];
    $jenisTujuan = $_POST['DEST_TP_CD'];

    // Generate SPPD_SEQ by getting MAX + 1
    $seqResult = $conn->query("SELECT COALESCE(MAX(SPPD_SEQ), 0) + 1 as next_seq FROM us_hr_tbhr_sppd_ptcpnt_info");
    $seqRow = $seqResult->fetch_assoc();
    $sppdSeq = $seqRow['next_seq'];

    // Use prepared statement to prevent SQL injection
    $stmt = $conn->prepare("INSERT INTO us_hr_tbhr_sppd_ptcpnt_info (SPPD_SEQ, PTCPNT_ID, SPPD_MST_SEQ, PTCPNT_TP_CD, PTCPNT_NM, GVRMT_ORG_NM, SPPD_TP_CD, ORG_MGMT_NO, SPPD_ORG_MEMO, DEST_MGMT_NO, SPPD_DEST_MEMO, SPPD_STR_DT, SPPD_END_DT, SPPD_OBJ_MEMO, REGN_TP_CD, SPPD_STAT_CD, GRD_CD, SPPD_CLS_CD, DEST_TP_CD, SPPD_DOC_NO) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'SPPD-DOC')");
    $stmt->bind_param("issssssssssssssssss", $sppdSeq, $id, $mst, $jenis, $nama, $organisasi, $tipe, $kodeBerangkat, $berangkat, $kodeTujuan, $tujuan, $periodeAwal, $periodeAkhir, $tujuanBisnis, $wilayah, $status, $golongan, $jabatan, $jenisTujuan);
    
    if ($stmt->execute()) {
        echo json_encode(array('success' => true, 'message' => 'New record created successfully'));
    } else {
        echo json_encode(array('success' => false, 'message' => 'Error: ' . $stmt->error));
    }
    
    $stmt->close();

    $conn->close();
    ?>
