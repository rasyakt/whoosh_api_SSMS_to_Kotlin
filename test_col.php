<?php
require 'config/database.php';
try {
    $stmt = $conn->query('SELECT TOP 1 refund_amount FROM bookings');
    echo "Column exists. Value: ";
    print_r($stmt->fetch());
} catch (Exception $e) {
    echo "Error: " . $e->getMessage();
}
