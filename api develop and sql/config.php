<?php
/**
 * Database Configuration File
 * Central configuration untuk koneksi MySQL Laragon
 * 
 * Gunakan file ini untuk menghindari duplicate config di setiap file API
 * 
 * CARA PENGGUNAAN:
 * require_once 'config.php';
 * $conn = getDbConnection();
 */

// Konfigurasi Database
define('DB_HOST', 'localhost');
define('DB_USER', 'root');
define('DB_PASS', '');
define('DB_NAME', 'sppd');
define('DB_PORT', 3307); // Laragon MySQL default port

/**
 * Fungsi untuk mendapatkan koneksi database
 * @return mysqli|null Database connection object atau null jika error
 */
function getDbConnection() {
    $conn = new mysqli(DB_HOST, DB_USER, DB_PASS, DB_NAME, DB_PORT);
    
    if ($conn->connect_error) {
        error_log("Database connection failed: " . $conn->connect_error);
        return null;
    }
    
    // Set charset ke UTF-8
    $conn->set_charset("utf8mb4");
    
    return $conn;
}

/**
 * Fungsi untuk menutup koneksi database
 * @param mysqli $conn Database connection object
 */
function closeDbConnection($conn) {
    if ($conn && !$conn->connect_error) {
        $conn->close();
    }
}

/**
 * Fungsi untuk mengecek koneksi database
 * @return array Status koneksi
 */
function checkDbConnection() {
    $conn = getDbConnection();
    
    if ($conn === null) {
        return [
            'status' => 'error',
            'message' => 'Database connection failed',
            'details' => [
                'host' => DB_HOST,
                'port' => DB_PORT,
                'database' => DB_NAME
            ]
        ];
    }
    
    closeDbConnection($conn);
    
    return [
        'status' => 'success',
        'message' => 'Database connection successful',
        'details' => [
            'host' => DB_HOST,
            'port' => DB_PORT,
            'database' => DB_NAME,
            'user' => DB_USER
        ]
    ];
}

// Auto-load CORS headers untuk semua file yang include config ini
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');
header('Content-Type: application/json; charset=utf-8');

?>
