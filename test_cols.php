<?php
require 'config/database.php';
$cols = ['refund_amount', 'bank_name', 'account_no', 'account_holder'];
foreach ($cols as $col) {
    try {
        $stmt = $conn->query("SELECT TOP 1 $col FROM bookings");
        echo "Column $col exists.\n";
    } catch (Exception $e) {
        echo "Column $col DOES NOT exist.\n";
    }
}
