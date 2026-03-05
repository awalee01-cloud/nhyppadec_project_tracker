<?php
/**
 * Dashboard Page
 * Live Project Tracking & Management System
 */

require_once __DIR__ . '/config/db.php';
require_once __DIR__ . '/config/constants.php';
require_once __DIR__ . '/includes/functions.php';

// Require login
requireLogin();

$user = getCurrentUser();
$userId = getUserId();

// Get dashboard statistics based on user role
if (getUserRole() === 'admin') {
    // Admin sees all projects
    $totalProjects = fetchRow("SELECT COUNT(*) as count FROM projects")['count'] ?? 0;
    $activeProjects = fetchRow("SELECT COUNT(*) as count FROM projects WHERE status = 'active'")['count'] ?? 0;
    $completedProjects = fetchRow("SELECT COUNT(*) as count FROM projects WHERE status = 'completed'")['count'] ?? 0;
    $totalTasks = fetchRow("SELECT COUNT(*) as count FROM tasks")['count'] ?? 0;
    $totalUsers = fetchRow("SELECT COUNT(*) as count FROM users WHERE status = 'active'")['count'] ?? 0;
} elseif (getUserRole() === 'manager') {
    // Manager sees projects they own or are members of
    $totalProjects = fetchRow("
        SELECT COUNT(DISTINCT p.id) as count 
        FROM projects p 
        LEFT JOIN project_members pm ON p.id = pm.project_id 
        WHERE p.owner_id = ? OR pm.user_id = ?
    ", [$userId, $userId])['count'] ?? 0;
    
    $activeProjects = fetchRow("
        SELECT COUNT(DISTINCT p.id) as count 
        FROM projects p 
        LEFT JOIN project_members pm ON p.id = pm.project_id 
        WHERE (p.owner_id = ? OR pm.user_id = ?) AND p.status = 'active'
    ", [$userId, $userId])['count'] ?? 0;
    
    $totalTasks = fetchRow("
        SELECT COUNT(*) as count 
        FROM tasks t
        INNER JOIN projects p ON t.project_id = p.id
        LEFT JOIN project_members pm ON p.id = pm.project_id
        WHERE p.owner_id = ? OR pm.user_id = ? OR t.assigned_to = ?
    ", [$userId, $userId, $userId])['count'] ?? 0;
    
    $totalUsers = fetchRow("SELECT COUNT(*) as count FROM users WHERE status = 'active'")['count'] ?? 0;
} else {
    // Team lead and members see only their assigned projects and tasks
    $totalProjects = fetchRow("
        SELECT COUNT(DISTINCT p.id) as count 
        FROM projects p
        INNER JOIN project_members pm ON p.id = pm.project_id
        WHERE pm.user_id = ?
    ", [$userId])['count'] ?? 0;
    
    $activeProjects = fetchRow("
        SELECT COUNT(DISTINCT p.id) as count 
        FROM projects p
        INNER JOIN project_members pm ON p.id = pm.project_id
        WHERE pm.user_id = ? AND p.status = 'active'
    ", [$userId])['count'] ?? 0;
    
    $totalTasks = fetchRow("SELECT COUNT(*) as count FROM tasks WHERE assigned_to = ?", [$userId])['count'] ?? 0;
    
    $totalUsers = 0;
}

// Get task statistics
$todoTasks = fetchRow("SELECT COUNT(*) as count FROM tasks WHERE status = 'todo' AND assigned_to = ?", [$userId])['count'] ?? 0;
$inProgressTasks = fetchRow("SELECT COUNT(*) as count FROM tasks WHERE status = 'in_progress' AND assigned_to = ?", [$userId])['count'] ?? 0;
$completedTasks = fetchRow("SELECT COUNT(*) as count FROM tasks WHERE status = 'completed' AND assigned_to = ?", [$userId])['count'] ?? 0;

// Get recent projects
$recentProjects = fetchAll("
    SELECT p.*, u.full_name as owner_name, c.name as category_name, c.color as category_color
    FROM projects p
    LEFT JOIN users u ON p.owner_id = u.id
    LEFT JOIN project_categories c ON p.category_id = c.id
    ORDER BY p.updated_at DESC
    LIMIT 5
");

// Get my tasks
$myTasks = fetchAll("
    SELECT t.*, p.name as project_name
    FROM tasks t
    INNER JOIN projects p ON t.project_id = p.id
    WHERE t.assigned_to = ?
    ORDER BY t.due_date ASC, t.priority DESC
    LIMIT 5
", [$userId]);

// Get active timers
$activeTimers = getActiveTimer($userId);

// Get notifications
$notifications = getNotifications($userId, 5);
$unreadCount = getUnreadNotificationCount($userId);

// Calculate today's time
$todayHours = fetchRow("
    SELECT COALESCE(SUM(hours), 0) as total 
    FROM time_logs 
    WHERE user_id = ? AND logged_date = CURDATE()
", [$userId])['total'] ?? 0;
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - <?php echo APP_NAME; ?></title>
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    
    <!-- Leaflet CSS -->
    <link href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css" rel="stylesheet">
    
    <style>
        :root {
            --primary-color: #0d6efd;
            --success-color: #198754;
            --warning-color: #ffc107;
            --danger-color: #dc3545;
            --info-color: #0dcaf0;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f5f6fa;
        }
        
        .sidebar {
            min-height: 100vh;
            background: linear-gradient(180deg, #1e3a5f 0%, #2c5282 100%);
        }
        
        .sidebar .nav-link {
            color: rgba(255,255,255,0.8);
            padding: 12px 20px;
            border-radius: 8px;
            margin: 4px 0;
        }
        
        .sidebar .nav-link:hover, .sidebar .nav-link.active {
            background: rgba(255,255,255,0.1);
            color: #fff;
        }
        
        .top-header {
            background: #fff;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }
        
        .stat-card {
            border-radius: 12px;
            transition: transform 0.2s;
        }
        
        .stat-card:hover {
            transform: translateY(-3px);
        }
        
        .avatar-initials {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: var(--primary-color);
            color: #fff;
            font-weight: 600;
        }
        
        .live-indicator {
            display: inline-block;
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background-color: var(--success-color);
            animation: pulse 2s infinite;
        }
        
        @keyframes pulse {
            0% { opacity: 1; }
            50% { opacity: 0.5; }
            100% { opacity: 1; }
        }
        
        .timer-card {
            background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
            color: white;
        }
        
        .progress {
            height: 6px;
        }
    </style>
</head>
<body>
    <div class="container-fluid">
        <div class="row">
            <!-- Sidebar -->
            <?php include __DIR__ . '/includes/sidebar.php'; ?>
            
            <!-- Main Content -->
            <div class="col-md-9 col-lg-10 ms-auto p-4">
                <!-- Top Header -->
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h4 class="mb-0">Dashboard</h4>
                    <div class="d-flex align-items-center">
                        <!-- Live Indicator -->
                        <span class="me-3">
                            <span class="live-indicator me-1"></span> Live
                        </span>
                        
                        <!-- Notifications -->
                        <div class="dropdown me-3">
                            <button class="btn btn-light position-relative" data-bs-toggle="dropdown">
                                <i class="bi bi-bell"></i>
                                <?php if ($unreadCount > 0): ?>
                                <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger">
                                    <?php echo $unreadCount; ?>
                                </span>
                                <?php endif; ?>
                            </button>
                            <div class="dropdown-menu dropdown-menu-end" style="width: 300px; max-height: 400px; overflow-y: auto;">
                                <div class="p-2 border-bottom">
                                    <strong>Notifications</strong>
                                </div>
                                <?php if (empty($notifications)): ?>
                                <div class="p-3 text-center text-muted">No notifications</div>
                                <?php else: ?>
                                <?php foreach ($notifications as $notif): ?>
                                <a class="dropdown-item notification-item <?php echo $notif['is_read'] == 'no' ? 'unread' : ''; ?>" 
                                   href="<?php echo $notif['link'] ?? '#'; ?>">
                                    <div class="d-flex">
                                        <div class="me-2">
                                            <i class="bi bi-<?php echo NOTIFICATION_TYPES[$notif['type']]['icon'] ?? 'bell'; ?>"></i>
                                        </div>
                                        <div>
                                            <small><?php echo htmlspecialchars($notif['title']); ?></small>
                                            <br>
                                            <small class="text-muted"><?php echo timeAgo($notif['created_at']); ?></small>
                                        </div>
                                    </div>
                                </a>
                                <?php endforeach; ?>
                                <?php endif; ?>
                            </div>
                        </div>
                        
                        <!-- User Menu -->
                        <div class="dropdown">
                            <button class="btn btn-light d-flex align-items-center" data-bs-toggle="dropdown">
                                <div class="avatar-initials me-2">
                                    <?php echo strtoupper(substr($user['full_name'], 0, 2)); ?>
                                </div>
                                <span><?php echo htmlspecialchars($user['full_name']); ?></span>
                                <i class="bi bi-chevron-down ms-2"></i>
                            </button>
                            <div class="dropdown-menu dropdown-menu-end">
                                <a class="dropdown-item" href="#"><i class="bi bi-person me-2"></i>Profile</a>
                                <a class="dropdown-item" href="#"><i class="bi bi-gear me-2"></i>Settings</a>
                                <hr class="dropdown-divider">
                                <a class="dropdown-item text-danger" href="<?php echo APP_URL; ?>/auth/logout.php">
                                    <i class="bi bi-box-arrow-right me-2"></i>Logout
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Active Timer Card -->
                <?php if (!empty($activeTimers)): ?>
                <div class="card timer-card mb-4">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h5 class="mb-1"><i class="bi bi-clock-fill me-2"></i>Active Timer</h5>
                                <?php foreach ($activeTimers as $timer): ?>
                                <p class="mb-0">
                                    <?php echo htmlspecialchars($timer['task_title']); ?> - 
                                    <?php echo htmlspecialchars($timer['project_name']); ?>
                                </p>
                                <?php endforeach; ?>
                            </div>
                            <div class="text-end">
                                <div class="timer-display" id="activeTimer">
                                    <span class="timer-value">00:00:00</span>
                                </div>
                                <button class="btn btn-light btn-sm mt-2" onclick="stopTimer()">
                                    <i class="bi bi-stop-fill"></i> Stop
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
                <?php endif; ?>
                
                <!-- Statistics Cards -->
                <div class="row mb-4">
                    <div class="col-md-3">
                        <div class="card stat-card bg-primary text-white">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <h6 class="mb-0">Total Projects</h6>
                                        <h2 class="mb-0"><?php echo $totalProjects; ?></h2>
                                    </div>
                                    <div>
                                        <i class="bi bi-folder fs-1 opacity-50"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card stat-card bg-success text-white">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <h6 class="mb-0">Active Projects</h6>
                                        <h2 class="mb-0"><?php echo $activeProjects; ?></h2>
                                    </div>
                                    <div>
                                        <i class="bi bi-play-circle fs-1 opacity-50"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card stat-card bg-warning text-dark">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <h6 class="mb-0">My Tasks</h6>
                                        <h2 class="mb-0"><?php echo $totalTasks; ?></h2>
                                    </div>
                                    <div>
                                        <i class="bi bi-list-check fs-1 opacity-50"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card stat-card bg-info text-white">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <h6 class="mb-0">Today's Hours</h6>
                                        <h2 class="mb-0"><?php echo number_format($todayHours, 1); ?></h2>
                                    </div>
                                    <div>
                                        <i class="bi bi-clock fs-1 opacity-50"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="row">
                    <!-- Recent Projects -->
                    <div class="col-md-6 mb-4">
                        <div class="card">
                            <div class="card-header d-flex justify-content-between align-items-center">
                                <h5 class="mb-0"><i class="bi bi-folder me-2"></i>Recent Projects</h5>
                                <a href="<?php echo APP_URL; ?>/modules/projects/index.php" class="btn btn-sm btn-primary">View All</a>
                            </div>
                            <div class="card-body p-0">
                                <?php if (empty($recentProjects)): ?>
                                <div class="text-center py-4 text-muted">
                                    <i class="bi bi-folder-x fs-1"></i>
                                    <p class="mb-0">No projects yet</p>
                                </div>
                                <?php else: ?>
                                <div class="list-group list-group-flush">
                                    <?php foreach ($recentProjects as $project): ?>
                                    <a href="<?php echo APP_URL; ?>/modules/projects/view.php?id=<?php echo $project['id']; ?>" 
                                       class="list-group-item list-group-item-action">
                                        <div class="d-flex justify-content-between align-items-center">
                                            <div>
                                                <h6 class="mb-1"><?php echo htmlspecialchars($project['name']); ?></h6>
                                                <small class="text-muted">
                                                    <?php if ($project['category_name']): ?>
                                                    <span class="badge" style="background-color: <?php echo $project['category_color']; ?>">
                                                        <?php echo htmlspecialchars($project['category_name']); ?>
                                                    </span>
                                                    <?php endif; ?>
                                                    <?php echo htmlspecialchars($project['owner_name']); ?>
                                                </small>
                                            </div>
                                            <div class="text-end">
                                                <span class="badge bg-<?php echo $project['status'] == 'active' ? 'success' : ($project['status'] == 'completed' ? 'info' : 'secondary'); ?>">
                                                    <?php echo ucfirst($project['status']); ?>
                                                </span>
                                                <br>
                                                <small class="text-muted"><?php echo $project['progress']; ?>%</small>
                                            </div>
                                        </div>
                                        <div class="progress mt-2" style="height: 4px;">
                                            <div class="progress-bar" style="width: <?php echo $project['progress']; ?>%"></div>
                                        </div>
                                    </a>
                                    <?php endforeach; ?>
                                </div>
                                <?php endif; ?>
                            </div>
                        </div>
                    </div>
                    
                    <!-- My Tasks -->
                    <div class="col-md-6 mb-4">
                        <div class="card">
                            <div class="card-header d-flex justify-content-between align-items-center">
                                <h5 class="mb-0"><i class="bi bi-list-check me-2"></i>My Tasks</h5>
                                <a href="<?php echo APP_URL; ?>/modules/tasks/index.php" class="btn btn-sm btn-primary">View All</a>
                            </div>
                            <div class="card-body p-0">
                                <?php if (empty($myTasks)): ?>
                                <div class="text-center py-4 text-muted">
                                    <i class="bi bi-check2-square fs-1"></i>
                                    <p class="mb-0">No assigned tasks</p>
                                </div>
                                <?php else: ?>
                                <div class="list-group list-group-flush">
                                    <?php foreach ($myTasks as $task): ?>
                                    <a href="<?php echo APP_URL; ?>/modules/tasks/view.php?id=<?php echo $task['id']; ?>" 
                                       class="list-group-item list-group-item-action">
                                        <div class="d-flex justify-content-between align-items-center">
                                            <div>
                                                <h6 class="mb-1"><?php echo htmlspecialchars($task['title']); ?></h6>
                                                <small class="text-muted"><?php echo htmlspecialchars($task['project_name']); ?></small>
                                            </div>
                                            <div class="text-end">
                                                <span class="badge bg-<?php 
                                                    echo $task['priority'] == 'urgent' ? 'danger' : 
                                                        ($task['priority'] == 'high' ? 'warning' : 
                                                        ($task['priority'] == 'medium' ? 'primary' : 'secondary')); 
                                                ?>">
                                                    <?php echo ucfirst($task['priority']); ?>
                                                </span>
                                                <br>
                                                <?php if ($task['due_date']): ?>
                                                <small class="<?php echo isTaskOverdue($task['id']) ? 'text-danger' : 'text-muted'; ?>">
                                                    <?php echo formatDate($task['due_date']); ?>
                                                </small>
                                                <?php endif; ?>
                                            </div>
                                        </div>
                                    </a>
                                    <?php endforeach; ?>
                                </div>
                                <?php endif; ?>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Quick Actions -->
                <div class="row">
                    <div class="col-12">
                        <div class="card">
                            <div class="card-header">
                                <h5 class="mb-0"><i class="bi bi-lightning me-2"></i>Quick Actions</h5>
                            </div>
                            <div class="card-body">
                                <div class="row">
                                    <div class="col-md-3 mb-2">
                                        <a href="<?php echo APP_URL; ?>/modules/projects/add.php" class="btn btn-outline-primary w-100">
                                            <i class="bi bi-plus-circle me-2"></i>New Project
                                        </a>
                                    </div>
                                    <div class="col-md-3 mb-2">
                                        <a href="<?php echo APP_URL; ?>/modules/tasks/add.php" class="btn btn-outline-success w-100">
                                            <i class="bi bi-plus-circle me-2"></i>New Task
                                        </a>
                                    </div>
                                    <div class="col-md-3 mb-2">
                                        <a href="<?php echo APP_URL; ?>/modules/map/index.php" class="btn btn-outline-info w-100">
                                            <i class="bi bi-geo-alt me-2"></i>View Map
                                        </a>
                                    </div>
                                    <div class="col-md-3 mb-2">
                                        <a href="<?php echo APP_URL; ?>/modules/reports/index.php" class="btn btn-outline-warning w-100">
                                            <i class="bi bi-graph-up me-2"></i>View Reports
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <!-- Timer Script -->
    <?php if (!empty($activeTimers) && isset($activeTimers[0])): ?>
    <script>
        let timerStartTime = new Date("<?php echo $activeTimers[0]['start_time']; ?>").getTime();
        
        function updateTimer() {
            let now = new Date().getTime();
            let distance = now - timerStartTime;
            
            let hours = Math.floor((distance % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
            let minutes = Math.floor((distance % (1000 * 60 * 60)) / (1000 * 60));
            let seconds = Math.floor((distance % (1000 * 60)) / 1000);
            
            document.querySelector('.timer-value').textContent = 
                (hours < 10 ? "0" + hours : hours) + ":" +
                (minutes < 10 ? "0" + minutes : minutes) + ":" +
                (seconds < 10 ? "0" + seconds : seconds);
        }
        
        setInterval(updateTimer, 1000);
        updateTimer();
        
        function stopTimer() {
            if (confirm('Stop this timer?')) {
                window.location.href = '<?php echo APP_URL; ?>/modules/time_tracking/stop_timer.php?id=<?php echo $activeTimers[0]['id']; ?>';
            }
        }
    </script>
    <?php endif; ?>
    
    <!-- Auto-refresh for live updates -->
    <script>
        // Refresh dashboard every 30 seconds
        setInterval(function() {
            // Could add AJAX call here for live updates
        }, 30000);
    </script>
</body>
</html>
