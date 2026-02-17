<?php
/**
 * Test Database Connection
 * File untuk testing koneksi database Laragon
 * 
 * Buka di browser: http://localhost/API SPPD MOBILE/test_connection.php
 */

require_once 'config.php';

// Test koneksi
$result = checkDbConnection();

// Output hasil test
echo json_encode($result, JSON_PRETTY_PRINT);

// Jika sukses, test query sederhana
if ($result['status'] === 'success') {
    echo "\n\n--- Testing Database Tables ---\n\n";
    
    $conn = getDbConnection();
    
    // List semua tabel
    $tables_query = "SHOW TABLES";
    $tables_result = $conn->query($tables_query);
    
    if ($tables_result) {
        $tables = [];
        while ($row = $tables_result->fetch_array()) {
            $table_name = $row[0];
            
            // Count rows di setiap tabel
            $count_query = "SELECT COUNT(*) as count FROM `$table_name`";
            $count_result = $conn->query($count_query);
            $count_row = $count_result->fetch_assoc();
            
            $tables[] = [
                'table' => $table_name,
                'rows' => $count_row['count']
            ];
        }
        
        echo json_encode([
            'tables' => $tables,
            'total_tables' => count($tables)
        ], JSON_PRETTY_PRINT);
    }
    
    closeDbConnection($conn);
}

?>
