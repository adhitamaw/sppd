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

    $noSppd = $_POST['SPPD_DOC_NO'];
    $tanggalDikeluarkan = $_POST['SPPD_ISSU_DT'];
    $tanggalPermohonan = $_POST['RQEST_DT'];
    $tanggalMulai = $_POST['SPPD_STR_DT'];
    $tanggalAkhir = $_POST['SPPD_END_DT'];
    $tipeOrganisasi = $_POST['ORG_CD'];
    $transportasi = $_POST['TRSPT_CD'];
    $status = $_POST['STAT_CD'];
    $organisasi = $_POST['ORG_NM'];
    $kodeBerangkat =  $_POST['ORG_MGMT_NO'];
    $berangkat = $_POST['SPPD_ORG_MEMO'];
    $kodeTujuan = $_POST['DEST_MGMT_NO'];
    $tujuan = $_POST['SPPD_DEST_MEMO'];
    $maksud = $_POST['PURPS_CNTT'];

    // Use prepared statement to prevent SQL injection
    $stmt = $conn->prepare("INSERT INTO us_hr_tbhr_sppd_mst (SPPD_DOC_NO, SPPD_ISSU_DT, RQEST_DT, SPPD_STR_DT, SPPD_END_DT, ORG_CD, TRSPT_CD, STAT_CD, ORG_NM, ORG_MGMT_NO, SPPD_ORG_MEMO, DEST_MGMT_NO, SPPD_DEST_MEMO, PURPS_CNTT) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");
    $stmt->bind_param("ssssssssssssss", $noSppd, $tanggalDikeluarkan, $tanggalPermohonan, $tanggalMulai, $tanggalAkhir, $tipeOrganisasi, $transportasi, $status, $organisasi, $kodeBerangkat, $berangkat, $kodeTujuan, $tujuan, $maksud);
    
    if ($stmt->execute()) {
        echo json_encode(array('success' => true, 'message' => 'New record created successfully'));
    } else {
        echo json_encode(array('success' => false, 'message' => 'Error: ' . $stmt->error));
    }
    
    $stmt->close();

    $conn->close();
    ?>
