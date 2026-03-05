<?php
/**
 * Setup Script
 * Run this to initialize the database and create correct login credentials
 */

require_once __DIR__ . '/config/db.php';
require_once __DIR__ . '/config/constants.php';

// Generate new password hash for "admin123"
$password = password_hash('admin123', PASSWORD_DEFAULT);
?>
<!DOCTYPE html>
<html>
<head>
    <title>Setup - Project Tracker</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="container py-5">
    <div class="card">
        <div class="card-body">
            <h2>Project Tracker Setup</h2>
            
            <?php
            try {
                // First connect without database to create it
                $conn = @new mysqli(DB_HOST, DB_USER, DB_PASS);
                if ($conn->connect_error) {
                    // Try port 3307
                    $conn = @new mysqli(DB_HOST . ':3307', DB_USER, DB_PASS);
                    if ($conn->connect_error) {
                        echo "<p style='color: red;'>Connection failed: " . $conn->connect_error . "</p>";
                        exit;
                    }
                }
                
                // Create database if not exists
                $conn->query("CREATE DATABASE IF NOT EXISTS " . DB_NAME);
                $conn->select_db(DB_NAME);
                echo "<p>✓ Database created/verified!</p>";
                
                // Read and execute SQL file
                echo "<p>Importing database schema...</p>";
                $sql = file_get_contents(__DIR__ . '/database.sql');
                
                // Split by semicolon and execute each statement
                $statements = array_filter(array_map('trim', explode(';', $sql)));
                
                $imported = 0;
                $errors = 0;
                foreach ($statements as $statement) {
                    if (!empty($statement) && strpos($statement, '--') !== 0 && strpos($statement, 'USE ') !== 0) {
                        try {
                            $conn->query($statement);
                            $imported++;
                        } catch (Exception $e) {
                            $errors++;
                        }
                    }
                }
                
                echo "<p>✓ Database schema imported! ($imported statements)</p>";
                
                // Count tables
                $result = $conn->query("SHOW TABLES");
                $tableCount = $result->num_rows;
                echo "<p>✓ Tables created: $tableCount</p>";
                
                // Count data
                $result = $conn->query("SELECT COUNT(*) as cnt FROM states");
                $row = $result->fetch_assoc();
                echo "<p>✓ States in database: " . $row['cnt'] . "</p>";
                
                $result = $conn->query("SELECT COUNT(*) as cnt FROM local_governments");
                $row = $result->fetch_assoc();
                echo "<p>✓ LGAs in database: " . $row['cnt'] . "</p>";
                
                $result = $conn->query("SELECT COUNT(*) as cnt FROM wards");
                $row = $result->fetch_assoc();
                $wardCount = $row['cnt'];
                echo "<p>✓ Wards in database: " . $wardCount . "</p>";
                
                // Populate wards if empty or insufficient
                if ($wardCount < 100) {
                    echo "<p>Populating wards for all LGAs...</p>";
                    
                    // Get all LGAs
                    $lgaResult = $conn->query("SELECT id, name FROM local_governments");
                    $wardPatterns = ['Central', 'North', 'South', 'East', 'West', 'Urban', 'Rural'];
                    $totalWards = 0;
                    
                    while ($lga = $lgaResult->fetch_assoc()) {
                        $lgaId = $lga['id'];
                        $numWards = rand(10, 13); // Each LGA typically has 10-13 wards
                        
                        for ($i = 1; $i <= $numWards; $i++) {
                            if ($i <= 5) {
                                $wardName = $wardPatterns[$i - 1] . ' Ward';
                            } else {
                                $wardName = sprintf('Ward %02d', $i);
                            }
                            
                            $stmt = $conn->prepare("INSERT IGNORE INTO wards (lga_id, name) VALUES (?, ?)");
                            $stmt->bind_param("is", $lgaId, $wardName);
                            $stmt->execute();
                            $totalWards++;
                        }
                    }
                    
                    $result = $conn->query("SELECT COUNT(*) as cnt FROM wards");
                    $row = $result->fetch_assoc();
                    echo "<p>✓ Wards populated: " . $row['cnt'] . " wards for all LGAs</p>";
                }
                
                // Update admin password
                $stmt = $conn->prepare("UPDATE users SET password = ? WHERE email = 'admin@projecttracker.com'");
                $stmt->bind_param("s", $password);
                $stmt->execute();
                
                // Update other demo users
                $stmt2 = $conn->prepare("UPDATE users SET password = ? WHERE email IN ('manager@projecttracker.com', 'teamlead@projecttracker.com', 'member@projecttracker.com')");
                $stmt2->bind_param("s", $password);
                $stmt2->execute();
                
                echo "<hr>";
                echo "<h3>Setup Complete!</h3>";
                echo "<p>You can now login with:</p>";
                echo "<ul>";
                echo "<li><strong>Email:</strong> admin@projecttracker.com</li>";
                echo "<li><strong>Password:</strong> admin123</li>";
                echo "</ul>";
                echo "<a href='auth/login.php' class='btn btn-primary'>Go to Login</a>";
                
            } catch (Exception $e) {
                echo "<p style='color: red;'>Error: " . $e->getMessage() . "</p>";
            }
            ?>
        </div>
    </div>
</body>
</html>
