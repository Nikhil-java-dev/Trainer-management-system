<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>TMS | Trainer Feedback</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --bg-dark: #0a0f1c;        /* Deepest Navy */
            --card-dark: #151c2c;      /* Card Background */
            --accent-cyan: #00f2ea;    /* Button Cyan */
            --star-yellow: #ffc107;    /* Classic Yellow Star */
            --text-white: #ffffff;
            --text-muted: #94a3b8;
            --border-color: rgba(255, 255, 255, 0.08);
        }

        body {
            background-color: var(--bg-dark);
            font-family: 'Plus Jakarta Sans', sans-serif;
            color: var(--text-white);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 20px;
        }

        .feedback-card {
            background-color: var(--card-dark);
            border: 1px solid var(--border-color);
            border-radius: 20px;
            padding: 3rem;
            width: 100%;
            max-width: 600px;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
        }

        /* FIX: Dropdown Visibility */
        .form-select {
            background-color: rgba(255, 255, 255, 0.03) !important;
            border: 1px solid var(--border-color) !important;
            color: var(--text-white) !important;
            background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3e%3cpath fill='none' stroke='%2300f2ea' stroke-linecap='round' stroke-linejoin='round' stroke-width='2' d='m2 5 6 6 6-6'/%3e%3c/svg%3e") !important;
        }

        /* FIX: Dropdown options text color */
        .form-select option {
            background-color: var(--card-dark);
            color: var(--text-white);
        }

        .form-control {
            background-color: rgba(255, 255, 255, 0.03) !important;
            border: 1px solid var(--border-color) !important;
            color: var(--text-white) !important;
        }

        .form-control:focus, .form-select:focus {
            border-color: var(--accent-cyan) !important;
            box-shadow: 0 0 0 4px rgba(0, 242, 234, 0.1) !important;
        }

        /* UPDATED: Yellow Star Rating */
        .star-rating {
            display: flex;
            flex-direction: row-reverse;
            justify-content: flex-end;
            gap: 10px;
        }

        .star-rating input { display: none; }

        .star-rating label {
            font-size: 1.8rem;
            color: #334155;
            cursor: pointer;
            transition: 0.2s;
        }

        .star-rating input:checked ~ label,
        .star-rating label:hover, 
        .star-rating label:hover ~ label { 
            color: var(--star-yellow) !important; 
        }

        /* UPDATED: Button Styling */
        .submit-btn {
            background-color: var(--accent-cyan);
            color: #000;
            border: none;
            border-radius: 12px;
            padding: 16px;
            font-weight: 700;
            font-size: 1.1rem;
            transition: 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            box-shadow: 0 8px 20px rgba(0, 242, 234, 0.2);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .submit-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 30px rgba(0, 242, 234, 0.4);
            filter: brightness(1.1);
        }

        .submit-btn:active {
            transform: translateY(0);
        }

        label.form-label {
            color: var(--accent-cyan);
            font-weight: 600;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>

    <div class="feedback-card">
        <div class="text-center mb-5">
            <div class="d-inline-block p-3 rounded-4 mb-3" style="background: rgba(0, 242, 234, 0.1); border: 1px solid rgba(0, 242, 234, 0.2);">
                <i class="fas fa-comment-dots" style="color: var(--accent-cyan); font-size: 2rem;"></i>
            </div>
            <h2 class="fw-bold m-0">Trainer Feedback</h2>
            <p class="text-muted mt-2">Share your learning experience with us</p>
        </div>

        <form action="saveFeedback" method="post">
            <div class="mb-4">
                <label class="form-label">Select Trainer</label>
                <select class="form-select form-select-lg" name="trainerId" required>
                    <option value="" selected disabled>Choose a trainer...</option>
                    <option value="1">NIKHIL</option>
                    <option value="2">Dinga</option>
                    <option value="3">Ikka</option>
                </select>
            </div>

            <div class="mb-4 text-center">
                <label class="form-label d-block text-start">Overall Rating</label>
                <div class="star-rating">
                    <input type="radio" id="star5" name="rating" value="5" /><label for="star5" class="fas fa-star"></label>
                    <input type="radio" id="star4" name="rating" value="4" /><label for="star4" class="fas fa-star"></label>
                    <input type="radio" id="star3" name="rating" value="3" /><label for="star3" class="fas fa-star"></label>
                    <input type="radio" id="star2" name="rating" value="2" /><label for="star2" class="fas fa-star"></label>
                    <input type="radio" id="star1" name="rating" value="1" /><label for="star1" class="fas fa-star"></label>
                </div>
            </div>

            <div class="mb-5">
                <label class="form-label">Detailed Feedback</label>
                <textarea class="form-control" name="comments" rows="4" placeholder="How was the training session?"></textarea>
            </div>

            <div class="d-grid">
                <button type="submit" class="submit-btn">
                    Submit Feedback <i class="fas fa-paper-plane"></i>
                </button>
            </div>
        </form>
    </div>

</body>
</html>