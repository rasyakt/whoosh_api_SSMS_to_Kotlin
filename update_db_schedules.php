<?php
require_once __DIR__ . '/config/database.php';

try {
    // 1. Create schedules table
    $sql = "IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'schedules')
    BEGIN
        CREATE TABLE schedules (
            id INT IDENTITY(1,1) PRIMARY KEY,
            train_code NVARCHAR(10) NOT NULL,
            departure_time NVARCHAR(10) NOT NULL,
            origin_station_id INT NOT NULL,
            destination_station_id INT NOT NULL,
            is_active BIT DEFAULT 1
        );
    END";
    $conn->exec($sql);

    // 2. Clear and Seed schedules
    $conn->exec("DELETE FROM schedules");
    
    $stations_map = [];
    $stations_list = $conn->query("SELECT id, name FROM stations")->fetchAll();
    foreach($stations_list as $s) {
        $stations_map[$s['name']] = $s['id'];
    }

    $halimToTegalluar = ["06:25", "07:00", "07:25", "08:00", "08:25", "09:00", "09:25", "10:00", "10:25", "11:00", "11:25", "12:00", "12:25", "13:00", "13:25", "14:00", "14:25", "15:00", "15:25", "16:00", "16:25", "17:00", "17:25", "18:00", "18:25", "19:00", "19:25", "20:00", "20:25", "21:00", "21:25"];
    $tegalluarToHalim = ["06:05", "06:35", "07:05", "07:35", "08:05", "08:35", "09:05", "09:35", "10:05", "10:35", "11:05", "11:35", "12:05", "12:35", "13:05", "13:35", "14:05", "14:35", "15:05", "15:35", "16:05", "16:35", "17:05", "17:35", "18:05", "18:35", "19:05", "19:35", "20:05", "20:35", "21:05"];

    $eastStations = ["Halim", "Karawang", "Padalarang", "Tegalluar"];
    $westStations = ["Tegalluar", "Padalarang", "Karawang", "Halim"];

    function addMinutes($time, $minutes) {
        $t = explode(':', $time);
        $total = $t[0] * 60 + $t[1] + $minutes;
        return sprintf("%02d:%02d", floor($total / 60) % 24, $total % 60);
    }

    $count = 0;
    // Halim -> Tegalluar (Eastbound)
    foreach ($halimToTegalluar as $index => $startTime) {
        $trainCode = "G" . (1003 + ($index * 2));
        $isRegular = ($index % 2 == 0);

        for ($i = 0; $i < count($eastStations); $i++) {
            for ($j = $i + 1; $j < count($eastStations); $j++) {
                $origin = $eastStations[$i];
                $dest = $eastStations[$j];
                
                if (!$isRegular && ($origin == "Karawang" || $dest == "Karawang")) continue;

                // Calculate departure time from origin (DYNAMIC OFFSETS)
                $offset = 0;
                if ($origin == "Karawang") $offset = 17;
                if ($origin == "Padalarang") $offset = $isRegular ? 40 : 33;
                
                $departureTime = addMinutes($startTime, $offset);
                
                $conn->prepare("INSERT INTO schedules (train_code, departure_time, origin_station_id, destination_station_id) VALUES (?, ?, ?, ?)")
                     ->execute([$trainCode, $departureTime, $stations_map[$origin], $stations_map[$dest]]);
                $count++;
            }
        }
    }

    // Tegalluar -> Halim (Westbound)
    foreach ($tegalluarToHalim as $index => $startTime) {
        $trainCode = "G" . (1004 + ($index * 2));
        $isRegular = ($index % 2 != 0);

        for ($i = 0; $i < count($westStations); $i++) {
            for ($j = $i + 1; $j < count($westStations); $j++) {
                $origin = $westStations[$i];
                $dest = $westStations[$j];
                
                if (!$isRegular && ($origin == "Karawang" || $dest == "Karawang")) continue;

                $offset = 0;
                if ($origin == "Padalarang") $offset = 18;
                if ($origin == "Karawang") $offset = 39;
                
                $departureTime = addMinutes($startTime, $offset);
                
                $conn->prepare("INSERT INTO schedules (train_code, departure_time, origin_station_id, destination_station_id) VALUES (?, ?, ?, ?)")
                     ->execute([$trainCode, $departureTime, $stations_map[$origin], $stations_map[$dest]]);
                $count++;
            }
        }
    }

    echo "Database updated successfully with $count schedule entries across all routes.";
} catch (Exception $e) {
    echo "Error: " . $e->getMessage();
}
?>
