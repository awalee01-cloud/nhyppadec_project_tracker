<?php
/**
 * Clean up geopolitical zones - keep only North West, North East, North Central
 * This script removes South East, South South, and South West zones
 * 
 * Usage: php cleanup_zones.php
 */

require_once __DIR__ . '/config/db.php';

echo "=== Cleaning up geopolitical zones ===\n\n";

// Zones to keep (Northern zones only) - with both space and hyphen variants
$keepZonesPatterns = [
    'North West', 'North-West', 'NorthWest',
    'North East', 'North-East', 'NorthEast', 
    'North Central', 'North-Central', 'NorthCentral'
];

// Get all current zones
$allZones = fetchAll("SELECT id, name FROM geopolitical_zones");
echo "Current zones in database:\n";
foreach ($allZones as $z) {
    echo "  - ID: {$z['id']}, Name: {$z['name']}\n";
}

// Count records before cleanup
$beforeStates = fetchAll("SELECT COUNT(*) as cnt FROM states")[0]['cnt'];
$beforeLgas = fetchAll("SELECT COUNT(*) as cnt FROM local_governments")[0]['cnt'];
$beforeWards = fetchAll("SELECT COUNT(*) as cnt FROM wards")[0]['cnt'];

echo "\n=== Before Cleanup ===\n";
echo "States: $beforeStates\n";
echo "LGAs: $beforeLgas\n";
echo "Wards: $beforeWards\n";

// Determine which zones to delete
$zonesToDelete = [];
foreach ($allZones as $zone) {
    // Check if zone name matches any keep pattern (case-insensitive)
    $shouldKeep = false;
    foreach ($keepZonesPatterns as $pattern) {
        if (strcasecmp($zone['name'], $pattern) === 0) {
            $shouldKeep = true;
            break;
        }
    }
    
    if (!$shouldKeep) {
        $zonesToDelete[] = $zone;
    }
}

echo "\nZones to delete:\n";
foreach ($zonesToDelete as $zone) {
    echo "  - {$zone['name']} (ID: {$zone['id']})\n";
}

// Delete zones
$deleted = 0;
foreach ($zonesToDelete as $zone) {
    echo "\nDeleting: {$zone['name']} (ID: {$zone['id']})\n";
    
    // Get states in this zone
    $states = fetchAll("SELECT id FROM states WHERE zone_id = ?", [$zone['id']]);
    
    foreach ($states as $state) {
        // Delete wards for this state
        query("DELETE w FROM wards w 
            JOIN local_governments lg ON w.lga_id = lg.id 
            WHERE lg.state_id = ?", [$state['id']]);
        echo "  - Deleted wards for state ID {$state['id']}\n";
        
        // Delete LGAs for this state
        query("DELETE FROM local_governments WHERE state_id = ?", [$state['id']]);
        echo "  - Deleted LGAs for state ID {$state['id']}\n";
    }
    
    // Delete states
    query("DELETE FROM states WHERE zone_id = ?", [$zone['id']]);
    echo "  - Deleted states for zone {$zone['name']}\n";
    
    // Delete the zone
    query("DELETE FROM geopolitical_zones WHERE id = ?", [$zone['id']]);
    echo "  - Deleted zone {$zone['name']}\n";
    
    $deleted++;
}

// Count records after cleanup
$afterStates = fetchAll("SELECT COUNT(*) as cnt FROM states")[0]['cnt'];
$afterLgas = fetchAll("SELECT COUNT(*) as cnt FROM local_governments")[0]['cnt'];
$afterWards = fetchAll("SELECT COUNT(*) as cnt FROM wards")[0]['cnt'];
$afterZones = fetchAll("SELECT COUNT(*) as cnt FROM geopolitical_zones")[0]['cnt'];

echo "\n=== After Cleanup ===\n";
echo "Zones: $afterZones\n";
echo "States: $afterStates (removed " . ($beforeStates - $afterStates) . ")\n";
echo "LGAs: $afterLgas (removed " . ($beforeLgas - $afterLgas) . ")\n";
echo "Wards: $afterWards (removed " . ($beforeWards - $afterWards) . ")\n";

// Show remaining zones
echo "\nRemaining zones:\n";
$remainingZones = fetchAll("SELECT * FROM geopolitical_zones");
foreach ($remainingZones as $z) {
    echo "  - ID: {$z['id']}, Name: {$z['name']}\n";
}

echo "\n=== Summary ===\n";
echo "Deleted $deleted zone(s)\n";
echo "\nDone!\n";
