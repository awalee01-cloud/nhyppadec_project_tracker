<?php
/**
 * Debug Login Script
 * Check database connection and user status
 */

error_reporting(E_ALL);
ini_set('display_errors', 1);

require_once __DIR__ . '/config/db.php';
require_once __DIR__ . '/config/constants.php';

echo "<h2>Debug: Database & Login Check</h2>";

// Check database connection
echo "<h4>1. Database Connection</h4>";
try {
    $conn = db();
    echo "<p style='color: green;'>✓ Database connected successfully</p>";
    echo "<p>Database: " . DB_NAME . "</p>";
} catch (Exception $e) {
    echo "<p style='color: red;'>✗ Database connection failed: " . $e->getMessage() . "</p>";
    exit;
}

// Check if users table exists
echo "<h4>2. Users Table</h4>";
$result = $conn->query("SHOW TABLES LIKE 'users'");
if ($result->num_rows > 0) {
    echo "<p style='color: green;'>✓ Users table exists</p>";
} else {
    echo "<p style='color: red;'>✗ Users table doesn't exist</p>";
    echo "<p>Please run setup.php first to create the database</p>";
    exit;
}

// Check if admin user exists
echo "<h4>3. Admin User</h4>";
$stmt = $conn->prepare("SELECT id, email, username, password, status FROM users WHERE email = ?");
$email = 'admin@projecttracker.com';
$stmt->bind_param("s", $email);
$stmt->execute();
$result = $stmt->get_result();

if ($result->num_rows > 0) {
    $user = $result->fetch_assoc();
    echo "<p style='color: green;'>✓ Admin user found</p>";
    echo "<ul>";
    echo "<li>ID: " . $user['id'] . "</li>";
    echo "<li>Email: " . $user['email'] . "</li>";
    echo "<li>Username: " . $user['username'] . "</li>";
    echo "<li>Status: " . $user['status'] . "</li>";
    echo "<li>Password Hash: " . substr($user['password'], 0, 30) . "...</li>";
    echo "</ul>";
    
    // Test password
    $testPassword = 'admin123';
    if (password_verify($testPassword, $user['password'])) {
        echo "<p style='color: green;'>✓ Password 'admin123' is CORRECT</p>";
    } else {
        echo "<p style='color: red;'>✗ Password 'admin123' does NOT match!</p>";
        
        // Generate correct hash
        $newHash = password_hash($testPassword, PASSWORD_DEFAULT);
        echo "<p>Updating password...</p>";
        
        $update = $conn->prepare("UPDATE users SET password = ? WHERE email = ?");
        $update->bind_param("ss", $newHash, $email);
        if ($update->execute()) {
            echo "<p style='color: green;'>✓ Password updated! Try logging in again.</p>";
        } else {
            echo "<p style='color: red;'>✗ Failed to update password</p>";
        }
    }
} else {
    echo "<p style='color: red;'>✗ Admin user not found</p>";
}

// Show all users
echo "<h4>4. All Users</h4>";
$allUsers = $conn->query("SELECT id, email, username, status FROM users");
if ($allUsers->num_rows > 0) {
    echo "<table class='table table-bordered'>";
    echo "<tr><th>ID</th><th>Email</th><th>Username</th><th>Status</th></tr>";
    while ($row = $allUsers->fetch_assoc()) {
        echo "<tr>";
        echo "<td>" . $row['id'] . "</td>";
        echo "<td>" . $row['email'] . "</td>";
        echo "<td>" . $row['username'] . "</td>";
        echo "<td>" . $row['status'] . "</td>";
        echo "</tr>";
    }
    echo "</table>";
} else {
    echo "<p>No users found</p>";
}

echo "<hr>";
echo "<a href='auth/login.php' class='btn btn-primary'>Go to Login</a>";
?>
<!DOCTYPE html>
<html>
<head>
    <title>Debug - Project Tracker</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="container py-4">
    <?php // Content above ?>
</body>
</html>
