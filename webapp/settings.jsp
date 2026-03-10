<%@ include file="navbar.jsp" %>

<div class="content-offset">
    <div class="settings-card">
        ...<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TMS | System Settings</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        :root {
            --bg-dark: #0a0f1c;        /* Main background */
            --card-dark: #151c2c;      /* Dashboard card navy */
            --accent-cyan: #00f2ea;    /* Signature neon cyan */
            --text-main: #ffffff;      /* White text */
            --text-muted: #94a3b8;     /* Gray text */
            --border-color: rgba(255, 255, 255, 0.08);
        }

        body {
            background-color: var(--bg-dark);
            color: var(--text-main);
            font-family: 'Plus Jakarta Sans', sans-serif;
            min-height: 100vh;
            padding: 50px 20px;
        }

        .settings-container {
            max-width: 1000px;
            margin: 0 auto;
        }

        .settings-card {
            background-color: var(--card-dark);
            border-radius: 16px;
            padding: 2rem;
            border: 1px solid var(--border-color);
            margin-bottom: 2rem;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.4);
        }

        .card-header-flex {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-bottom: 2rem;
            padding-bottom: 1rem;
            border-bottom: 1px solid var(--border-color);
        }

        .icon-box {
            width: 45px;
            height: 45px;
            background: rgba(0, 242, 234, 0.1);
            color: var(--accent-cyan);
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2rem;
            border: 1px solid rgba(0, 242, 234, 0.2);
        }

        /* Form Styling matched to your screenshot */
        .form-label {
            color: var(--text-muted);
            font-size: 0.85rem;
            font-weight: 500;
            margin-bottom: 8px;
        }

        .form-control {
            background-color: rgba(255, 255, 255, 0.03) !important;
            border: 1px solid var(--border-color) !important;
            color: var(--text-main) !important;
            border-radius: 10px;
            padding: 12px;
            transition: 0.3s;
        }

        .form-control:focus {
            border-color: var(--accent-cyan) !important;
            box-shadow: 0 0 0 4px rgba(0, 242, 234, 0.1) !important;
            background-color: rgba(255, 255, 255, 0.05) !important;
        }

        /* Neon Cyan Button matched to your screenshot */
        .btn-update {
            background-color: var(--accent-cyan) !important;
            color: #000 !important;
            font-weight: 700;
            padding: 10px 25px;
            border-radius: 8px;
            border: none;
            transition: 0.3s;
            float: right;
            margin-top: 10px;
        }

        .btn-update:hover {
            box-shadow: 0 0 25px rgba(0, 242, 234, 0.5);
            transform: translateY(-2px);
        }

        /* Custom Switch */
        .form-check-input {
            background-color: #334155;
            border-color: var(--border-color);
        }

        .form-check-input:checked {
            background-color: var(--accent-cyan);
            border-color: var(--accent-cyan);
        }

        .preference-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 0;
        }
    </style>
</head>
<body>

<div class="settings-container">
    <div class="mb-5">
        <h2 class="fw-bold m-0">System Settings</h2>
        <p class="text-muted small">Manage your TMS portal configuration and security</p>
    </div>

    <div class="settings-card">
        <div class="card-header-flex">
            <div class="icon-box"><i class="fas fa-user-shield"></i></div>
            <h5 class="m-0 fw-bold">Admin Profile</h5>
        </div>
        <form action="updateProfile" method="POST">
            <div class="row g-4">
                <div class="col-md-6">
                    <label class="form-label">Admin Name</label>
                    <input type="text" class="form-control" value="Admin" name="adminName">
                </div>
                <div class="col-md-6">
                    <label class="form-label">Email Address</label>
                    <input type="email" class="form-control" value="admin@tms.college.edu" name="adminEmail">
                </div>
                <div class="col-12">
                    <button type="submit" class="btn-update">Update Profile</button>
                </div>
            </div>
        </form>
    </div>

    <div class="settings-card">
        <div class="card-header-flex">
            <div class="icon-box"><i class="fas fa-lock"></i></div>
            <h5 class="m-0 fw-bold">Security & Password</h5>
        </div>
        <form action="changePassword" method="POST">
            <div class="row g-4">
                <div class="col-md-4">
                    <label class="form-label">Current Password</label>
                    <input type="password" class="form-control" placeholder="••••••••">
                </div>
                <div class="col-md-4">
                    <label class="form-label">New Password</label>
                    <input type="password" class="form-control" placeholder="New Password">
                </div>
                <div class="col-md-4">
                    <label class="form-label">Confirm New Password</label>
                    <input type="password" class="form-control" placeholder="Confirm Password">
                </div>
                <div class="col-12">
                    <button type="submit" class="btn-update">Change Password</button>
                </div>
            </div>
        </form>
    </div>

    <div class="settings-card">
        <div class="card-header-flex">
            <div class="icon-box"><i class="fas fa-sliders-h"></i></div>
            <h5 class="m-0 fw-bold">Portal Preferences</h5>
        </div>
        <div class="row g-4">
            <div class="col-md-6">
                <div class="preference-item">
                    <div>
                        <h6 class="mb-0">Email Notifications</h6>
                        <small class="text-muted">Alerts for new trainer registrations</small>
                    </div>
                    <div class="form-check form-switch">
                        <input class="form-check-input" type="checkbox" checked>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="preference-item">
                    <div>
                        <h6 class="mb-0">System Maintenance Mode</h6>
                        <small class="text-muted">Restrict access for portal updates</small>
                    </div>
                    <div class="form-check form-switch">
                        <input class="form-check-input" type="checkbox" id="maintenanceSwitch">
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
    </div>
</div>

