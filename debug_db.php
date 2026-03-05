<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);

require_once 'config/db.php';

echo "<h2>Database Debug</h2>";
echo "<p>DB_NAME: " . DB_NAME . "</p>";
echo "<p>DB_HOST: " . DB_HOST . "</p>";

$conn = db();
echo "<p>Connection info: " . $conn->host_info . "</p>";

// Get current database
$result = $conn->query("SELECT DATABASE() as current_db");
$row = $result->fetch_assoc();
echo "<p>Current database: " . $row['current_db'] . "</p>";

// Get projects table columns
echo "<h3>Projects table columns:</h3>";
$result = $conn->query("SHOW COLUMNS FROM projects");
echo "<ul>";
while ($row = $result->fetch_assoc()) {
    echo "<li>" . $row['Field'] . " - " . $row['Type'] . "</li>";
}
echo "</ul>";

// Test the query
echo "<h3>Testing financial query:</h3>";
$sql = "SELECT SUM(COALESCE(original_budget, 0)) as total_budget FROM projects WHERE id > 0";
$result = $conn->query($sql);
if ($result) {
    $row = $result->fetch_assoc();
    echo "<p>Result: " . print_r($row, true) . "</p>";
} else {
    echo "<p>Error: " . $conn->error . "</p>";
}
