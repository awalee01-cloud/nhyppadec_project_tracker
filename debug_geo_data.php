<?php
/**
 * Debug Script for Geographic Data
 * Checks if states and LGAs are properly populated
 */

echo "<h2>Geographic Data Debug Report</h2>";
echo "<pre>";

// Include database connection
require_once __DIR__ . '/config/db.php';

// 1. Check Geopolitical Zones
echo "=== 1. GEOPOLITICAL ZONES ===\n";
$zones = fetchAll("SELECT * FROM geopolitical_zones ORDER BY id");
echo "Count: " . count($zones) . "\n";
foreach ($zones as $zone) {
    echo "  ID: {$zone['id']}, Name: {$zone['name']}\n";
}
echo "\n";

// 2. Check States
echo "=== 2. STATES ===\n";
$states = fetchAll("SELECT s.*, z.name as zone_name FROM states s LEFT JOIN geopolitical_zones z ON s.zone_id = z.id ORDER BY s.zone_id, s.name");
echo "Total Count: " . count($states) . "\n";
if (count($states) > 0) {
    echo "Sample states:\n";
    foreach (array_slice($states, 0, 10) as $state) {
        echo "  ID: {$state['id']}, Name: {$state['name']}, Zone: {$state['zone_name']}\n";
    }
    if (count($states) > 10) {
        echo "  ... and " . (count($states) - 10) . " more states\n";
    }
} else {
    echo "  WARNING: No states found in database!\n";
}
echo "\n";

// 3. Check Local Governments
echo "=== 3. LOCAL GOVERNMENTS ===\n";
$lgas = fetchAll("SELECT l.*, s.name as state_name FROM local_governments l LEFT JOIN states s ON l.state_id = s.id ORDER BY l.state_id, l.name");
echo "Total Count: " . count($lgas) . "\n";
if (count($lgas) > 0) {
    echo "Sample LGAs:\n";
    foreach (array_slice($lgas, 0, 10) as $lga) {
        echo "  ID: {$lga['id']}, Name: {$lga['name']}, State: {$lga['state_name']}\n";
    }
    if (count($lgas) > 10) {
        echo "  ... and " . (count($lgas) - 10) . " more LGAs\n";
    }
} else {
    echo "  WARNING: No LGAs found in database!\n";
}
echo "\n";

// 4. Check Wards
echo "=== 4. WARDS ===\n";
$wards = fetchAll("SELECT w.*, l.name as lga_name FROM wards w LEFT JOIN local_governments l ON w.lga_id = l.id ORDER BY w.lga_id, w.name");
echo "Total Count: " . count($wards) . "\n";
if (count($wards) > 0) {
    echo "Sample wards:\n";
    foreach (array_slice($wards, 0, 5) as $ward) {
        echo "  ID: {$ward['id']}, Name: {$ward['name']}, LGA: {$ward['lga_name']}\n";
    }
} else {
    echo "  WARNING: No wards found in database!\n";
}
echo "\n";

// 5. Test API Query for States by Zone
echo "=== 5. TEST API QUERY (States by Zone) ===\n";
if (count($zones) > 0) {
    $testZoneId = $zones[0]['id'];
    echo "Testing with Zone ID: $testZoneId\n";
    $statesByZone = fetchAll("SELECT id, name FROM states WHERE zone_id = ? ORDER BY name", [$testZoneId]);
    echo "States found: " . count($statesByZone) . "\n";
    foreach ($statesByZone as $s) {
        echo "  ID: {$s['id']}, Name: {$s['name']}\n";
    }
}
echo "\n";

// 6. Test API Query for LGAs by State
echo "=== 6. TEST API QUERY (LGAs by State) ===\n";
if (count($states) > 0) {
    $testStateId = $states[0]['id'];
    echo "Testing with State ID: $testStateId\n";
    $lgasByState = fetchAll("SELECT id, name FROM local_governments WHERE state_id = ? ORDER BY name", [$testStateId]);
    echo "LGAs found: " . count($lgasByState) . "\n";
    foreach ($lgasByState as $l) {
        echo "  ID: {$l['id']}, Name: {$l['name']}\n";
    }
}
echo "\n";

// 7. Check for orphaned records
echo "=== 7. DATA INTEGRITY CHECK ===\n";
$orphanStates = fetchAll("SELECT s.* FROM states s LEFT JOIN geopolitical_zones z ON s.zone_id = z.id WHERE z.id IS NULL");
if (count($orphanStates) > 0) {
    echo "WARNING: Found " . count($orphanStates) . " states with invalid zone_id!\n";
} else {
    echo "OK: All states have valid zone_id\n";
}

$orphanLgas = fetchAll("SELECT l.* FROM local_governments l LEFT JOIN states s ON l.state_id = s.id WHERE s.id IS NULL");
if (count($orphanLgas) > 0) {
    echo "WARNING: Found " . count($orphanLgas) . " LGAs with invalid state_id!\n";
} else {
    echo "OK: All LGAs have valid state_id\n";
}

echo "\n";

// 8. Check APP_URL
echo "=== 8. APP_URL CHECK ===\n";
require_once __DIR__ . '/config/constants.php';
echo "APP_URL: " . APP_URL . "\n";
echo "API URL for states: " . APP_URL . "/api/get_states.php?zone_id=1\n";
echo "\n";

echo "=== DIAGNOSIS ===\n";
if (count($zones) == 0) {
    echo "PROBLEM: No geopolitical zones found. Run database.sql or nigeria_complete_data.sql\n";
} elseif (count($states) == 0) {
    echo "PROBLEM: No states found. Run database.sql or nigeria_complete_data.sql to populate data.\n";
} elseif (count($lgas) == 0) {
    echo "PROBLEM: No LGAs found. Run database.sql or nigeria_complete_data.sql to populate data.\n";
} else {
    echo "Database appears to have data. Check:\n";
    echo "1. Browser console for JavaScript errors\n";
    echo "2. Network tab for failed API requests\n";
    echo "3. APP_URL configuration\n";
}

echo "</pre>";
