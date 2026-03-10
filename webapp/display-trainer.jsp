<%@page import="hibernate_servlet_trainer_student_project.entity.Trainer"%>
<%@page import="java.util.List"%>
<%@page import="hibernate_servlet_trainer_student_project.dao.TrainerDao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TMS | Trainer Directory</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        :root {
            --bg-body: #0a0f1c;        /* Deepest Navy */
            --bg-card: #151c2c;        /* Card Background */
            --accent-cyan: #00f2ea;    /* Neon Cyan */
            --text-main: #ffffff;      /* Pure White */
            --text-secondary: #cbd5e1; /* Brighter Slate for visibility */
            --text-muted: #94a3b8;     /* Muted Gray-Blue */
            --border-color: rgba(255, 255, 255, 0.08);
        }

        body {
            background-color: var(--bg-body);
            color: var(--text-main);
            font-family: 'Plus Jakarta Sans', sans-serif;
            min-height: 100vh;
            padding: 50px 20px;
        }

        .directory-wrapper {
            background-color: var(--bg-card);
            border-radius: 20px;
            padding: 2.5rem;
            max-width: 1200px;
            margin: 0 auto;
            border: 1px solid var(--border-color);
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
        }

        /* Header Section */
        .header-flex {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
        }

        .main-title {
            font-weight: 700;
            font-size: 1.8rem;
            margin: 0;
            display: flex;
            align-items: center;
            gap: 12px;
            color: var(--text-main);
        }

        .session-pill {
            background: rgba(255, 255, 255, 0.1);
            color: var(--text-muted);
            padding: 4px 12px;
            border-radius: 50px;
            font-size: 0.75rem;
            font-weight: 500;
        }

        .btn-add-trainer {
            background-color: var(--accent-cyan);
            color: #000 !important;
            padding: 10px 22px;
            border-radius: 10px;
            font-weight: 700;
            text-decoration: none;
            transition: all 0.3s ease;
            box-shadow: 0 0 20px rgba(0, 242, 234, 0.2);
            border: none;
        }

        .btn-add-trainer:hover {
            transform: translateY(-2px);
            box-shadow: 0 0 30px rgba(0, 242, 234, 0.4);
            filter: brightness(1.1);
        }

        /* Dark Table Styling */
        .table {
            color: var(--text-main);
            margin: 0;
        }

        .table thead th {
            background: transparent;
            color: var(--text-muted);
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.75rem;
            letter-spacing: 1px;
            border-bottom: 1px solid var(--border-color);
            padding: 15px;
        }

        /* Visibility Fixes */
        .table tbody td {
            background: transparent;
            padding: 18px 15px;
            border-bottom: 1px solid var(--border-color);
            vertical-align: middle;
            color: var(--text-secondary); /* Ensures Email & Exp are visible */
        }

        .table tbody tr:hover {
            background-color: rgba(255, 255, 255, 0.02);
        }

        .emp-id-label {
            color: var(--accent-cyan);
            font-weight: 700;
            font-family: 'Courier New', monospace;
        }

        .trainer-name {
            font-weight: 600;
            color: var(--text-main); /* Full Name stays Pure White */
        }

        .role-tag {
            background: rgba(0, 242, 234, 0.1);
            color: var(--accent-cyan);
            border: 1px solid rgba(0, 242, 234, 0.3);
            padding: 4px 10px;
            border-radius: 6px;
            font-size: 0.7rem;
            font-weight: 800;
        }

        /* Action Buttons */
        .action-btn {
            width: 38px;
            height: 38px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border-radius: 8px;
            transition: 0.2s;
            text-decoration: none;
        }

        .btn-edit-outline {
            color: var(--text-muted);
            border: 1px solid var(--border-color);
        }

        .btn-edit-outline:hover {
            color: var(--text-main);
            background: rgba(255, 255, 255, 0.05);
        }

        .btn-delete-red {
            color: #ff4d4d;
            border: 1px solid rgba(255, 77, 77, 0.2);
            margin-left: 8px;
            background: rgba(255, 77, 77, 0.05);
        }

        .btn-delete-red:hover {
            background: #ff4d4d;
            color: white;
        }
    </style>
</head>
<body>

<div class="directory-wrapper">
    <div class="header-flex">
        <h2 class="main-title">
            Trainer Records 
            <span class="session-pill">2026-27</span>
        </h2>
        
        <a href="addTrainer.jsp" class="btn-add-trainer">
            <i class="fas fa-user-plus me-2"></i> Add New Trainer
        </a>
    </div>

    <%
        // Fetching data from DAO
        TrainerDao dao = new TrainerDao();
        List<Trainer> trainers = dao.getAllTrainers();
    %>

    <div class="table-responsive">
        <table class="table">
            <thead>
                <tr>
                    <th>Emp ID</th>
                    <th>Full Name</th>
                    <th>Email Address</th>
                    <th>Exp.</th>
                    <th>Role</th>
                    <th class="text-center">Actions</th>
                </tr>
            </thead>
            <tbody>
                <% if(trainers != null && !trainers.isEmpty()) { 
                    for(Trainer t : trainers) { %>
                <tr>
                    <td><span class="emp-id-label">#TRN-<%= t.getId() %></span></td>
                    <td><span class="trainer-name"><%= t.getName().toUpperCase() %></span></td>
                    
                    <td style="color: var(--text-secondary);"><%= t.getEmail() %></td>
                    <td style="color: var(--text-secondary);"><%= t.getExperience() %> Yrs</td>
                    
                    <td><span class="role-tag">TRAINER</span></td>
                    
                    <td class="text-center">
                        <a href="trainer-update?id=<%=t.getId()%>" class="action-btn btn-edit-outline" title="Edit">
                            <i class="fas fa-pen-nib"></i>
                        </a>
                        <a href="delete-trainer?id=<%=t.getId()%>" class="action-btn btn-delete-red" 
                           onclick="return confirm('Permanently delete record for <%= t.getName() %>?')" title="Delete">
                            <i class="fas fa-trash-alt"></i>
                        </a>
                    </td>
                </tr>
                <% } } else { %>
                <tr>
                    <td colspan="6" class="text-center py-5 text-muted">
                        <i class="fas fa-user-slash fa-3x mb-3 opacity-25"></i>
                        <p>No trainers found. Click 'Add New Trainer' to start.</p>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>