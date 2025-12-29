<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Smart Attendance System</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            min-height: 100vh;
            background: linear-gradient(135deg, #667eea, #764ba2);
            display: flex;
            align-items: center;
            justify-content: center;
            color: #fff;
        }

        .glass-card {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(15px);
            border-radius: 20px;
            padding: 50px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.2);
            max-width: 700px;
            width: 100%;
        }

        h1 span {
            color: #ffd369;
        }

        .btn-custom {
            background: #fff;
            color: #764ba2;
            font-weight: 600;
            border-radius: 30px;
            padding: 12px 30px;
            transition: all 0.3s ease;
        }

        .btn-custom:hover {
            background: #ffd369;
            color: #000;
            transform: translateY(-2px);
        }

        .btn-outline-light {
            border-radius: 30px;
            padding: 12px 30px;
        }

        .tagline {
            font-size: 1.1rem;
            opacity: 0.9;
        }
    </style>
</head>

<body>

<div class="glass-card text-center">
    <h1 class="display-5 fw-bold">
        Smart <span>Attendance</span> System
    </h1>

    <p class="tagline mt-3">
        Intelligent attendance management with approvals, tracking  
        and real-time insights for students & teachers.
    </p>

    <div class="mt-4">
        <a href="teacherLogin" class="btn btn-custom btn-lg me-3">
            👩‍🏫 Teacher Login
        </a>
        <a href="studentLogin" class="btn btn-outline-light btn-lg">
            🎓 Student Login
        </a>
    </div>
</div>

</body>
</html>

</body>
</html>
