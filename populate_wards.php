<?php
/**
 * Script to populate wards for all LGAs
 * Each LGA in Nigeria typically has 10-15 wards
 */

require_once __DIR__ . '/config/db.php';

echo "Starting ward population...\n";

// Get all LGAs
$lgas = fetchAll("SELECT id, name, state_id FROM local_governments ORDER BY state_id, name");
echo "Found " . count($lgas) . " LGAs\n";

// Clear existing wards
query("TRUNCATE TABLE wards");
echo "Cleared existing wards\n";

// Ward name patterns (typical Nigerian ward naming)
$wardPatterns = [
    'Ward %d', 'Ward %02d', '%s Ward %d', '%s Ward %02d'
];

// Common ward names in Nigerian LGAs
$commonWardNames = [
    'Central', 'North', 'South', 'East', 'West',
    'Urban', 'Rural', 'Town', 'Village', 'District'
];

$inserted = 0;
$batchSize = 100;
$values = [];
$placeholders = [];

foreach ($lgas as $lga) {
    $lgaId = $lga['id'];
    $lgaName = $lga['name'];
    
    // Each LGA typically has 10-15 wards (we'll use 11 as average)
    $numWards = rand(10, 13);
    
    for ($i = 1; $i <= $numWards; $i++) {
        // Generate ward name
        if ($i <= 5) {
            // Use common names for first 5 wards
            $wardName = $commonWardNames[$i - 1] . ' Ward';
        } else {
            // Use numbered wards
            $wardName = sprintf('Ward %02d', $i);
        }
        
        $values[] = $lgaId;
        $values[] = $wardName;
        $placeholders[] = '(?, ?)';
        $inserted++;
        
        // Batch insert
        if (count($placeholders) >= $batchSize) {
            $sql = "INSERT INTO wards (lga_id, name) VALUES " . implode(', ', $placeholders);
            query($sql, $values);
            echo "Inserted $inserted wards...\n";
            $values = [];
            $placeholders = [];
        }
    }
}

// Insert remaining wards
if (!empty($placeholders)) {
    $sql = "INSERT INTO wards (lga_id, name) VALUES " . implode(', ', $placeholders);
    query($sql, $values);
}

echo "\nCompleted! Total wards inserted: $inserted\n";

// Verify
$count = fetchRow("SELECT COUNT(*) as cnt FROM wards");
echo "Total wards in database: " . $count['cnt'] . "\n";

// Show sample
$samples = fetchAll("SELECT l.name as lga_name, w.name as ward_name FROM wards w JOIN local_governments l ON w.lga_id = l.id LIMIT 20");
echo "\nSample wards:\n";
foreach ($samples as $s) {
    echo "  " . $s['lga_name'] . " - " . $s['ward_name'] . "\n";
}
