<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
    :root {
        --sidebar-bg: #0a0f1c;      /* Dashboard Deep Navy */
        --accent-cyan: #00f2ea;     /* Dashboard Neon Cyan */
        --item-hover: #151c2c;      /* Card Background */
    }

    /* Sidebar - Locked to the left side */
    .tms-sidebar {
        width: 260px;
        height: 100vh;
        background-color: var(--sidebar-bg);
        border-right: 1px solid rgba(255, 255, 255, 0.05);
        position: fixed;
        left: 0;
        top: 0;
        z-index: 1100;
        display: flex;
        flex-direction: column;
    }

    .sidebar-brand {
        padding: 30px 25px;
        font-size: 1.6rem;
        font-weight: 800;
        color: var(--accent-cyan);
        display: flex;
        align-items: center;
        gap: 12px;
        text-decoration: none;
    }

    .nav-menu {
        list-style: none;
        padding: 0 15px;
        margin: 0;
        flex-grow: 1;
    }

    .nav-link-tms {
        display: flex;
        align-items: center;
        gap: 15px;
        padding: 12px 20px;
        color: #ffffff;
        text-decoration: none;
        border-radius: 12px;
        font-weight: 500;
        margin-bottom: 5px;
        transition: 0.3s ease;
    }

    /* Active Highlight - Matches Dashboard active state */
    .nav-link-tms.active {
        background-color: var(--accent-cyan);
        color: #000000 !important;
        box-shadow: 0 4px 20px rgba(0, 242, 234, 0.3);
    }

    .nav-link-tms:hover:not(.active) {
        background-color: var(--item-hover);
        color: var(--accent-cyan);
    }

    /* Top Bar - Locked to the top */
    .tms-top-header {
        position: fixed;
        top: 0;
        left: 260px; /* Aligned with sidebar width */
        right: 0;
        height: 70px;
        background-color: var(--sidebar-bg);
        border-bottom: 1px solid rgba(255, 255, 255, 0.05);
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding: 0 40px;
        z-index: 1000;
        color:crimson
    }

    /* Main Content Area - This pushes your page content to the right */
    .content-offset {
        margin-left: 260px;
        margin-top: 70px;
        padding: 40px;
        min-height: calc(100vh - 70px);
        background-color: var(--sidebar-bg);
    }

    .admin-profile {
        display: flex;
        align-items: center;
        gap: 10px;
        color: crimson;
    }

    .admin-profile i { color: var(--accent-cyan); font-size: 1.2rem; }
</style>

<aside class="tms-sidebar">
    <a href="dashboard.jsp" class="sidebar-brand">
        <i class="fas fa-shield-alt"></i> <span>TMS</span>
    </a>
    <ul class="nav-menu">
        <li><a href="dashboard.jsp" class="nav-link-tms active"><i class="fas fa-th-large"></i> <span>Dashboard</span></a></li>
        <li><a href="displayTrainer.jsp" class="nav-link-tms"><i class="fas fa-users"></i> <span>Trainers</span></a></li>
        <li><a href="courseCatalog.jsp" class="nav-link-tms"><i class="fas fa-book"></i> <span>Courses</span></a></li>
        <li><a href="settings.jsp" class="nav-link-tms"><i class="fas fa-cog"></i> <span>Settings</span></a></li>
        <li class="mt-auto mb-4">
            <a href="logout" class="nav-link-tms text-danger"><i class="fas fa-sign-out-alt"></i> <span>Logout</span></a>
        </li>
    </ul>
</aside>

<header class="tms-top-header">
    <div class="breadcrumb-nav text-muted small" >
         <span class="text-white fw-bold">Admin Portal</span>
    </div>
    <div class="admin-profile">
        <span>Welcome, <strong>Admin</strong></span>
        <i class="fas fa-user-circle"></i>
    </div>
</header>