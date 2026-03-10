<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Trainer Management System</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<!-- Bootstrap 5 -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

<style>

body {
    margin: 0;
    background: linear-gradient(to right, #0f172a, #0b1e3d);
    font-family: 'Segoe UI', sans-serif;
    color: white;
}

/* Layout */
.wrapper {
    display: flex;
    min-height: 100vh;
}

/* Sidebar */
.sidebar {
    width: 240px;
    background: #0b1120;
    padding-top: 20px;
}

.sidebar h4 {
    text-align: center;
    color: #14f1d9;
    margin-bottom: 30px;
}

.sidebar a {
    display: block;
    padding: 12px 20px;
    color: #cbd5e1;
    text-decoration: none;
    transition: 0.3s;
}

.sidebar a:hover,
.sidebar a.active {
    background: #14f1d9;
    color: black;
    border-radius: 6px;
    margin: 5px 10px;
}

/* Main Content */
.main-content {
    flex-grow: 1;
    padding: 0;
}

/* Navbar */
.navbar-custom {
    background: #111827;
    padding: 15px 25px;
    border-bottom: 1px solid #1f2937;
}

/* Cards */
.dashboard-card {
    background: #1e293b;
    border-radius: 12px;
    padding: 25px;
    text-align: center;
    transition: 0.3s;
}

.dashboard-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 0 20px rgba(20, 241, 217, 0.4);
}

.dashboard-icon {
    font-size: 32px;
    color: #14f1d9;
}

/* Recent Activity */
.activity-box {
    background: #1e293b;
    border-radius: 12px;
    padding: 25px;
    box-shadow: 0 0 20px rgba(20, 241, 217, 0.2);
}

</style>
</head>

<body>

<div class="wrapper">

    <!-- Sidebar -->
    <div class="sidebar">
        <h4><i class="fas fa-user-tie"></i> TMS</h4>

        <a href="#" class="active"><i class="fas fa-home me-2"></i> Dashboard</a>
        <a href="display-trainer.jsp"><i class="fas fa-user-tie me-2"></i> Trainers</a>
        <a href="#"><i class="fas fa-users me-2"></i> Students</a>
        <a href="course.jsp"><i class="fas fa-book me-2"></i> Courses</a>
        <a href="#"><i class="fas fa-calendar me-2"></i> Schedule</a>
        <a href="feedback.jsp"><i class="fas fa-chart-bar me-2"></i> Reports</a>
        <a href="settings.jsp"><i class="fas fa-cog me-2"></i> Settings</a>
        <a href="logout"><i class="fas fa-sign-out-alt me-2"></i> Logout</a>
    </div>

    <!-- Main Content -->
    <div class="main-content">

        <!-- Navbar -->
        <div class="navbar-custom d-flex justify-content-between align-items-center">
            <h4 class="m-0">Trainer Management System</h4>
            <div>
                Welcome, 
                <b>
                <%= session.getAttribute("username") != null ? session.getAttribute("username") : "Admin" %>
                </b>
                <i class="fas fa-user-circle ms-2"></i>
            </div>
        </div>

        <!-- Dashboard Content -->
        <div class="container-fluid p-4">

            <!-- Cards -->
            <div class="row g-4">

                <div class="col-md-3">
                    <div class="dashboard-card">
                        <i class="fas fa-user-tie dashboard-icon"></i>
                        <h3 class="mt-3">25</h3>
                        <p>Total Trainers</p>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="dashboard-card">
                        <i class="fas fa-users dashboard-icon"></i>
                        <h3 class="mt-3">120</h3>
                        <p>Total Students</p>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="dashboard-card">
                        <i class="fas fa-book dashboard-icon"></i>
                        <h3 class="mt-3">15</h3>
                        <p>Active Courses</p>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="dashboard-card">
                        <i class="fas fa-calendar dashboard-icon"></i>
                        <h3 class="mt-3">8</h3>
                        <p>Upcoming Sessions</p>
                    </div>
                </div>

            </div>

            <!-- Recent Activities -->
            <div class="activity-box mt-5">
                <h5 class="mb-3">Recent Activities</h5>
                <ul>
                    <li>New trainer added</li>
                    <li>Java course scheduled</li>
                    <li>Student enrolled</li>
                    <li>Monthly report generated</li>
                </ul>
            </div>

        </div>

    </div>

</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<script>
// Sidebar active link highlight
document.querySelectorAll('.sidebar a').forEach(link => {
    link.addEventListener('click', function() {
        document.querySelectorAll('.sidebar a').forEach(l => l.classList.remove('active'));
        this.classList.add('active');
    });
});
</script>

</body>
</html>