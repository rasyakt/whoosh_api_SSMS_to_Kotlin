<?php
require 'config/database.php';
try {
    $stmt = $conn->query("SELECT booking_code, is_paid, is_cancelled, booking_timestamp FROM bookings ORDER BY id DESC LIMIT 5");
    print_r($stmt->fetchAll());
} catch (Exception $e) {
    echo "Error: " . $e->getMessage();
}
