<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TMS | Course Catalog</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        :root {
            --bg-dark: #0a0f1c;        /* Deepest Navy */
            --card-dark: #151c2c;      /* Dashboard Card Navy */
            --accent-cyan: #00f2ea;    /* Signature Neon Cyan */
            --text-main: #ffffff;      /* Pure White for Headings */
            --text-data: #e2e8f0;      /* Visible Off-white for Table Data */
            --text-muted: #94a3b8;     /* Visible Muted Gray for Details */
            --border-color: rgba(255, 255, 255, 0.08);
        }

        body {
            background-color: var(--bg-dark);
            color: var(--text-main);
            font-family: 'Plus Jakarta Sans', sans-serif;
            min-height: 100vh;
            padding: 50px 20px;
        }

        .catalog-container {
            background-color: var(--card-dark);
            border-radius: 20px;
            padding: 2.5rem;
            max-width: 1200px;
            margin: 0 auto;
            border: 1px solid var(--border-color);
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
        }

        /* Fixed Header Badge */
        .header-flex {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2.5rem;
            padding-bottom: 1.5rem;
            border-bottom: 1px solid var(--border-color);
        }

        .main-title {
            font-weight: 700;
            font-size: 1.8rem;
            margin: 0;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .session-badge {
            background: rgba(255, 255, 255, 0.05);
            color: var(--text-muted);
            padding: 6px 14px;
            border-radius: 50px;
            font-size: 0.75rem;
            font-weight: 500;
            border: 1px solid var(--border-color);
        }

        .btn-add-course {
            background-color: var(--accent-cyan);
            color: #000 !important;
            padding: 12px 24px;
            border-radius: 12px;
            font-weight: 700;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            transition: all 0.3s ease;
            box-shadow: 0 0 20px rgba(0, 242, 234, 0.2);
            border: none;
        }

        .btn-add-course:hover {
            transform: translateY(-2px);
            box-shadow: 0 0 35px rgba(0, 242, 234, 0.4);
            filter: brightness(1.1);
        }

        /* High Visibility Table */
        .table {
            color: var(--text-data);
            margin: 0;
            border-collapse: separate;
            border-spacing: 0;
        }

        .table thead th {
            background: rgba(255, 255, 255, 0.02);
            color: var(--text-muted);
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.75rem;
            letter-spacing: 1.5px;
            border: none;
            padding: 15px;
        }

        .table tbody td {
            background: transparent;
            padding: 20px 15px;
            border-bottom: 1px solid var(--border-color);
            vertical-align: middle;
            color: var(--text-data) !important; /* Forces visibility */
        }

        .table tbody tr:hover td {
            background-color: rgba(255, 255, 255, 0.02);
        }

        /* Specific Field Highlighting */
        .course-id {
            color: var(--accent-cyan) !important;
            font-weight: 700;
            font-family: 'Courier New', monospace;
        }

        .course-name {
            font-weight: 600;
            color: var(--text-main);
        }

        .status-pill {
            background: rgba(0, 242, 234, 0.1);
            color: var(--accent-cyan);
            padding: 5px 12px;
            border-radius: 6px;
            font-size: 0.7rem;
            font-weight: 800;
            border: 1px solid rgba(0, 242, 234, 0.3);
        }

        /* Action Buttons */
        .action-link {
            width: 38px;
            height: 38px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border-radius: 8px;
            transition: 0.2s;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid var(--border-color);
            color: var(--text-muted);
            text-decoration: none;
        }

        .btn-edit:hover { color: var(--text-main); background: rgba(255, 255, 255, 0.1); }
        .btn-delete:hover { background: #ff4d4d; color: white; border-color: #ff4d4d; }
    </style>
</head>
<body>

<div class="catalog-container">
    <div class="header-flex">
        <h2 class="main-title">
            Course Catalog
            <span class="session-badge">Session 2026-27</span>
        </h2>
        <a href="addCourse.jsp" class="btn-add-course">
            <i class="fas fa-plus-circle me-2"></i> Add Course
        </a>
    </div>

    <div class="table-responsive">
        <table class="table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Course Name</th>
                    <th>Duration</th>
                    <th>Lead Trainer</th>
                    <th>Status</th>
                    <th class="text-center">Actions</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td><span class="course-id">#CRS-101</span></td>
                    <td><span class="course-name">Java Full Stack</span></td>
                    <td><span style="color: var(--text-muted);">6 Months</span></td>
                    <td>NIKHIL</td>
                    <td><span class="status-pill">ACTIVE</span></td>
                    <td class="text-center">
                        <a href="#" class="action-link btn-edit"><i class="fas fa-edit"></i></a>
                        <a href="#" class="action-link btn-delete" onclick="return confirm('Delete this course?')"><i class="fas fa-trash-alt"></i></a>
                    </td>
                </tr>
                <tr>
                    <td><span class="course-id">#CRS-102</span></td>
                    <td><span class="course-name">Python Data Science</span></td>
                    <td><span style="color: var(--text-muted);">4 Months</span></td>
                    <td>Dinga</td>
                    <td><span class="status-pill">ACTIVE</span></td>
                    <td class="text-center">
                        <a href="#" class="action-link btn-edit"><i class="fas fa-edit"></i></a>
                        <a href="#" class="action-link btn-delete" onclick="return confirm('Delete this course?')"><i class="fas fa-trash-alt"></i></a>
                    </td>
                </tr>
                <tr>
                    <td><span class="course-id">#CRS-103</span></td>
                    <td><span class="course-name">Web Development</span></td>
                    <td><span style="color: var(--text-muted);">3 Months</span></td>
                    <td>Ikka</td>
                    <td><span class="status-pill">ACTIVE</span></td>
                    <td class="text-center">
                        <a href="#" class="action-link btn-edit"><i class="fas fa-edit"></i></a>
                        <a href="#" class="action-link btn-delete" onclick="return confirm('Delete this course?')"><i class="fas fa-trash-alt"></i></a>
                    </td>
                </tr>
            </tbody>
        </table>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>