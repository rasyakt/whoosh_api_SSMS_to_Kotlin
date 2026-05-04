<?php
require 'config/database.php';
try {
    $stmt = $conn->query("SELECT TOP 1 * FROM users");
    print_r($stmt->fetch());
} catch (Exception $e) {
    echo "Error: " . $e->getMessage();
}
