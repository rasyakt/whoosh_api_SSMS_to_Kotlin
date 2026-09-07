<?php
require 'config/database.php';
try {
    $stmt = $conn->query("SELECT * FROM users LIMIT 1");
    print_r($stmt->fetch());
} catch (Exception $e) {
    echo "Error: " . $e->getMessage();
}
