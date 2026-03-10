<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Trainer Profile | College Portal</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <style>
        :root {
            --primary-navy: #1a2a6c;
            --accent-gold: #b39359;
            --soft-bg: #f8f9fc;
        }

        body {
            background-color: var(--soft-bg);
            font-family: 'Segoe UI', sans-serif;
            padding: 50px 0;
        }

        .edit-card {
            background: white;
            border: none;
            border-radius: 12px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
            overflow: hidden;
            max-width: 600px;
            margin: auto;
        }

        .card-header-custom {
            background: var(--primary-navy);
            color: white;
            padding: 25px;
            text-align: center;
        }

        .card-header-custom h3 {
            margin: 0;
            font-weight: 600;
            letter-spacing: 1px;
            font-size: 1.5rem;
        }

        .form-container {
            padding: 40px;
        }

        .form-label {
            font-weight: 600;
            color: #4a5568;
            font-size: 0.9rem;
            margin-bottom: 8px;
        }

        .form-control {
            border: 1px solid #e2e8f0;
            padding: 12px;
            border-radius: 8px;
            transition: all 0.3s;
        }

        .form-control:focus {
            border-color: var(--primary-navy);
            box-shadow: 0 0 0 3px rgba(26, 42, 108, 0.1);
        }

        .btn-update {
            background-color: var(--primary-navy);
            color: white;
            padding: 12px;
            border-radius: 8px;
            font-weight: 600;
            width: 100%;
            border: none;
            margin-top: 20px;
            transition: 0.3s;
        }

        .btn-update:hover {
            background-color: #0d1a4a;
            transform: translateY(-2px);
        }

        .btn-back {
            display: block;
            text-align: center;
            margin-top: 15px;
            color: #718096;
            text-decoration: none;
            font-size: 0.9rem;
        }

        .btn-back:hover {
            color: var(--primary-navy);
        }
    </style>
</head>
<body>

<%
    // Fetching the trainer object set by the Servlet
    Trainer<title>Edit Trainer Profile | College Portal</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <style>
        :root {
            --primary-navy: #1a2a6c;
            --accent-gold: #b39359;
            --soft-bg: #f8f9fc;
        }

        body {
            background-color: var(--soft-bg);
            font-family: 'Segoe UI', sans-serif;
            padding: 50px 0;
        }

        .edit-card {
            background: white;
            border: none;
            border-radius: 12px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
            overflow: hidden;
            max-width: 600px;
            margin: auto;
        }

        .card-header-custom {
            background: var(--primary-navy);
            color: white;
            padding: 25px;
            text-align: center;
        }

        .card-header-custom h3 {
            margin: 0;
            font-weight: 600;
            letter-spacing: 1px;
            font-size: 1.5rem;
        }

        .form-container {
            padding: 40px;
        }

        .form-label {
            font-weight: 600;
            color: #4a5568;
            font-size: 0.9rem;
            margin-bottom: 8px;
        }

        .form-control {
            border: 1px solid #e2e8f0;
            padding: 12px;
            border-radius: 8px;
            transition: all 0.3s;
        }

        .form-control:focus {
            border-color: var(--primary-navy);
            box-shadow: 0 0 0 3px rgba(26, 42, 108, 0.1);
        }

        .btn-update {
            background-color: var(--primary-navy);
            color: white;
            padding: 12px;
            border-radius: 8px;
            font-weight: 600;
            width: 100%;
            border: none;
            margin-top: 20px;
            transition: 0.3s;
        }

        .btn-update:hover {
            background-color: #0d1a4a;
            transform: translateY(-2px);
        }

        .btn-back {
            display: block;
            text-align: center;
            margin-top: 15px;
            color: #718096;
            text-decoration: none;
            font-size: 0.9rem;
        }

        .btn-back:hover {
            color: var(--primary-navy);
        }
    </style>
</head>
<body>

<%
    // Fetching the trainer object set by the Servlet
    Trainer trainer = (Trainer) request.getAttribute("trainer");
    if (trainer != null) {
%>

<div class="container">
    <div class="edit-card">
        <div class="card-header-custom">
            <h3>EDIT TRAINER PROFILE</h3>
            <p class="mb-0 opacity-75 small">Update official records for ID: TRN-<%= trainer.getId() %></p>
        </div>

        <div class="form-container">
            <form action="updateTrainer" method="post">
                <input type="hidden" name="id" value="<%= trainer.getId() %>">

                <div class="mb-3">
                    <label class="form-label">Full Name</label>
                    <input type="text" name="name" class="form-control" value="<%= trainer.getName() %>" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Email Address</label>
                    <input type="email" name="email" class="form-control" value="<%= trainer.getEmail() %>" required>
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Experience (Years)</label>
                        <input type="number" name="experience" class="form-control" value="<%= trainer.getExperience() %>" required>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Username</label>
                        <input type="text" class="form-control" value="<%= trainer.getUser() != null ? trainer.getUser().getUsername() : "" %>" disabled>
                        <small class="text-muted">Contact IT to change username</small>
                    </div>
                </div>

                <button type="submit" class="btn-update">Save Changes</button>
                <a href="allTrainers.jsp" class="btn-back">← Return to Directory</a>
            </form>
        </div>
    </div>
</div>

<% 
    } else { 
%>
    <div class="container text-center">
        <div class="alert alert-danger">Error: Trainer record not found.</div>
        <a href="allTrainers.jsp" class="btn btn-primary">Back to List</a>
    </div>
<% 
    } 
%>

</body>
</html> trainer = (Trainer) request.getAttribute("trainer");
    if (trainer != null) {
%>

<div class="container">
    <div class="edit-card">
        <div class="card-header-custom">
            <h3>EDIT TRAINER PROFILE</h3>
            <p class="mb-0 opacity-75 small">Update official records for ID: TRN-<%= trainer.getId() %></p>
        </div>

        <div class="form-container">
            <form action="updateTrainer" method="post">
                <input type="hidden" name="id" value="<%= trainer.getId() %>">

                <div class="mb-3">
                    <label class="form-label">Full Name</label>
                    <input type="text" name="name" class="form-control" value="<%= trainer.getName() %>" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Email Address</label>
                    <input type="email" name="email" class="form-control" value="<%= trainer.getEmail() %>" required>
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Experience (Years)</label>
                        <input type="number" name="experience" class="form-control" value="<%= trainer.getExperience() %>" required>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Username</label>
                        <input type="text" class="form-control" value="<%= trainer.getUser() != null ? trainer.getUser().getUsername() : "" %>" disabled>
                        <small class="text-muted">Contact IT to change username</small>
                    </div>
                </div>

                <button type="submit" class="btn-update">Save Changes</button>
                <a href="allTrainers.jsp" class="btn-back">← Return to Directory</a>
            </form>
        </div>
    </div>
</div>

<% 
    } else { 
%>
    <div class="container text-center">
        <div class="alert alert-danger">Error: Trainer record not found.</div>
        <a href="allTrainers.jsp" class="btn btn-primary">Back to List</a>
    </div>
<% 
    } 
%>

</body>
</html>