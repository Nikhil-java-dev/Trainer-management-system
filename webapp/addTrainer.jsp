<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>TMS | Trainer Registration</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="css/addTrainer.css">
</head>
<body>

    <div class="top-nav">
        <a href="display-trainer.jsp" class="btn-back">
            <strong><i class="fas fa-arrow-left me-2"></i> Dashboard</strong>
        </a>
    </div>

    <div class="registration-card">
        <div class="form-header">
            <div class="icon-circle">
                <i class="fas fa-user-plus"></i>
            </div>
            <h2 class="form-heading">New Trainer</h2>
            <p class="form-subtext">Add a professional to the TMS directory</p>
        </div>

        <form action="saveTrainer" method="post" id="regForm">
            <div class="form-floating mb-3">
                <input type="text" class="form-control" id="name" name="name" placeholder="Full Name" required>
                <label for="name"><i class="fas fa-user me-2"></i>Full Name</label>
            </div>

            <div class="form-floating mb-3">
                <input type="email" class="form-control" id="email" name="email" placeholder="Email" required>
                <label for="email"><i class="fas fa-envelope me-2"></i>College Email</label>
            </div>

            <div class="row">
                <div class="col-sm-5">
                    <div class="form-floating mb-3">
                        <input type="number" class="form-control" id="experience" name="experience" placeholder="Exp">
                        <label for="experience"><i class="fas fa-briefcase me-2"></i>Exp. (Yrs)</label>
                    </div>
                </div>
                <div class="col-sm-7">
                    <div class="form-floating mb-3">
                        <input type="text" class="form-control" id="username" name="username" placeholder="Username" required>
                        <label for="username"><i class="fas fa-at me-2"></i>Username</label>
                    </div>
                </div>
            </div>

            <div class="form-floating mb-4">
                <input type="password" class="form-control" id="password" name="password" placeholder="Password" required>
                <label for="password"><i class="fas fa-lock me-2"></i>Secure Password</label>
            </div>

            <div class="d-grid">
                <button type="submit" class="submit-btn">
                    Confirm Registration <i class="fas fa-check-circle ms-2"></i>
                </button>
            </div>
        </form>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>