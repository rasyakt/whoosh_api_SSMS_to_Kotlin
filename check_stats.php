<?php
require 'config/database.php';
try {
    $stmt = $conn->query("SELECT is_paid, count(*) as count FROM bookings GROUP BY is_paid");
    print_r($stmt->fetchAll());
} catch (Exception $e) {
    echo "Error: " . $e->getMessage();
}
