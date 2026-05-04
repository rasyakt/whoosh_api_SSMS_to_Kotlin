<?php
require 'config/database.php';
try {
    $stmt = $conn->query("SELECT count(*) FROM countries");
    echo "Count: " . $stmt->fetchColumn();
} catch (Exception $e) {
    echo "Error: " . $e->getMessage();
}
