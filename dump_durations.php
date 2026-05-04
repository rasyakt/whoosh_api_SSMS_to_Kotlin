<?php
require 'config/database.php';
try {
    $stmt = $conn->query("SELECT sd.*, s1.name as from_name, s2.name as to_name 
                          FROM station_durations sd
                          JOIN stations s1 ON sd.from_station_id = s1.id
                          JOIN stations s2 ON sd.to_station_id = s2.id");
    print_r($stmt->fetchAll());
} catch (Exception $e) {
    echo "Error: " . $e->getMessage();
}
