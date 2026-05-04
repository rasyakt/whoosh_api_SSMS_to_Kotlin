<?php
require 'config/database.php';
try {
    $stmt = $conn->query("SELECT * FROM pricing_rules");
    print_r($stmt->fetchAll());
} catch (Exception $e) {
    echo "Error: " . $e->getMessage();
}
